# 💬 Настройка Chat в Supabase

## ✅ Что реализовано:

### 1. **Страница Chat с дизайном:**
   - ✅ Убран дублирующийся AppBar (используется общий BilimlyAppBar)
   - ✅ Зеленая карточка "Jonli Chat" с правильными тенями
   - ✅ Белые карточки сообщений с тонкими тенями
   - ✅ Поле ввода с серым фоном и тенью сверху
   - ✅ Bottom navigation подключен
   - ✅ Подключен к Supabase

### 2. **Функциональность:**
   - ✅ Загрузка сообщений из Supabase
   - ✅ Отправка сообщений в Supabase
   - ✅ Отображение аватаров
   - ✅ Форматирование времени
   - ✅ Автопрокрутка к новым сообщениям
   - ✅ Fallback на mock данные при ошибке

---

## 🗄️ Структура базы данных

### Таблица: `messages`

```sql
-- Создание таблицы messages
CREATE TABLE IF NOT EXISTS messages (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  conversation_id TEXT NOT NULL,
  sender_id UUID NOT NULL,
  content TEXT NOT NULL,
  message_type TEXT DEFAULT 'text' CHECK (message_type IN ('text', 'image', 'file', 'voice')),
  created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
  
  CONSTRAINT fk_sender FOREIGN KEY (sender_id) REFERENCES profiles(id) ON DELETE CASCADE
);

-- Индексы для быстрой работы
CREATE INDEX IF NOT EXISTS idx_messages_conversation ON messages(conversation_id);
CREATE INDEX IF NOT EXISTS idx_messages_sender ON messages(sender_id);
CREATE INDEX IF NOT EXISTS idx_messages_created ON messages(created_at DESC);
CREATE INDEX IF NOT EXISTS idx_messages_conversation_created ON messages(conversation_id, created_at DESC);

-- Автообновление updated_at (опционально)
CREATE OR REPLACE FUNCTION update_messages_updated_at()
RETURNS TRIGGER AS $$
BEGIN
    NEW.updated_at = NOW();
    RETURN NEW;
END;
$$ language 'plpgsql';

CREATE TRIGGER update_messages_updated_at_trigger
    BEFORE UPDATE ON messages
    FOR EACH ROW
    EXECUTE FUNCTION update_messages_updated_at();
```

**ВАЖНО:** Колонка `created_at` создается автоматически с дефолтным значением `NOW()`. НЕ пытайтесь вставлять её вручную при создании сообщения!

### Таблица: `conversations` (опционально для группового чата)

```sql
CREATE TABLE IF NOT EXISTS conversations (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  type TEXT DEFAULT 'direct' CHECK (type IN ('direct', 'group', 'channel')),
  title TEXT,
  is_group BOOLEAN DEFAULT false,
  participant_count INTEGER DEFAULT 0,
  last_message_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
  created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

CREATE INDEX IF NOT EXISTS idx_conversations_last_message ON conversations(last_message_at DESC);
```

### Таблица: `conversation_participants` (опционально для группового чата)

```sql
CREATE TABLE IF NOT EXISTS conversation_participants (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  conversation_id UUID NOT NULL REFERENCES conversations(id) ON DELETE CASCADE,
  user_id UUID NOT NULL REFERENCES auth.users(id) ON DELETE CASCADE,
  role TEXT DEFAULT 'member' CHECK (role IN ('admin', 'moderator', 'member')),
  status TEXT DEFAULT 'active' CHECK (status IN ('active', 'muted', 'left', 'removed')),
  joined_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
  last_read_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
  
  UNIQUE(conversation_id, user_id)
);

CREATE INDEX IF NOT EXISTS idx_participants_conversation ON conversation_participants(conversation_id);
CREATE INDEX IF NOT EXISTS idx_participants_user ON conversation_participants(user_id);
```

---

## 🔐 Row Level Security (RLS)

### Для таблицы `messages`:

```sql
-- Включить RLS
ALTER TABLE messages ENABLE ROW LEVEL SECURITY;

-- Политика: все аутентифицированные пользователи могут видеть сообщения в общем чате
CREATE POLICY "Users can view messages"
ON messages FOR SELECT
USING (auth.uid() IS NOT NULL);

-- Политика: все аутентифицированные пользователи могут отправлять сообщения
CREATE POLICY "Users can insert own messages"
ON messages FOR INSERT
WITH CHECK (
  auth.uid() = sender_id AND
  auth.uid() IS NOT NULL
);

-- Политика: пользователи могут обновлять свои сообщения
CREATE POLICY "Users can update own messages"
ON messages FOR UPDATE
USING (auth.uid() = sender_id);

-- Политика: пользователи могут удалять свои сообщения
CREATE POLICY "Users can delete own messages"
ON messages FOR DELETE
USING (auth.uid() = sender_id);
```

### Для таблицы `conversations` (опционально):

