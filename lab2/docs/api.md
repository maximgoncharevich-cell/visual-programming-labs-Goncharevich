# REST API лабораторной работы №2

Все эндпоинты реализованы в потоке [`flows/flow-08-endpoints.json`](../flows/flow-08-endpoints.json) и доступны на локальном Node-RED:

```text
http://localhost:1880
```

Каждый эндпоинт собран по схеме `http in → function → http response`, у каждого свой `http in` и свой `http response`. Ответы отдают корректный `Content-Type` с кодировкой UTF-8.

| Метод | Путь | Назначение | Успешный статус |
|-------|------|------------|-----------------|
| GET | `/api/text` | Простой текстовый ответ | 200 |
| GET | `/api/info` | JSON с данными студента | 200 |
| GET | `/api/items/:category` | Список элементов по категории, параметр `limit` | 200 |

---

## 1. GET /api/text

Возвращает простую текстовую строку.

**Параметры:** нет.

**Пример запроса:**

```bash
curl -i http://localhost:1880/api/text
```

**Успешный ответ:**

```http
HTTP/1.1 200 OK
Content-Type: text/plain; charset=utf-8

Node-RED lab2: Гончаревич Максим
```

**Ошибки:** не предусмотрены — эндпоинт всегда возвращает 200.

Скриншот: [`08-endpoints-text.png`](../screenshots/08-endpoints-text.png).

---

## 2. GET /api/info

Возвращает JSON с информацией о студенте и лабораторной работе. Поле `timestamp` формируется в момент запроса.

**Параметры:** нет.

**Пример запроса:**

```bash
curl -i http://localhost:1880/api/info
```

**Успешный ответ:**

```http
HTTP/1.1 200 OK
Content-Type: application/json; charset=utf-8

{
  "student": "Гончаревич Максим",
  "group": "ПИ-24",
  "lab": 2,
  "timestamp": "2026-12-01T18:28:48.508Z"
}
```

**Ошибки:** не предусмотрены — эндпоинт всегда возвращает 200.

Скриншот: [`08-endpoints-info.png`](../screenshots/08-endpoints-info.png).

---

## 3. GET /api/items/:category

Возвращает список элементов выбранной категории. Использует **path parameter** `category` и **query parameter** `limit`.

### Параметры

| Параметр | Где | Тип | Обязательный | Допустимые значения |
|----------|-----|-----|--------------|---------------------|
| `category` | path | string | да | `books`, `food`, `tools` |
| `limit` | query | integer | нет (по умолчанию 5) | от 1 до 3 |

Доступные категории:

- `books` → `["BPMN", "UML", "Node-RED"]`
- `food` → `["пицца", "суши", "паста"]`
- `tools` → `["Docker", "Git", "VS Code"]`

### 3.1. Успешный запрос

```bash
curl -i "http://localhost:1880/api/items/books?limit=2"
```

```http
HTTP/1.1 200 OK
Content-Type: application/json; charset=utf-8

{
  "category": "books",
  "limit": 2,
  "items": ["BPMN", "UML"]
}
```

Скриншот: [`08-endpoints-items-ok.png`](../screenshots/08-endpoints-items-ok.png).

### 3.2. Ошибка 404 — неизвестная категория

Если `category` отсутствует в списке допустимых, возвращается 404 и перечень доступных категорий.

```bash
curl -i "http://localhost:1880/api/items/unknown"
```

```http
HTTP/1.1 404 Not Found
Content-Type: application/json; charset=utf-8

{
  "error": "category not found",
  "allowed": ["books", "food", "tools"]
}
```

Скриншот: [`08-endpoints-404.png`](../screenshots/08-endpoints-404.png).

### 3.3. Ошибка 400 — недопустимый limit

Если `limit` не является целым числом или выходит за диапазон 1–3, возвращается 400.

```bash
curl -i "http://localhost:1880/api/items/books?limit=99"
```

```http
HTTP/1.1 400 Bad Request
Content-Type: application/json; charset=utf-8

{
  "error": "limit must be an integer from 1 to 3",
  "got": "99"
}
```

Скриншот: [`08-endpoints-400.png`](../screenshots/08-endpoints-400.png).

### 3.4. Ошибка 400 — limit не число

```bash
curl -i "http://localhost:1880/api/items/books?limit=abc"
```

```http
HTTP/1.1 400 Bad Request
Content-Type: application/json; charset=utf-8

{
  "error": "limit must be an integer from 1 to 3",
  "got": "abc"
}
```

---

## Сводная таблица ошибок

| Код | Когда возникает | Тело ответа |
|-----|-----------------|-------------|
| 400 | `limit` не целое число или вне диапазона 1–3 | `{"error": "...", "got": "<значение>"}` |
| 404 | `category` не входит в `books`, `food`, `tools` | `{"error": "category not found", "allowed": [...]}` |

## Как проверить в браузере

1. Открыть <http://localhost:1880/api/text> — текстовая строка.
2. Открыть <http://localhost:1880/api/info> — JSON.
3. Открыть <http://localhost:1880/api/items/books?limit=2> — успешный ответ.
4. Открыть <http://localhost:1880/api/items/unknown> — 404.
5. Открыть <http://localhost:1880/api/items/books?limit=99> — 400.
