# Простая инструкция: Развёртывание проекта

## ✅ Что уже сделано:
- Django установлен
- Проект работает
- Админка открывается

## 📋 Что делать дальше (по порядку):

### Шаг 1: Создать файл .env

В папке проекта (где лежит `manage.py`) создай файл `.env`:

```
SECRET_KEY=django-insecure-твой-секретный-ключ
DEBUG=True
ALLOWED_HOSTS=localhost,127.0.0.1
```

**Как создать:**
- Открой блокнот
- Сохрани как `.env` (важно: точка в начале!)
- Или в VS Code создай новый файл `.env`

### Шаг 2: Собрать статические файлы

В терминале (останови сервер если запущен - Ctrl+C):

```bash
python manage.py collectstatic
```

Нажми `yes` когда спросит.

### Шаг 3: Инициализировать Git

```bash
git init
git add .
git commit -m "Django project ready for deployment"
```

### Шаг 4: Создать репозиторий на GitHub

1. Зайди на https://github.com
2. Нажми зелёную кнопку **"New"** (или **"+"** → **"New repository"**)
3. Назови репозиторий (например: `django-deploy-project`)
4. **НЕ ставь галочки** (README, .gitignore, license)
5. Нажми **"Create repository"**

### Шаг 5: Загрузить проект на GitHub

GitHub покажет команды. Выполни их (замени `твой-username` и `твой-репозиторий`):

```bash
git remote add origin https://github.com/твой-username/твой-репозиторий.git
git branch -M main
git push -u origin main
```

Если попросит логин/пароль - используй GitHub токен (см. ниже).

### Шаг 6: Развернуть на сервере

**Самый простой вариант - PythonAnywhere:**

1. Зайди на https://www.pythonanywhere.com
2. Зарегистрируйся (бесплатно)
3. После входа увидишь Dashboard
4. В левом меню нажми **"Files"**
5. Нажми **"Upload a file"**
6. Или лучше: используй Git (см. инструкцию ниже)

**Или через Git на PythonAnywhere:**

1. В Dashboard → **"Files"**
2. Открой консоль (Bash)
3. Выполни:
```bash
git clone https://github.com/твой-username/твой-репозиторий.git
cd твой-репозиторий
python3.11 -m venv venv
source venv/bin/activate
pip install -r requirements.txt
python manage.py migrate
python manage.py collectstatic --noinput
```

4. В Dashboard → **"Web"**
5. Нажми **"Add a new web app"**
6. Выбери **"Manual configuration"** → **"Python 3.11"**
7. В разделе **"Code"** укажи путь к проекту
8. В разделе **"WSGI configuration file"** открой файл и измени на:

```python
import os
import sys

path = '/home/твой-username/твой-репозиторий'
if path not in sys.path:
    sys.path.insert(0, path)

os.environ['DJANGO_SETTINGS_MODULE'] = 'myproject.settings'

from django.core.wsgi import get_wsgi_application
application = get_wsgi_application()
```

9. Нажми **"Reload"** (зелёная кнопка)
10. Открой ссылку на твой сайт (будет типа: `твой-username.pythonanywhere.com`)

## 🎯 Главное для сдачи:

1. ✅ Проект загружен на GitHub (ссылка на репозиторий)
2. ✅ Проект развёрнут на сервере (ссылка на сайт)
3. ✅ Отправь обе ссылки преподавателю

## ❓ Если что-то не работает:

**GitHub требует токен вместо пароля:**
1. GitHub → Settings → Developer settings → Personal access tokens → Tokens (classic)
2. Generate new token
3. Выбери права: `repo`
4. Скопируй токен
5. Используй его как пароль при `git push`

**PythonAnywhere не работает:**
- Проверь, что все файлы загружены
- Проверь путь в WSGI файле
- Проверь логи (Dashboard → Web → Error log)

## 📝 Что отправить преподавателю:

1. Ссылка на GitHub репозиторий
2. Ссылка на развёрнутый сайт
3. Краткое описание: "Проект развёрнут на PythonAnywhere"

