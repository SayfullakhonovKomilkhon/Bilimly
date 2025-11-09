# 🎨 Использование логотипов Bilimly

## 📦 Файлы логотипов

В проекте используются **2 разных логотипа**:

### 1. `logo.png` - Полный логотип с текстом
- **Местоположение**: `assets/images/logo.png`
- **Описание**: Полный цветной логотип "Bilimly" с текстом
- **Где используется**: 
  - ✨ **Splash Screen** (анимация при запуске приложения)
  - 🎬 Показывается 3 секунды с красивой анимацией

### 2. `logo2.png` - Иконка B
- **Местоположение**: `assets/images/logo2.png`
- **Описание**: Иконка буквы "B" с книгой и play-кнопкой (синий градиент)
- **Где используется**:
  - 📱 **AppBar** (верхняя панель навигации на всех страницах)
  - 📚 **Lesson Screen** (страница урока в AppBar)
  - 🎯 Везде внутри приложения как иконка бренда

---

## 🔄 Обновленные файлы

### 1. ✅ Splash Screen
**Файл**: `lib/features/splash/screens/splash_screen.dart`
- Использует: `logo.png`
- Анимация: fade in + scale
- Не трогать! ✋

### 2. ✅ AppBar (главная навигация)
**Файл**: `lib/shared/widgets/bilimly_app_bar.dart`
- Использует: `logo2.png`
- Размер: 40x40
- С белым фоном и тенью

### 3. ✅ Lesson Screen AppBar
**Файл**: `lib/features/courses/screens/lesson_screen.dart`
- Использует: `logo2.png`
- Размер: 32x32
- С белым фоном и тенью

---

## 🎯 Концепция использования

```
📱 ЗАПУСК ПРИЛОЖЕНИЯ
    ↓
🎬 SPLASH SCREEN (3 сек)
    ↓ logo.png (полный логотип)
    ↓
📲 ГЛАВНАЯ СТРАНИЦА
    ↓
🔝 AppBar → logo2.png (иконка B)
📄 Все страницы → logo2.png (иконка B)
📚 Уроки → logo2.png (иконка B)
```

---

## 🎨 Fallback поведение

Если логотип не найден, показывается:
- **Splash Screen**: Градиентный контейнер с текстом "Bilimly"
- **AppBar**: Градиентная иконка школы (Icons.school)

---

## ✅ Статус

| Компонент | Логотип | Статус |
|-----------|---------|--------|
| Splash Screen | logo.png | ✅ Готово |
| Main AppBar | logo2.png | ✅ Готово |
| Lesson AppBar | logo2.png | ✅ Готово |

---

## 🚀 Как добавить логотип в новый компонент

```dart
// Использование logo2.png в вашем коде
Container(
  width: 40,
  height: 40,
  padding: const EdgeInsets.all(4),
  decoration: BoxDecoration(
    color: Colors.white,
    borderRadius: BorderRadius.circular(8),
    boxShadow: [
      BoxShadow(
        color: Colors.black.withOpacity(0.1),
        blurRadius: 4,
        offset: const Offset(0, 2),
      ),
    ],
  ),
  child: Image.asset(
    'assets/images/logo2.png',
    fit: BoxFit.contain,
    errorBuilder: (context, error, stackTrace) {
      // Fallback на иконку
      return const Icon(Icons.school, color: Colors.blue);
    },
  ),
)
```

---

Всё готово! 🎉


