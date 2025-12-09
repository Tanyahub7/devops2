#!/bin/bash

# --- НАЛАШТУВАННЯ ---
SOURCE_DIR="./data"            
BACKUP_DIR="./backups"         
LOG_FILE="./backup_log.txt"    
MAX_BACKUPS=5                  

# Створення папок, якщо їх немає
mkdir -p "$BACKUP_DIR"
mkdir -p "$SOURCE_DIR"

# Ім'я файлу з датою
TIMESTAMP=$(date +"%Y-%m-%d_%H-%M-%S")
ARCHIVE_NAME="backup_$TIMESTAMP.tar.gz"

# Функція запису в лог
log_action() {
    echo "[$(date)] $1" >> "$LOG_FILE"
    echo "$1" # Дублювати в консоль
}

log_action "Початок бекапу..."

# Створення архіву
tar -czf "$BACKUP_DIR/$ARCHIVE_NAME" "$SOURCE_DIR" 2>/dev/null

if [ $? -eq 0 ]; then
    log_action "Бекап успішний: $ARCHIVE_NAME"
    
    # Видалення старих файлів (залишаємо 5 нових)
    cd "$BACKUP_DIR"
    ls -t backup_*.tar.gz | tail -n +$((MAX_BACKUPS + 1)) | xargs -r rm --
    log_action "Очищення старих бекапів завершено."
else
    log_action "ПОМИЛКА: Не вдалося створити архів."
fi