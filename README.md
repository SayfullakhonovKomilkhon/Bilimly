# Bilimly Flutter App

> 🎓 O'zbekiston uchun jamiyat o'rganish platformasi

Точная копия образовательной платформы [Bilimly](https://bilimly.vercel.app/) на Flutter для Android и iOS.

## ✨ Особенности

### 🎯 Функциональность
- **Поиск курсов** - Поиск и фильтрация курсов по категориям
- **Детали курсов** - Подробная информация о курсах с возможностью записи
- **Аутентификация** - Регистрация и вход пользователей
- **Профиль пользователя** - Управление личными данными и прогрессом
- **Категории** - Просмотр курсов по категориям

### 🎨 Дизайн
- ✅ Точная копия оригинального дизайна
- ✅ Узбекский язык интерфейса
- ✅ Адаптивный дизайн для мобильных устройств
- ✅ Material Design 3 с кастомной темой

### 📱 Поддерживаемые платформы
- Android (API 21+)
- iOS (12.0+)
- Web (для демонстрации)

## 🚀 Быстрый старт

### Предварительные требования
- Flutter 3.16+
- Dart 3.0+
- Android Studio / VS Code
- Xcode (для iOS)

### Установка
```bash
# Клонировать репозиторий
git clone <repository-url>
cd skool-app

# Установить зависимости
flutter pub get

# Запустить приложение
flutter run
```

### Доступные команды
```bash
# Запуск на Android
flutter run -d android

# Запуск на iOS
flutter run -d ios

# Запуск в браузере
flutter run -d chrome

# Сборка для продакшена
flutter build apk --release
flutter build ios --release
```

## 🏗️ Архитектура

### Структура проекта
```
lib/
├── app/                    # Конфигурация приложения
│   ├── app.dart           # Главный виджет приложения
│   ├── router.dart        # Настройка навигации
│   └── theme.dart         # Тема приложения
├── core/
│   ├── constants/         # Константы и стили
│   ├── services/          # Сервисы (API, база данных)
│   └── utils/            # Утилиты
├── features/             # Функциональные модули
│   ├── auth/             # Аутентификация
│   ├── courses/          # Курсы
│   ├── categories/       # Категории
│   └── profile/          # Профиль пользователя
└── shared/               # Общие компоненты
    ├── models/           # Модели данных
    ├── providers/        # Провайдеры состояния
    └── widgets/          # Переиспользуемые виджеты
```

### Технологический стек
- **Frontend**: Flutter + Dart
- **Управление состоянием**: Provider
- **Навигация**: GoRouter
- **База данных**: SQLite (локальная)
- **HTTP**: Dio для API запросов
- **Кэширование**: SharedPreferences

## 📚 Курсы в приложении

### Доступные курсы
1. **Veb dasturlash** - HTML, CSS, JavaScript, React
2. **Mobil dasturlash** - Flutter, Android, iOS
3. **Java boshlang'ich** - Основы Java программирования
4. **PHP boshlang'ich** - Веб-разработка на PHP
5. **Adobe Illustrator** - Графический дизайн
6. **Adobe Photoshop** - Обработка изображений

### Категории
- Veb dasturlash
- Mobil dasturlash
- Grafik dizayn
- Logo dizayni
- Fotografiya
- Video yaratish

## 🔧 Разработка

### Добавление новых функций
1. Создайте новый модуль в `lib/features/`
2. Добавьте необходимые модели в `lib/shared/models/`
3. Создайте провайдер в `lib/shared/providers/`
4. Обновите навигацию в `lib/app/router.dart`

### Стиль кода
- Следуйте [Dart Style Guide](https://dart.dev/guides/language/effective-dart/style)
- Используйте `flutter format` для форматирования
- Все строки интерфейса на узбекском языке

### Тестирование
```bash
# Запуск тестов
flutter test

# Анализ кода
flutter analyze

# Проверка производительности
flutter run --profile
```

## 📦 Зависимости

### Основные зависимости
```yaml
dependencies:
  flutter: sdk
  provider: ^6.1.1          # Управление состоянием
  go_router: ^12.1.3        # Навигация
  http: ^1.1.0              # HTTP запросы
  sqflite: ^2.3.0           # Локальная база данных
  google_fonts: ^6.1.0      # Шрифты
  cached_network_image: ^3.3.0  # Кэширование изображений
```

### Dev зависимости
```yaml
dev_dependencies:
  flutter_test: sdk
  flutter_lints: ^3.0.0
  mockito: ^5.4.4
```

## 🌐 Локализация

Приложение полностью локализовано на узбекский язык:
- Интерфейс пользователя
- Сообщения об ошибках
- Уведомления
- Содержимое курсов

## 🎬 Скриншоты

*Добавьте скриншоты приложения*

## 🤝 Вклад в проект

1. Форкните репозиторий
2. Создайте ветку для новой функции (`git checkout -b feature/amazing-feature`)
3. Зафиксируйте изменения (`git commit -m 'Add amazing feature'`)
4. Отправьте в ветку (`git push origin feature/amazing-feature`)
5. Откройте Pull Request

## 📄 Лицензия

Этот проект лицензирован под MIT License - подробности в файле [LICENSE](LICENSE).

## 📞 Поддержка

Если у вас есть вопросы или предложения:
- Создайте [Issue](https://github.com/your-repo/issues)
- Напишите на email: support@bilimly.uz

---

**Bilimly** - O'zbekiston uchun jamiyat o'rganish platformasi 🇺🇿

*Har kuni yangi narsalarni o'rganing va professional bo'ling!*