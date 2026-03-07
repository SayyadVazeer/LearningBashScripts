#!/bin/bash

# A simple backup script using environment variables
# Goal: Backup user's Bash configuration files to a timestamped directory
# This uses the 'HOME' and 'USER' environment variables.

# Define the backup directory using HOME
# We prepend the tilde (~) here for readability, but $HOME would also expand.
BACKUP_BASE_DIR="$HOME/backups/bash_configs"

# Create a timestamp for the backup directory
TIMESTAMP=$(date +%Y%m%d_%H%M%S)
BACKUP_DIR="$BACKUP_BASE_DIR/$TIMESTAMP"

echo "Starting backup for user: $USER"
echo "Backup destination: $BACKUP_DIR"

# Create the backup directory if it doesn't exist
mkdir -p "$BACKUP_DIR"

# List files to backup (using standard Bash config files)
CONFIG_FILES=(
    "$HOME/.bashrc"
    "$HOME/.profile"
    "$HOME/.bash_profile"
)

# Loop through the files and copy them
for file in "${CONFIG_FILES[@]}"; do
    if [ -f "$file" ]; then # Check if the file exists (using a concept from future lessons: 'if' condition)
        echo "Backing up $file..."
        cp "$file" "$BACKUP_DIR/"
    else
        echo "Warning: $file not found, skipping."
    fi
done

echo "Backup complete for $USER to $BACKUP_DIR."
# End of script
