
#!/bin/bash

# Verify Backup Script
# Project: Automated EC2 Backup to Amazon S3

BACKUP_DIR="/home/ubuntu/backups"

echo "===================================="
echo "       BACKUP VERIFICATION"
echo "===================================="

# Check whether backup directory exists
if [ ! -d "$BACKUP_DIR" ]; then
    echo "ERROR: Backup directory does not exist!"
    exit 1
fi

echo "Backup directory: $BACKUP_DIR"
echo ""

# Find backup archive files
BACKUP_FILES=$(find "$BACKUP_DIR" -maxdepth 1 -type f \( -name "*.tar.gz" -o -name "*.tgz" \))

if [ -z "$BACKUP_FILES" ]; then
    echo "WARNING: No backup archives found!"
    exit 1
fi

echo "Backup archives found:"
echo "$BACKUP_FILES"

echo ""
echo "===================================="
echo "       BACKUP DETAILS"
echo "===================================="

# Display file names, sizes and modification dates
find "$BACKUP_DIR" -maxdepth 1 -type f \
    \( -name "*.tar.gz" -o -name "*.tgz" \) \
    -printf "File: %f | Size: %s bytes | Modified: %TY-%Tm-%Td %TH:%TM\n"

echo ""
echo "===================================="
echo "       ARCHIVE INTEGRITY CHECK"
echo "===================================="

# Test each archive
while IFS= read -r file; do
    if tar -tzf "$file" > /dev/null 2>&1; then
        echo "SUCCESS: $file is a valid archive."
    else
        echo "ERROR: $file may be corrupted."
    fi
done <<< "$BACKUP_FILES"

echo ""
echo "Backup verification completed."
