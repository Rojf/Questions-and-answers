# Questions-and-answers

API-сервис «Вопросы и ответы» Небольшой учебный сервис для публикации вопросов и ответов с простой, но корректной бизнес-логикой и чистой архитектурой.
Реализованы CRUD-методы для вопросов и ответов, валидация входных данных, каскадное удаление и автодокументация OpenAPI.

# Добовление новой зависимости через poetry

После того как будет внесеные новые зависимости с использованием Poetry

Тестовый пример:

```bash
poetry add fastapi
```

Нужо выполнить команду ниже чтобы внести в файл requirements/requirements-dev

Если у вас есть Make можно использовать:

```bash
make req
```

Если нету то так:

```bash
poetry export -f requirements.txt -o requirements.txt --without-hashes
poetry export -f requirements.txt -o requirements-dev.txt --only dev --without-hashes
```
