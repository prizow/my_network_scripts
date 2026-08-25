#!/bin/bash

SERVER="maudau-kvitneve.bo.abmretail.com"
SERVER2="admin.maudau.com.ua"
PORT=443 # Стандартний порт для захищеного веб-трафіку (HTTPS)

# Отримуємо поточну дату та час
CURRENT_TIME=$(date '+%Y-%m-%d %H:%M:%S')

echo "=========================================="
echo "[$CURRENT_TIME] Запуск діагностики мережі"
echo "=========================================="

# Функція для перевірки сервера
check_server() {
    local TARGET=$1
    echo "--- Перевірка: $TARGET ---"
    
    # 1. Перевірка пінгу (надсилаємо 2 пакети, щоб не чекати довго)
    if ping -c 2 -W 2 $TARGET > /dev/null 2>&1; then
        echo "[OK] Пінг проходить."
        
        # 2. Якщо пінг є, перевіряємо чи відкритий TCP-порт
        if nc -z -w 2 $TARGET $PORT; then
            echo "[OK] Порт $PORT відкритий. Сервіс відповідає."
        else
            echo "[ПОМИЛКА] Порт $PORT закритий!"
        fi
    else
        echo "[ПОМИЛКА] Вузол недоступний (пінг не проходить)!"
        # 3. Якщо вузол лежить, автоматично запускаємо трасування
        echo "Запуск traceroute до $TARGET..."
        traceroute -m 15 $TARGET
    fi
    echo ""
}

# Запускаємо перевірку для обох серверів
check_server $SERVER
check_server $SERVER2

echo "=========================================="
echo "Діагностику завершено!"
