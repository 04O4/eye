# Projekt EYE  

## Dokumentacja https://1drv.ms/w/c/b3a3e9504e079498/EZD_UGi6f4pHgXZyOrqHbMcBEBCIDE6M4ac4iQbmYKUiYA?e=WZayex
  
## Django 5.1.6
  
# Ważne, trzeba sobie stworzyć venv, który będzie się znajdował w tej lokalizacji \eye\django-app\.venv

# instalacja
1) Zainstalowanie silnika baz danych MySQL(dostęp root:root - można zmienić w settings.py)
2) Zainstalować klienta baz danych
3) Utworzyć bazę danych eye_db
4) git pull https://github.com/04O4/eye
5) cd eye
6) python -m venv .venv
7) .\.venv\Scripts\activate 
8) python -m pip install django pytz pycryptodome mysqlclient uvicorn daphne
9) python django-app/python/manage.py makemigrations
10) python django-app/python/manage.py createsuperuser
11) python django-app/python/manage.py migrate
12) python django-app/python/manage.py runserver
