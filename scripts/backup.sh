#giving sudo privileges so we can create dir
if [ "$EUID" -ne 0 ]; then
        echo "please run this script as sudoer"
        exit 2
fi
SOURCE_DIR="/home/khadija/khadija/abd.txt"
BACKUP_DIR="/home/khadija/backup"
TIMESTAMP=$(date +"%Y-%m-%d_%H-%M-%S")
#Backup file name 
BACKUP_FILE=$BACKUP_DIR/backup_$TIMESTAMP.tar.gz

#create dir if not exist
mkdir -p "$BACKUP_DIR"

#create compressed file

tar -czf "$BACKUP_FILE" "$SOURCE_DIR"


#check weather the backup was susccessfull


if [ $? -eq 0 ]; then
        echo "BACKUP have been done successfully"
        echo "--------------------------------"

else
        echo "BACKUP failed"

fi
