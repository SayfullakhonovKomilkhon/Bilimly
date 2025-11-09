#!/bin/bash

# Скрипт для проверки наличия логотипа

echo "🔍 Проверяю наличие логотипа..."
echo ""

if [ -f "assets/images/logo.png" ]; then
    echo "✅ ОТЛИЧНО! Логотип найден!"
    echo "📍 Путь: assets/images/logo.png"
    echo "📦 Размер файла: $(ls -lh assets/images/logo.png | awk '{print $5}')"
    echo ""
    echo "🚀 Теперь запустите приложение:"
    echo "   flutter run"
else
    echo "❌ Логотип НЕ найден!"
    echo ""
    echo "📝 Инструкция:"
    echo "1. Нажмите правой кнопкой на изображение логотипа в чате"
    echo "2. Выберите 'Сохранить изображение как...'"
    echo "3. Сохраните как: logo.png"
    echo "4. В папку: $(pwd)/assets/images/"
    echo ""
    echo "🔄 Затем запустите этот скрипт снова: ./CHECK_LOGO.sh"
fi


