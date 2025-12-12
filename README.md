# Django - Развёртывание проекта на сервере

## Задание

Настроить работу проекта на сервере.

## Структура проекта

Проект готов к развёртыванию на сервере с настройками для production.

## Требования

- Python 3.8+
- Django 4.2+
- PostgreSQL (рекомендуется для production)
- Gunicorn
- Nginx (для production)

## Установка

```bash
pip install -r requirements.txt
python manage.py migrate
python manage.py collectstatic
python manage.py createsuperuser
```

## Запуск на сервере

### Development:
```bash
python manage.py runserver
```

### Production (с Gunicorn):
```bash
gunicorn myproject.wsgi:application --bind 0.0.0.0:8000
```

## Настройки для production

- `DEBUG = False` в production
- `ALLOWED_HOSTS` настроены
- Статические файлы собраны через `collectstatic`
- База данных настроена (PostgreSQL)
- Логирование настроено

## Развёртывание

См. файл `DEPLOYMENT.md` для подробных инструкций.

