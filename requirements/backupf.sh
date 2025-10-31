#! /bin/bash

set -e

SECRET_FILE="$1"

if [ ! -f $SECRET_FILE];then
    echo "Error: Users secret file not found at $SECRET_FILE"
    exit 1
fi

while IFS=: read -r username password;do
    echo "creating backup folder for $username"
    install -o $username -g $username -m 755 -d /var/backup_$username
    # mkdir /var/backup_$username
    # chown $username:$username /var/backup_$username
    # chmod 755 /var/backup_$username
    ls -l /var/backup_$username

    echo -e "creaeting mywork directory for each user\nUser $username"
    install -o jean -g jean -m 744 -d /home/$username/mywork
    install -o $username -g $username -m 744 /dev/null /home/$username/mywork/filex.txt
    install -o $username -g $username -m 744 /dev/null /home/$username/mywork/filey.txt
    ls -l /home/$username/mywork
done < $SECRET_FILE

echo "Done creating backup folders"
