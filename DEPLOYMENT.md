# Инструкция по развёртыванию Django проекта на сервере

## Подготовка проекта к развёртыванию

### 1. Настройка settings.py

Создай файлы:
- `settings/base.py` - базовые настройки
- `settings/development.py` - для разработки
- `settings/production.py` - для production

### 2. Переменные окружения

Используй `.env` файл для секретных данных:
- SECRET_KEY
- DATABASE_URL
- DEBUG
- ALLOWED_HOSTS

### 3. Статические файлы

```bash
python manage.py collectstatic --noinput
```

### 4. Миграции

```bash
python manage.py migrate
```

## Развёртывание на сервере

### Вариант 1: PythonAnywhere (бесплатный)

1. Зарегистрируйся на https://www.pythonanywhere.com
2. Загрузи проект через Git или файловый менеджер
3. Настрой виртуальное окружение
4. Установи зависимости: `pip install -r requirements.txt`
5. Настрой базу данных
6. Запусти миграции
7. Собери статические файлы
8. Настрой WSGI файл
9. Перезагрузи веб-приложение

### Вариант 2: Heroku

1. Установи Heroku CLI
2. Создай `Procfile`:
   ```
   web: gunicorn myproject.wsgi --log-file -
   ```
3. Создай `runtime.txt` с версией Python
4. Закоммить изменения в Git
5. `heroku create`
6. `git push heroku main`
7. `heroku run python manage.py migrate`
8. `heroku run python manage.py createsuperuser`

### Вариант 3: VPS (DigitalOcean, AWS, etc.)

1. Подключись к серверу по SSH
2. Установи Python, PostgreSQL, Nginx
3. Клонируй проект из Git
4. Настрой виртуальное окружение
5. Установи зависимости
6. Настрой PostgreSQL
7. Запусти миграции
8. Собери статические файлы
9. Настрой Gunicorn
10. Настрой Nginx как reverse proxy
11. Настрой SSL (Let's Encrypt)

## Чек-лист перед развёртыванием

- [ ] DEBUG = False в production
- [ ] ALLOWED_HOSTS настроены
- [ ] SECRET_KEY в переменных окружения
- [ ] База данных настроена
- [ ] Статические файлы собраны
- [ ] Миграции применены
- [ ] Логирование настроено
- [ ] Gunicorn настроен
- [ ] Nginx настроен (если используется)
- [ ] SSL сертификат установлен
- [ ] Резервное копирование настроено

## Полезные команды

```bash
# Проверка настроек
python manage.py check --deploy

# Сбор статических файлов
python manage.py collectstatic --noinput

# Применение миграций
python manage.py migrate

# Создание суперпользователя
python manage.py createsuperuser

# Запуск с Gunicorn
gunicorn myproject.wsgi:application --bind 0.0.0.0:8000

# Проверка логов
tail -f /var/log/gunicorn/error.log
```

