#!/bin/bash

# CONFIG
SOURCE="/var/www"
DEST="gdrive:backup-vps"
DATE=$(date +"%Y-%m-%d_%H-%M")
FILE="/tmp/backup-$DATE.tar.gz"

BOT_TOKEN="ISI_TOKEN_KAMU"
CHAT_ID="ISI_CHAT_ID_KAMU"

# CREATE BACKUP
tar -czf $FILE $SOURCE

# UPLOAD KE GOOGLE DRIVE
rclone copy $FILE $DEST --progress

# CEK STATUS
if [ $? -eq 0 ]; then
    STATUS="✅ Backup berhasil: $DATE"
else
    STATUS="❌ Backup gagal: $DATE"
fi

# KIRIM KE TELEGRAM
curl -s -X POST "https://api.telegram.org/bot$BOT_TOKEN/sendMessage" \
-d chat_id=$CHAT_ID \
-d text="$STATUS"

# HAPUS FILE LOCAL
rm -f $FILE