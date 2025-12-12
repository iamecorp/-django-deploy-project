# Следующие шаги после успешной установки Django

## ✅ Что уже сделано:
- Django установлен
- Проект создан
- Сервер работает на http://127.0.0.1:8000

## 📋 Что делать дальше:

### Шаг 1: Создать суперпользователя

В терминале (где запущен сервер, нажми Ctrl+C чтобы остановить):

```bash
python manage.py createsuperuser
```

Введи:
- Username: admin (или свой)
- Email: (можно пропустить)
- Password: (придумай пароль)

### Шаг 2: Проверить админку

Запусти сервер снова:
```bash
python manage.py runserver
```

Открой: http://127.0.0.1:8000/admin

Войди с логином и паролем, которые создал.

### Шаг 3: Настроить для развёртывания

#### 3.1. Создать папку settings

В терминале (останови сервер Ctrl+C):

```bash
mkdir myproject\settings
```

#### 3.2. Создать файлы settings

**myproject/settings/__init__.py** (пустой файл):
```python
# Пустой файл
```

**myproject/settings/base.py** - скопируй весь код из `myproject/settings.py` и добавь в начало:

```python
import os
from pathlib import Path
from decouple import config

BASE_DIR = Path(__file__).resolve().parent.parent.parent
```

И измени:
- `SECRET_KEY = config('SECRET_KEY', default='django-insecure-change-this')`
- `DEBUG = config('DEBUG', default=True, cast=bool)`
- `ALLOWED_HOSTS = config('ALLOWED_HOSTS', default='localhost,127.0.0.1').split(',')`

**myproject/settings/development.py**:
```python
from .base import *

DEBUG = True
ALLOWED_HOSTS = ['localhost', '127.0.0.1']
```

**myproject/settings/production.py**:
```python
from .base import *

DEBUG = False
ALLOWED_HOSTS = []  # Заполнишь при развёртывании
```

#### 3.3. Изменить manage.py

Открой `manage.py` и найди строку:
```python
os.environ.setdefault('DJANGO_SETTINGS_MODULE', 'myproject.settings')
```

Замени на:
```python
os.environ.setdefault('DJANGO_SETTINGS_MODULE', 'myproject.settings.development')
```

#### 3.4. Создать .env файл

Создай файл `.env` в корне проекта (рядом с manage.py):

```
SECRET_KEY=django-insecure-твой-секретный-ключ-здесь
DEBUG=True
ALLOWED_HOSTS=localhost,127.0.0.1
```

### Шаг 4: Добавить myapp в INSTALLED_APPS

Открой `myproject/settings/base.py` и найди `INSTALLED_APPS`. Добавь `'myapp',`:

```python
INSTALLED_APPS = [
    'django.contrib.admin',
    'django.contrib.auth',
    'django.contrib.contenttypes',
    'django.contrib.sessions',
    'django.contrib.messages',
    'django.contrib.staticfiles',
    'myapp',  # <-- добавь эту строку
]
```

### Шаг 5: Собрать статические файлы

```bash
python manage.py collectstatic
```

Нажми `yes` когда спросит.

### Шаг 6: Проверить что всё работает

```bash
python manage.py runserver
```

Открой http://127.0.0.1:8000 - должно работать как раньше.

### Шаг 7: Инициализировать Git

```bash
git init
git add .
git commit -m "Initial commit: Django project"
```

### Шаг 8: Создать репозиторий на GitHub

1. Зайди на https://github.com
2. Нажми "New" (зелёная кнопка)
3. Назови репозиторий (например: `django-deploy-project`)
4. НЕ ставь галочки
5. Нажми "Create repository"

### Шаг 9: Загрузить на GitHub

GitHub покажет команды. Выполни (замени на свои данные):

```bash
git remote add origin https://github.com/твой-username/твой-репозиторий.git
git branch -M main
git push -u origin main
```

### Шаг 10: Развернуть на сервере

Самый простой вариант - **PythonAnywhere**:

1. Зайди на https://www.pythonanywhere.com
2. Зарегистрируйся (бесплатно)
3. В Dashboard → Files → загрузи проект
4. В Dashboard → Web → Add a new web app
5. Выбери Manual configuration → Python 3.11
6. Настрой WSGI файл
7. Перезагрузи веб-приложение

## Готово! 🎉

Твой проект развёрнут. Отправь ссылку преподавателю.

