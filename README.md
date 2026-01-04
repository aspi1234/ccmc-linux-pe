## Linux-pe

This is a container version of the `linux pe` image proposed by _Prof Guillerme_ at the _Center for Cybersecurity and Mathematical Cryptology_ at the _University of Bamenda_

# Usage

This container works well with the `podman` container engine. If you are used to `docker` the commands are the same.

# Credentials

1. The user `user` password is `user`

# Commands

To run this container, type the following commands :

1. Starting the container: `podman run -d --name <container-name> --hostname linux-pe --privileged -v /sys/fs/cgroup:/sys/fs/cgroup:ro docker.io/aspi858/ccmc-linux-pe:latest`

2. Enter into the container: `podman exec -it <container-name> bash`

3. Restarting the container: `podman restart <container-name>`

4. Deleting the container: `podman rm -f <container-name>`
