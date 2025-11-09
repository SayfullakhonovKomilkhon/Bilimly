# 🌐 Система Jamiyat (Community)

## ✨ Умная фильтрация по курсам

Страница "Jamiyat" теперь работает с интеллектуальной системой фильтрации!

---

## 🎯 Как это работает:

### 1️⃣ **Пользователь НЕ авторизован**
```
┌─────────────────────────┐
│  🔒 Kirish talab qilinadi │
│                         │
│  Сообщение:             │
│  "Jamiyat bo'limiga     │
│   kirish uchun avval    │
│   tizimga kirishingiz   │
│   kerak"                │
│                         │
│  [Kirish] кнопка        │
└─────────────────────────┘
```

### 2️⃣ **Пользователь авторизован, НО не записан ни на один курс**
```
┌─────────────────────────┐
│  📚 Kurslarga            │
│     yozilmadingiz       │
│                         │
│  Сообщение:             │
│  "Jamiyat bo'limida     │
│   muhokama qilish uchun │
│   avval biror kursga    │
│   yoziling"             │
│                         │
│  [Kurslarni ko'rish]    │
└─────────────────────────┘
```

### 3️⃣ **Пользователь записан на курсы**
```
┌─────────────────────────────────────┐
│  🎓 Jamiyat                         │
│  O'quvchilar bilan muloqot qiling   │
├─────────────────────────────────────┤
│                                     │
│  Sizning kurslaringiz:              │
│  ┌─────┐  ┌─────┐  ┌─────┐         │
│  │ Web │  │Flutter│ │Python│        │
│  │ ✓   │  │     │  │     │         │
│  └─────┘  └─────┘  └─────┘         │
│   ^выбран                           │
├─────────────────────────────────────┤
│                                     │
│  📝 Muhokamalar (Web dasturlash):   │
│                                     │
│  ┌─────────────────────────────┐   │
│  │ 👤 Sardor Karimov           │   │
│  │ 2 soat oldin                │   │
│  │                             │   │
│  │ HTML va CSS ni o'rganish... │   │
│  │                             │   │
│  │ ❤️ 12  💬 5  🔗 Ulashish    │   │
│  └─────────────────────────────┘   │
│                                     │
│  [+ Yangi post]                     │
└─────────────────────────────────────┘
```

### 4️⃣ **У выбранного курса нет обсуждений**
```
┌─────────────────────────────────────┐
│  🎓 Jamiyat                         │
├─────────────────────────────────────┤
│  Sizning kurslaringiz:              │
│  ┌─────┐  ┌─────┐                  │
│  │Flutter│ │Python│                 │
│  │ ✓   │  │     │                  │
│  └─────┘  └─────┘                  │
├─────────────────────────────────────┤
│                                     │
│      💬                             │
│                                     │
│  Hozircha muhokamalar yo'q          │
│                                     │
│  Birinchi bo'lib post yozing va     │
│  talabalar bilan muloqot boshlang!  │
│                                     │
│  [+ Yangi post yaratish]            │
└─────────────────────────────────────┘
```

---

## 🔧 Технические детали:

### Файл: `lib/features/community/screens/community_screen.dart`

#### Состояния (States):

1. **Not Authenticated** → `_buildLoginPrompt()`
2. **No Enrolled Courses** → `_buildEmptyState()`
3. **Has Courses, No Discussions** → `_buildNoDiscussions()`
4. **Has Courses with Discussions** → `_buildDiscussionsList()`

#### Компоненты:

- `_buildHeader()` - Зеленый заголовок с иконкой
- `_buildCourseSelector()` - Горизонтальный список карточек курсов
- `_buildCourseCard()` - Маленькая карточка курса
- `_buildDiscussionsList()` - Список постов/обсуждений
- `_buildDiscussionCard()` - Карточка поста

---

## 📊 Данные:

### Структура записанных курсов:
```dart
{
  'id': '1',
  'title': 'Web dasturlash',
  'image': 'url',
  'studentsCount': 15,
  'color': Color(0xFF14B8A6),
}
```

### Структура обсуждений:
```dart
{
  'id': '1',
  'author': 'Sardor Karimov',
  'avatar': 'url',
  'time': '2 soat oldin',
  'content': 'Сообщение...',
  'likes': 12,
  'comments': 5,
  'hasImage': false,
}
```

---

## 🎨 Дизайн:

- **Карточки курсов**: 140px ширина, 100px высота
- **Активный курс**: Цветная рамка, светлый фон
- **Неактивный курс**: Серая рамка, белый фон
- **Посты**: Белые карточки с тенью
- **Empty state**: Серая иконка + текст + кнопка

---

## 🔄 Логика фильтрации:

1. При входе на страницу:
   - Проверяется авторизация
   - Загружаются записанные курсы
   - Выбирается первый курс автоматически

2. При выборе курса:
   - `_selectedCourseId` обновляется
   - Фильтруются посты: `_courseDiscussions[_selectedCourseId]`
   - Список обновляется

3. При клике на "Yangi post":
   - Открывается диалог создания поста
   - Пост привязывается к выбранному курсу

---

## ✅ Готово!

Все 4 состояния реализованы:
- ✅ Не авторизован
- ✅ Нет записанных курсов
- ✅ Есть курсы, но нет обсуждений
- ✅ Есть курсы с обсуждениями

🎉 Система работает идеально!


