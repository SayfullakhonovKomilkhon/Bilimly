# 🗄️ Supabase интеграция для Jamiyat (Community)

## ✅ Что реализовано:

Страница "Jamiyat" теперь полностью интегрирована с Supabase!

---

## 📊 Структура базы данных

### 1. Таблица: `course_enrollments`

Хранит информацию о записи студентов на курсы.

```sql
CREATE TABLE course_enrollments (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  user_id UUID REFERENCES users(id) ON DELETE CASCADE,
  course_id UUID REFERENCES courses(id) ON DELETE CASCADE,
  progress_percentage INTEGER DEFAULT 0,
  completed_lessons_count INTEGER DEFAULT 0,
  enrolled_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
  
  UNIQUE(user_id, course_id)
);

-- Индексы для быстрого поиска
CREATE INDEX idx_enrollments_user ON course_enrollments(user_id);
CREATE INDEX idx_enrollments_course ON course_enrollments(course_id);
CREATE INDEX idx_enrollments_progress ON course_enrollments(progress_percentage DESC);
```

### 2. Таблица: `users`

Хранит информацию о пользователях.

```sql
CREATE TABLE users (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  email TEXT UNIQUE NOT NULL,
  first_name TEXT,
  last_name TEXT,
  avatar_url TEXT,
  role TEXT DEFAULT 'student',
  created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);
```

### 3. Таблица: `courses`

Хранит информацию о курсах.

```sql
CREATE TABLE courses (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  title TEXT NOT NULL,
  description TEXT,
  thumbnail_url TEXT,
  instructor_id UUID REFERENCES users(id),
  created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);
```

---

## 🔌 API методы в CommunityService

### 1. `getUserEnrolledCoursesForCommunity()`

Получает список курсов, на которые записан пользователь.

```dart
final courses = await _communityService.getUserEnrolledCoursesForCommunity();
```

**Возвращает:**
```dart
[
  {
    'id': 'enrollment_id',
    'course_id': 'course_id',
    'progress_percentage': 50,
    'course': {
      'id': 'course_id',
      'title': 'Web dasturlash',
      'thumbnail_url': 'https://...',
      'description': '...'
    }
  }
]
```

### 2. `getStudentOfMonth(courseId)`

Получает студента месяца для конкретного курса (с наибольшим прогрессом за текущий месяц).

```dart
final student = await _communityService.getStudentOfMonth(courseId);
```

**Возвращает:**
```dart
{
  'id': 'enrollment_id',
  'progress_percentage': 75,
  'completed_lessons_count': 10,
  'user': {
    'id': 'user_id',
    'first_name': 'Sardor',
    'last_name': 'Karimov',
    'email': 'sardor@example.com',
    'avatar_url': 'https://...'
  }
}
```

### 3. `getTopStudents(courseId, {limit = 5})`

Получает топ студентов для курса (по проценту завершения).

```dart
final topStudents = await _communityService.getTopStudents(courseId, limit: 5);
```

**Возвращает:**
```dart
[
  {
    'id': 'enrollment_id',
    'progress_percentage': 100,
    'completed_lessons_count': 15,
    'user': {
      'id': 'user_id',
      'first_name': 'Dilnoza',
      'last_name': 'Rahimova',
      'email': 'dilnoza@example.com',
      'avatar_url': 'https://...'
    }
  },
  // ... еще 4 студента
]
```

---

## 🎯 Как это работает в UI

### 1. **Загрузка данных при открытии страницы**

```dart
@override
void initState() {
  super.initState();
  _loadData(); // Загружает все данные из Supabase
}
```

### 2. **Автоматический выбор первого курса**

```dart
if (courses.isNotEmpty && _selectedCourseId == null) {
  _selectedCourseId = courses[0]['course']['id'];
}
```

### 3. **Загрузка данных при переключении курса**

```dart
onTap: () {
  setState(() {
    _selectedCourseId = courseId;
  });
  _loadCourseData(courseId); // Загружает студента месяца и топ-5
}
```

---

## 🎨 UI компоненты

### 1. **Студент месяца**

