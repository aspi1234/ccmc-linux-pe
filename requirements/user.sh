#!/bin/bash

# Exit immediately if a command exits with a non-zero status.
# Ensure that each command runs successfully
set -e

# Define the path where the secret file will be mounted by Docker.
# This path is determined by the `--mount` instruction in the Dockerfile.
SECRET_FILE="$1"

# Check if the secret file actually exists.
if [ ! -f "$SECRET_FILE" ]; then
    echo "Error: Users secret file not found at $SECRET_FILE"
    exit 1
fi

echo "Starting user creation process..."

# Read the secret file line by line.
# IFS=: splits the line into 'username' and 'password' at the colon.
# The '-r' option prevents backslash interpretation.
while IFS=: read -r username password; do
    # Skip empty lines
    if [ -z "$username" ]; then
        continue
    fi

    echo "Processing user: $username"

    # Create the user with a home directory (-m) and default shell (-s).
    if grep $username /etc/passwd &> /dev/null;then
      echo "user already exist nothing to do here"
      continue
    fi
    adduser --quiet --disabled-password --gecos "" --home /home/$username --shell /bin/bash "$username"

    # Set the user's password using chpasswd.
    echo "$username:$password" | chpasswd

    # Create a welcome file in the user's new home directory.
    # Use 'install' to set ownership and permissions correctly in one step.
    install -o "$username" -g "$username" -m 644 /dev/null "/home/$username/secret.txt"
    mkdir /var/backup_$username
    chown $username
    chgroup $username
    chmod 755 /var/backup_$username

    # Add some content to the new file.
    echo "This is the secret of $username" > "/home/$username/secret.txt"

done < "$SECRET_FILE" # The loop reads from our secret file.

echo "User creation process finished."