```sql
ALTER TABLE conversations ENABLE ROW LEVEL SECURITY;

CREATE POLICY "Users can view conversations they participate in"
ON conversations FOR SELECT
USING (
  id IN (
    SELECT conversation_id FROM conversation_participants WHERE user_id = auth.uid()
  )
);
```

### Для таблицы `conversation_participants` (опционально):

```sql
ALTER TABLE conversation_participants ENABLE ROW LEVEL SECURITY;

CREATE POLICY "Users can view their own participation"
ON conversation_participants FOR SELECT
USING (user_id = auth.uid());
```

---

## 🚀 Инструкция по установке

### 1. **Создайте таблицы в Supabase:**

Откройте **Supabase Dashboard** → **SQL Editor** → вставьте и запустите SQL из раздела "Структура базы данных" выше.

### 2. **Настройте RLS:**

Запустите SQL из раздела "Row Level Security" выше.

### 3. **Добавьте тестовые данные (опционально):**

```sql
-- Добавить несколько тестовых сообщений в общий чат
INSERT INTO messages (conversation_id, sender_id, content, message_type)
VALUES 
  ('general-chat', auth.uid(), 'Привет всем!', 'text'),
  ('general-chat', auth.uid(), 'Как дела?', 'text')
ON CONFLICT DO NOTHING;
```

### 4. **Запустите приложение:**

```bash
flutter run
```

### 5. **Проверьте работу:**

1. Войдите в аккаунт
2. Перейдите на вкладку "Chat" в нижней навигации
3. Должны отобразиться сообщения (или пустое состояние)
4. Напишите сообщение и нажмите кнопку отправки
5. Сообщение должно сохраниться в Supabase

### 6. **Проверьте в Supabase:**

Откройте **Supabase Dashboard** → **Table Editor** → `messages`
- Там должно быть ваше сообщение!

---

## 🎨 Дизайн полностью соответствует:

### Тени:
- ✅ **Зеленая карточка "Jonli Chat":** `BoxShadow(color: black.opacity(0.08), blur: 8, offset: (0, 2))`
- ✅ **Карточки сообщений:** `BoxShadow(color: black.opacity(0.04), blur: 6, offset: (0, 2))`
- ✅ **Поле ввода (сверху):** `BoxShadow(color: black.opacity(0.06), blur: 12, offset: (0, -3))`
- ✅ **Кнопка отправки:** `BoxShadow(color: teal.opacity(0.25), blur: 8, offset: (0, 2))`

### Цвета:
- ✅ **Зеленый градиент:** `#14B8A6` → `#0D9488`
- ✅ **Белый фон карточек:** `#FFFFFF`
- ✅ **Серый фон поля ввода:** `#F9FAFB`
- ✅ **Граница поля:** `#E5E7EB`
- ✅ **Зеленая точка "онлайн":** `#4ADE80` с glow

### Компоненты:
- ✅ **AppBar:** BilimlyAppBar (общий для всех страниц)
- ✅ **Chat header:** Зеленая карточка с иконкой и текстом
- ✅ **Message cards:** Белые карточки с аватаром слева
- ✅ **Message input:** Серое поле с кнопкой отправки справа
- ✅ **Bottom navigation:** BilimlyBottomNavigation (общий)

---

## 🔔 Realtime обновления (опционально)

Для получения новых сообщений в реальном времени, используйте Supabase Realtime:

```dart
// В initState():
final subscription = _messageService.subscribeToMessages(
  'general-chat',
  (message) {
    setState(() {
      _messages.add(message);
    });
    _scrollToBottom();
  },
);

// В dispose():
subscription.unsubscribe();
```

---

## 📊 Мониторинг

Проверьте работу в **Supabase Dashboard**:
1. **Table Editor** → `messages` - смотрите новые сообщения
2. **Database** → **Logs** - проверяйте ошибки
3. **Authentication** → **Users** - проверяйте активных пользователей

---

## 🐛 Проблемы и решения

### Проблема: "User not authenticated"
**Решение:** Убедитесь, что вы вошли в систему через приложение

### Проблема: "Failed to fetch messages"
**Решение:** 
1. Проверьте, что таблица `messages` существует
2. Проверьте RLS политики
3. Проверьте, что у пользователя есть права доступа

### Проблема: "Failed to send message"
**Решение:**
1. Проверьте RLS политику для INSERT
2. Убедитесь, что `sender_id` = `auth.uid()`
3. Проверьте, что все обязательные поля заполнены

### Проблема: Сообщения не отображаются
**Решение:**
1. Проверьте в Supabase Dashboard, что данные сохранились
2. Проверьте RLS политику для SELECT
3. Убедитесь, что `conversation_id` правильный (`general-chat`)

---

## ✅ Готово!

Теперь у вас есть полнофункциональный чат:
- ✅ Красивый дизайн с правильными тенями
- ✅ Подключен к Supabase
- ✅ Работает отправка и получение сообщений
- ✅ Общий AppBar и BottomNavigation
- ✅ Fallback на mock данные при ошибке

Если что-то не работает - проверьте RLS политики и таблицы в Supabase Dashboard! 🚀