```
┌─────────────────────────────────┐
│        👑                       │
│  Oyning eng yaxshi talabasi     │
│                                 │
│        (👤 Avatar)              │
│     Sardor Karimov              │
│       Instructor                │
│                                 │
│  1 dars tugallangan • 50%       │
└─────────────────────────────────┘
```

**Фон:** Желтый (#FFF8E1)  
**Рамка:** Оранжевая (#FFB300)

### 2. **Топ-5 рейтинг**

```
┌─────────────────────────────────┐
│ 🏆 Oylik reyting (Top 5)        │
├─────────────────────────────────┤
│ [1] 👤 Dilnoza Rahimova    100% │ ← Золотой badge
│ [2] 👤 Sardor Karimov       85% │ ← Серебряный badge
│ [3] 👤 Jasur Aliyev         75% │ ← Бронзовый badge
│ [4] 👤 Nodira Xolmatova     60% │ ← Бирюзовый badge
│ [5] 👤 Kamol Yusupov        50% │ ← Бирюзовый badge
└─────────────────────────────────┘
```

**Топ 3:** Желтый фон с цветными badges  
**Остальные:** Белый фон

---

## 🔐 Безопасность (RLS - Row Level Security)

Нужно настроить политики безопасности в Supabase:

### 1. `course_enrollments` политики:

```sql
-- Пользователи могут видеть только свои записи на курсы
CREATE POLICY "Users can view own enrollments"
ON course_enrollments FOR SELECT
USING (auth.uid() = user_id);

-- Пользователи могут видеть рейтинг других студентов того же курса
CREATE POLICY "Users can view course leaderboard"
ON course_enrollments FOR SELECT
USING (
  course_id IN (
    SELECT course_id FROM course_enrollments WHERE user_id = auth.uid()
  )
);
```

### 2. `users` политики:

```sql
-- Все могут просматривать публичные профили
CREATE POLICY "Public profiles are viewable"
ON users FOR SELECT
USING (true);
```

---

## 📈 Производительность

### Индексы для оптимизации:

```sql
-- Для быстрой сортировки по прогрессу
CREATE INDEX idx_progress_desc ON course_enrollments(progress_percentage DESC);

-- Для фильтрации по курсу и сортировки
CREATE INDEX idx_course_progress ON course_enrollments(course_id, progress_percentage DESC);

-- Для фильтрации по дате (студент месяца)
CREATE INDEX idx_updated_at ON course_enrollments(updated_at DESC);
```

---

## ✅ Чеклист для Supabase настройки

- [ ] Создать таблицу `course_enrollments`
- [ ] Создать таблицу `users` (если еще нет)
- [ ] Создать таблицу `courses` (если еще нет)
- [ ] Добавить внешние ключи (foreign keys)
- [ ] Создать индексы для производительности
- [ ] Настроить RLS политики
- [ ] Добавить тестовые данные
- [ ] Проверить работу API методов

---

## 🧪 Тестовые данные

Вставьте тестовые данные для проверки:

```sql
-- Добавить тестовых пользователей
INSERT INTO users (first_name, last_name, email, avatar_url) VALUES
('Sardor', 'Karimov', 'sardor@test.com', NULL),
('Dilnoza', 'Rahimova', 'dilnoza@test.com', NULL),
('Jasur', 'Aliyev', 'jasur@test.com', NULL);

-- Добавить тестовые курсы
INSERT INTO courses (title, description) VALUES
('Web dasturlash', 'FullStack developer bo''ling'),
('Flutter asoslari', 'Mobile development');

-- Добавить записи на курсы
INSERT INTO course_enrollments (user_id, course_id, progress_percentage, completed_lessons_count)
SELECT 
  u.id,
  c.id,
  (random() * 100)::int,
  (random() * 15)::int
FROM users u, courses c
WHERE u.email IN ('sardor@test.com', 'dilnoza@test.com', 'jasur@test.com');
```

---

## 🚀 Запуск

После настройки Supabase:

```bash
flutter run
```

Все данные будут загружаться из Supabase! 🎉

---

## 📝 Примечание

Если Supabase еще не настроен:
- Приложение покажет пустое состояние
- В консоли будут ошибки "Failed to fetch..."
- Это нормально - нужно просто настроить Supabase


