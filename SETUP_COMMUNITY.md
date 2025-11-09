# 🚀 Быстрая настройка Jamiyat с Supabase

## ⚡ Что нужно сделать:

### 1. **Создайте таблицы в Supabase Dashboard**

Перейдите в **SQL Editor** и выполните:

```sql
-- Таблица записей на курсы
CREATE TABLE course_enrollments (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  user_id UUID NOT NULL,
  course_id UUID NOT NULL,
  progress_percentage INTEGER DEFAULT 0 CHECK (progress_percentage >= 0 AND progress_percentage <= 100),
  completed_lessons_count INTEGER DEFAULT 0,
  enrolled_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
  
  UNIQUE(user_id, course_id)
);

-- Индексы
CREATE INDEX idx_enrollments_user ON course_enrollments(user_id);
CREATE INDEX idx_enrollments_course ON course_enrollments(course_id);
CREATE INDEX idx_enrollments_progress ON course_enrollments(course_id, progress_percentage DESC);
CREATE INDEX idx_enrollments_updated ON course_enrollments(updated_at DESC);

-- Автообновление updated_at
CREATE OR REPLACE FUNCTION update_updated_at_column()
RETURNS TRIGGER AS $$
BEGIN
    NEW.updated_at = NOW();
    RETURN NEW;
END;
$$ language 'plpgsql';

CREATE TRIGGER update_course_enrollments_updated_at
    BEFORE UPDATE ON course_enrollments
    FOR EACH ROW
    EXECUTE FUNCTION update_updated_at_column();
```

### 2. **Настройте Row Level Security (RLS)**

```sql
-- Включить RLS
ALTER TABLE course_enrollments ENABLE ROW LEVEL SECURITY;

-- Политика: пользователи видят записи курсов, на которые записаны
CREATE POLICY "Users can view enrollments of courses they are enrolled in"
ON course_enrollments FOR SELECT
USING (
  course_id IN (
    SELECT course_id FROM course_enrollments WHERE user_id = auth.uid()
  )
);

-- Политика: пользователи могут обновлять свой прогресс
CREATE POLICY "Users can update own enrollment"
ON course_enrollments FOR UPDATE
USING (auth.uid() = user_id);
```

### 3. **Добавьте тестовые данные**

```sql
-- Получить ID текущего пользователя (замените на реальный)
-- SELECT id FROM auth.users LIMIT 1;

-- Добавить запись на курс (замените user_id и course_id)
INSERT INTO course_enrollments (user_id, course_id, progress_percentage, completed_lessons_count)
VALUES (
  'YOUR_USER_ID',
  'YOUR_COURSE_ID',
  50,
  5
);
```

---

## ✅ Проверка работы

1. Запустите приложение:
   ```bash
   flutter run
   ```

2. Войдите в систему

3. Перейдите на вкладку **"Jamiyat"**

4. Вы должны увидеть:
   - ✅ Ваши курсы сверху
   - ✅ Студента месяца
   - ✅ Топ-5 рейтинг

---

## ❓ Если что-то не работает:

### Проблема: "Нет записанных курсов"

**Решение:** Убедитесь, что в таблице `course_enrollments` есть запись с вашим `user_id`

```sql
-- Проверить записи
SELECT * FROM course_enrollments WHERE user_id = auth.uid();
```

### Проблема: "Пустой рейтинг"

**Решение:** Добавьте больше записей в `course_enrollments` для одного курса

```sql
-- Добавить тестовых студентов для курса
INSERT INTO course_enrollments (user_id, course_id, progress_percentage)
SELECT 
  id,
  'YOUR_COURSE_ID',
  (random() * 100)::int
FROM auth.users
LIMIT 5;
```

### Проблема: "Ошибка загрузки данных"

**Решение:** Проверьте RLS политики и права доступа

```sql
-- Временно отключить RLS для теста
ALTER TABLE course_enrollments DISABLE ROW LEVEL SECURITY;
```

---

## 📚 Дополнительная информация

Подробная документация: `SUPABASE_COMMUNITY.md`

---

Готово! Теперь Jamiyat работает с реальными данными из Supabase! 🎉


