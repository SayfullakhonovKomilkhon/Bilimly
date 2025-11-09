#!/bin/bash

# Скрипт для проверки всех логотипов

echo "🔍 Проверяю наличие всех логотипов..."
echo ""

LOGO1="assets/images/logo.png"
LOGO2="assets/images/logo2.png"

ALL_GOOD=true

# Проверка logo.png
if [ -f "$LOGO1" ]; then
    echo "✅ logo.png найден!"
    echo "   📍 Путь: $LOGO1"
    echo "   📦 Размер: $(ls -lh $LOGO1 | awk '{print $5}')"
    echo "   🎬 Использование: Splash Screen (анимация при запуске)"
else
    echo "❌ logo.png НЕ найден!"
    echo "   📍 Ожидаемый путь: $LOGO1"
    echo "   🎬 Нужен для: Splash Screen анимации"
    ALL_GOOD=false
fi

echo ""

# Проверка logo2.png
if [ -f "$LOGO2" ]; then
    echo "✅ logo2.png найден!"
    echo "   📍 Путь: $LOGO2"
    echo "   📦 Размер: $(ls -lh $LOGO2 | awk '{print $5}')"
    echo "   📱 Использование: AppBar и все страницы внутри приложения"
else
    echo "❌ logo2.png НЕ найден!"
    echo "   📍 Ожидаемый путь: $LOGO2"
    echo "   📱 Нужен для: AppBar на всех страницах"
    ALL_GOOD=false
fi

echo ""
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"

if [ "$ALL_GOOD" = true ]; then
    echo ""
    echo "🎉 ВСЁ ОТЛИЧНО! Все логотипы на месте!"
    echo ""
    echo "🚀 Запустите приложение:"
    echo "   flutter run"
    echo ""
    echo "✨ Вы увидите:"
    echo "   1. Splash Screen с анимацией (logo.png)"
    echo "   2. AppBar с иконкой B (logo2.png)"
else
    echo ""
    echo "⚠️  Не все логотипы найдены!"
    echo ""
    echo "📝 Прочитайте инструкцию:"
    echo "   cat LOGO_USAGE.md"
fi

echo ""


