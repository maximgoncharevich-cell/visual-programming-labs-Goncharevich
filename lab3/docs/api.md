# API Connector: JSONPlaceholder

Дополнительная ачивка лабораторной работы №3 (вариант 1). В приложении Bubble
`maximgoncharevich` настроен API Connector и собрана страница `api`, которая
показывает данные внешнего API и вызывает методы POST / PUT / DELETE.

## Выбранный API

**JSONPlaceholder** — публичный тестовый REST API для prototyping
(<https://jsonplaceholder.typicode.com>). Авторизация не требуется, лимитов на
учебные запросы нет. Важно: API имитационный — POST/PUT/DELETE возвращают
правдоподобный ответ, но не сохраняют изменения на сервере.

В Bubble создана коллекция **JSONPlaceholder** (API Connector → Add New
Collection) с четырьмя вызовами:

| Вызов Bubble | Метод | URL | Параметры | Что делает |
|---|---|---|---|---|
| `get_posts` | GET | `https://jsonplaceholder.typicode.com/posts` | — | читает список постов |
| `create_post` | POST | `https://jsonplaceholder.typicode.com/posts` | Body (JSON): `title` | создаёт пост, возвращает `id` |
| `update_post` | PUT | `https://jsonplaceholder.typicode.com/posts/1` | Body (JSON): `title` | заменяет пост №1 |
| `delete_post` | DELETE | `https://jsonplaceholder.typicode.com/posts/1` | — | удаляет пост №1, возвращает `{}` |

Для POST и PUT в API Connector выбран **Body type: JSON** и добавлен параметр
`title`; остальные поля JSONPlaceholder подставляет сам. Все четыре вызова
инициализированы в редакторе (кнопка **Initialize**), ответы разобраны как JSON
и сохранены как Data type для использования в приложении.

## Примеры запросов и ответов

### GET /posts

```http
GET https://jsonplaceholder.typicode.com/posts?_limit=5
```

```json
[
  {
    "userId": 1,
    "id": 1,
    "title": "sunt aut facere repellat provident occaecati excepturi optio reprehenderit",
    "body": "quia et suscipit\nsuscipit recusandae consequuntur expedita et cum..."
  }
]
```

В Bubble ответ используется как источник данных Repeating Group:
**Get data from external API → JSONPlaceholder → get_posts**. На странице
показываются первые 5 постов (ограничение задано в самом Repeating Group).

### POST /posts

```http
POST https://jsonplaceholder.typicode.com/posts
Content-Type: application/json

{ "title": "Лабораторная 3" }
```

```json
{ "title": "Лабораторная 3", "id": 101 }
```

### PUT /posts/1

```http
PUT https://jsonplaceholder.typicode.com/posts/1
Content-Type: application/json

{ "title": "Обновлённая задача" }
```

```json
{ "title": "Обновлённая задача", "id": 1 }
```

### DELETE /posts/1

```http
DELETE https://jsonplaceholder.typicode.com/posts/1
```

```json
{}
```

## Демонстрация через UI

На странице `api` (<https://maximgoncharevich.bubbleapps.io/version-test/api>):

- заголовок «Внешний API: JSONPlaceholder» и подпись про GET / POST / PUT / DELETE;
- **Repeating Group** с данными `get_posts` — на странице видны 5 постов (title и body);
- кнопки **POST — создать пост**, **PUT — обновить пост**, **DELETE — удалить пост**;
- у каждой кнопки свой workflow: вызов API → запись результата в custom state
  страницы → показ сообщения в Alert («POST выполнен», «PUT выполнен»,
  «DELETE выполнен»);
- внизу строка «ТВП: Гончаревич».

Скриншоты: `11-api-connector.png` (4 вызова в API Connector),
`11-api-workflows.png` (workflow кнопки POST), `11-api-ui.png` (GET-данные на
странице), `11-api-actions.png` (результат вызова DELETE).

## Ограничения и обработка ошибок

- JSONPlaceholder не хранит изменения: после POST/PUT/DELETE список `get_posts`
  не меняется, поэтому демонстрация показывает факт успешного вызова и ответ API,
  а не устойчивое состояние.
- В API Connector включена опция «Include errors in response and allow workflow
  actions to continue» — при ошибке workflow не обрывается, а получает ответ с
  ошибкой. Для учебного примера этого достаточно.
- Реальные параметры (URL, метод, Body, заголовки) можно менять в API Connector
  без изменения страницы: UI обращается к именам вызовов, а не к URL напрямую.

## Проверка через curl

```bash
curl "https://jsonplaceholder.typicode.com/posts?_limit=5"
curl -X POST https://jsonplaceholder.typicode.com/posts \
  -H "Content-Type: application/json" \
  -d '{"title":"Лабораторная 3"}'
curl -X PUT https://jsonplaceholder.typicode.com/posts/1 \
  -H "Content-Type: application/json" \
  -d '{"title":"Обновлённая задача"}'
curl -X DELETE https://jsonplaceholder.typicode.com/posts/1
```
