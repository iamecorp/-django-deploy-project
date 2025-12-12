# Пошаговая инструкция: Создание Django проекта с нуля

## Шаг 1: Создать папку проекта

```bash
cd C:\Users\user\Desktop\GB\django-sem6-deploy
```

## Шаг 2: Создать виртуальное окружение

```bash
python -m venv venv
```

## Шаг 3: Активировать виртуальное окружение

**Windows:**
```bash
venv\Scripts\activate
```

После активации в начале строки появится `(venv)`.

## Шаг 4: Установить Django и зависимости

```bash
pip install django gunicorn whitenoise python-decouple
```

Или установи все из requirements.txt:
```bash
pip install -r requirements.txt
```

## Шаг 5: Создать Django проект

```bash
django-admin startproject myproject .
```

Точка в конце важна! Она создаст проект в текущей папке.

## Шаг 6: Создать приложение

```bash
python manage.py startapp myapp
```

## Шаг 7: Запустить миграции

```bash
python manage.py migrate
```

## Шаг 8: Создать суперпользователя

```bash
python manage.py createsuperuser
```

Введи логин, email и пароль.

## Шаг 9: Запустить сервер и проверить

```bash
python manage.py runserver
```

Открой в браузере: http://127.0.0.1:8000

Должна открыться страница Django "The install worked successfully!".

## Шаг 10: Настроить для развёртывания

### 10.1. Создать структуру settings

Создай папку `myproject/settings/` и файлы:

**myproject/settings/__init__.py** (пустой файл)

**myproject/settings/base.py** - скопируй содержимое из `myproject/settings.py` и добавь:

```python
import os
from pathlib import Path
from decouple import config

BASE_DIR = Path(__file__).resolve().parent.parent.parent

SECRET_KEY = config('SECRET_KEY', default='django-insecure-change-this-in-production')

DEBUG = config('DEBUG', default=True, cast=bool)

ALLOWED_HOSTS = config('ALLOWED_HOSTS', default='localhost,127.0.0.1').split(',')

INSTALLED_APPS = [
    'django.contrib.admin',
    'django.contrib.auth',
    'django.contrib.contenttypes',
    'django.contrib.sessions',
    'django.contrib.messages',
    'django.contrib.staticfiles',
    'myapp',
]

MIDDLEWARE = [
    'django.middleware.security.SecurityMiddleware',
    'whitenoise.middleware.WhiteNoiseMiddleware',
    'django.contrib.sessions.middleware.SessionMiddleware',
    'django.middleware.common.CommonMiddleware',
    'django.middleware.csrf.CsrfViewMiddleware',
    'django.contrib.auth.middleware.AuthenticationMiddleware',
    'django.contrib.messages.middleware.MessageMiddleware',
    'django.middleware.clickjacking.XFrameOptionsMiddleware',
]

ROOT_URLCONF = 'myproject.urls'

TEMPLATES = [
    {
        'BACKEND': 'django.template.backends.django.DjangoTemplates',
        'DIRS': [],
        'APP_DIRS': True,
        'OPTIONS': {
            'context_processors': [
                'django.template.context_processors.debug',
                'django.template.context_processors.request',
                'django.contrib.auth.context_processors.auth',
                'django.contrib.messages.context_processors.messages',
            ],
        },
    },
]

WSGI_APPLICATION = 'myproject.wsgi.application'

DATABASES = {
    'default': {
        'ENGINE': 'django.db.backends.sqlite3',
        'NAME': BASE_DIR / 'db.sqlite3',
    }
}

AUTH_PASSWORD_VALIDATORS = [
    {
        'NAME': 'django.contrib.auth.password_validation.UserAttributeSimilarityValidator',
    },
    {
        'NAME': 'django.contrib.auth.password_validation.MinimumLengthValidator',
    },
    {
        'NAME': 'django.contrib.auth.password_validation.CommonPasswordValidator',
    },
    {
        'NAME': 'django.contrib.auth.password_validation.NumericPasswordValidator',
    },
]

LANGUAGE_CODE = 'ru-ru'
TIME_ZONE = 'Europe/Moscow'
USE_I18N = True
USE_TZ = True

STATIC_URL = '/static/'
STATIC_ROOT = BASE_DIR / 'staticfiles'

DEFAULT_AUTO_FIELD = 'django.db.models.BigAutoField'
```

**myproject/settings/development.py**:
```python
from .base import *

DEBUG = True
ALLOWED_HOSTS = ['localhost', '127.0.0.1']
```

**myproject/settings/production.py**:
```python
from .base import *
from decouple import config

DEBUG = False
ALLOWED_HOSTS = config('ALLOWED_HOSTS', default='').split(',')

# Безопасность
SECURE_SSL_REDIRECT = True
SESSION_COOKIE_SECURE = True
CSRF_COOKIE_SECURE = True
```

### 10.2. Изменить manage.py

Открой `manage.py` и измени строку:
```python
os.environ.setdefault('DJANGO_SETTINGS_MODULE', 'myproject.settings')
```
на:
```python
os.environ.setdefault('DJANGO_SETTINGS_MODULE', 'myproject.settings.development')
```

### 10.3. Создать .env файл

Создай файл `.env` в корне проекта:
```
SECRET_KEY=твой-секретный-ключ-здесь
DEBUG=True
ALLOWED_HOSTS=localhost,127.0.0.1
```

## Шаг 11: Собрать статические файлы

```bash
python manage.py collectstatic
```

Нажми `yes` когда спросит.

## Шаг 12: Инициализировать Git

```bash
git init
git add .
git commit -m "Initial commit"
```

## Шаг 13: Создать репозиторий на GitHub

1. Зайди на https://github.com
2. Нажми "New repository"
3. Назови репозиторий (например: `django-deploy-project`)
4. НЕ ставь галочки (README, .gitignore, license)
5. Нажми "Create repository"

## Шаг 14: Загрузить проект на GitHub

GitHub покажет команды. Выполни:

```bash
git remote add origin https://github.com/твой-username/твой-репозиторий.git
git branch -M main
git push -u origin main
```

## Шаг 15: Развернуть на сервере

### Вариант 1: PythonAnywhere (самый простой)

1. Зайди на https://www.pythonanywhere.com
2. Зарегистрируйся (бесплатно)
3. В Dashboard нажми "Files"
4. Загрузи проект через Git или файловый менеджер
5. В Dashboard нажми "Web"
6. Нажми "Add a new web app"
7. Выбери "Manual configuration" → "Python 3.11"
8. Настрой WSGI файл
9. Перезагрузи веб-приложение

### Вариант 2: Heroku

1. Установи Heroku CLI
2. Выполни:
```bash
heroku login
heroku create твой-проект-название
git push heroku main
heroku run python manage.py migrate
heroku run python manage.py createsuperuser
```

## Готово! 🎉

Твой проект развёрнут на сервере. Отправь ссылку преподавателю.

