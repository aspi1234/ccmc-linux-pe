FROM jrei/systemd-debian:13

# dependencies
RUN apt-get update && apt-get install -y \
      sudo \
      nano \
      xxd \
      adduser \
      tree \
      --no-install-recommends && rm -rf /var/lib/apt/lists/*

RUN --mount=type=bind,source=./inituser.sh,target=/tmp/inituser.sh \
    --mount=type=bind,source=./user.txt,target=/tmp/user.txt \
    /tmp/inituser.sh /tmp/user.txt

RUN --mount=type=bind,source=./secretf.sh,target=/tmp/secretf.sh \
    --mount=type=bind,source=./user.txt,target=/tmp/user.txt \
    /tmp/secretf.sh /tmp/user.txt

RUN --mount=type=bind,source=backupf.sh,target=/tmp/backupf.sh \
    --mount=type=bind,source=./user.txt,target=/tmp/user.txt \
    /tmp/backupf.sh /tmp/user.txt

RUN echo 'if [[ $- == *i* ]]; then exec su - user; fi' >> /root/.bashrc

#laela
RUN --mount=type=bind,source=print_my_stuff,target=/tmp/print_my_stuff \
    --mount=type=bind,source=print_my_stuff.c,target=/tmp/print_my_stuff.c \
    install -o laela -g laela -m 544 /tmp/print_my_stuff.c /var/backup_laela/print_my_stuff.c \
    && install -o laela -g laela -m 4755 /tmp/print_my_stuff /usr/bin/print_my_stuff

#jason
RUN install -o jason -g jason -m 4755 $(which cat) /usr/share/print_file

#giselle
RUN --mount=type=bind,source=custom-rule,target=/tmp/custom-rule \
    --mount=type=bind,source=common-auth,target=/tmp/common-auth \
    install -o root -g root -m 777 /tmp/custom-rule /etc/pam.d/custom-rule \
    && install -o root -g root -m 644 /tmp/common-auth /etc/pam.d/common-auth \
    && install -o root -g root -m 544 /dev/null /etc/pam.d/custom_msg\
    && echo "Caution: access from outside the company. Please consult the rules of use"

# user
RUN --mount=type=bind,source=user,target=/tmp/user \ 
    install -o root -g root -m 0440 /tmp/user /etc/sudoers.d/user \ 
    && visudo -c /etc/sudoers.d/user


#jean
RUN --mount=type=bind,source=backup.service,target=/tmp/backup.service \
    --mount=type=bind,source=backup.sh,target=/tmp/backup.sh \
    install -o root -g root -m 0440 /tmp/backup.service /etc/systemd/system/backup.service \
    && install -o jean -g jean -m 777 /tmp/backup.sh /usr/bin/backup.sh \
    && systemctl enable /etc/systemd/system/backup.service