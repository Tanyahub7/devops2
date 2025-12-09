#!/bin/bash

# --- НАЛАШТУВАННЯ ---
RAM_THRESHOLD=80
# Вставте свій Discord Webhook URL, якщо є (або залиште порожнім)
WEBHOOK_URL="" 

# --- ОТРИМАННЯ ДАНИХ ---
# Спроба отримати реальні дані (працює на Linux)
if command -v free > /dev/null; then
    # Отримуємо % використання RAM
    RAM_USAGE=$(free | grep Mem | awk '{print $3/$2 * 100.0}')
    RAM_USAGE=${RAM_USAGE%.*} # перетворення в ціле число
else
    # ЗАГЛУШКА ДЛЯ WINDOWS (Git Bash)
    # Генеруємо випадкове число від 50 до 99 для тесту
    RAM_USAGE=$((50 + RANDOM % 50))
    echo "⚠️ (Windows mode) Тестове значення RAM: $RAM_USAGE%"
fi

# --- ЛОГІКА ---
echo "Поточне навантаження: $RAM_USAGE%"

if [ "$RAM_USAGE" -gt "$RAM_THRESHOLD" ]; then
    MSG="🔥 ALERT: High RAM Usage: $RAM_USAGE%"
    echo "$MSG"
    
    # Відправка в Discord (якщо задано URL)
    if [ ! -z "$WEBHOOK_URL" ]; then
         curl -H "Content-Type: application/json" -X POST -d "{\"content\": \"$MSG\"}" $WEBHOOK_URL
    fi
else
    echo "✅ Система в нормі."
fi