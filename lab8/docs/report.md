# Лабораторная работа №8. Xano

**Студент:** Гончаревич Максим, группа ПИ-24  
**Платформа:** Xano (Free Instance)  
**Workspace:** `lab8-goncharevich-api`  
**API-группа:** `lab8-goncharevich-api`  
**Swagger (публичный):** <https://x8ki-letl-twmt.n7.xano.io/api:pSueJIKD>  
**Базовый URL API:** `https://x8ki-letl-twmt.n7.xano.io/api:pSueJIKD`  
**Экспорт:** [`exports/openapi.json`](../exports/openapi.json), XanoScript эндпоинтов в [`exports/`](../exports/)

## Краткое описание

Спроектирован и собран бэкенд сервиса проката велосипедов. В Xano созданы
четыре связанные таблицы, по 10 реалистичных записей в каждой, и девять
REST-эндпоинтов: CRUD для аренды, фильтрация по статусу, пагинация с
сортировкой и агрегированная статистика. Все эндпоинты опубликованы и
описаны в Swagger; фамилия **Goncharevich** видна в заголовке Swagger и в
названии workspace.

## Модель данных

### Таблицы и поля

| Таблица | Поле | Тип | Назначение |
|---|---|---|---|
| bikes | id | int | первичный ключ |
| | created_at | timestamp | дата создания |
| | name | text | модель велосипеда |
| | type | enum | road / mountain / city / kids |
| | year | int | год выпуска |
| | price_per_day | decimal | цена аренды за день |
| | is_available | boolean | доступен ли велосипед |
| customers | id | int | первичный ключ |
| | created_at | timestamp | дата создания |
| | full_name | text | ФИО клиента |
| | email | text | e-mail |
| | phone | text | телефон |
| | loyalty_points | int | бонусные баллы |
| rentals | id | int | первичный ключ |
| | created_at | timestamp | дата создания |
| | bike_id | reference → bikes | арендованный велосипед |
| | customer_id | reference → customers | клиент |
| | start_date | timestamp | начало аренды |
| | end_date | timestamp | конец аренды |
| | status | enum | active / completed / cancelled |
| | total_price | decimal | стоимость аренды |
| | notes | text | комментарий |
| maintenance | id | int | первичный ключ |
| | created_at | timestamp | дата создания |
| | bike_id | reference → bikes | обслуживаемый велосипед |
| | description | text | описание работ |
| | cost | decimal | стоимость работ |
| | is_done | boolean | выполнено ли ТО |
| | done_at | timestamp | дата выполнения |

Использованы типы: **text, integer, decimal, boolean, timestamp, enum,
reference** — все обязательные типы из задания.

### Связи

1. `rentals.bike_id` → `bikes.id`;
2. `rentals.customer_id` → `customers.id`;
3. `maintenance.bike_id` → `bikes.id`.

Итого три связи reference (требование — минимум две). В интерфейсе Xano
references отображаются как связанные значения: в таблице аренды вместо
числовых id видны «Trek FX 2», «Анна Смирнова» и т. д.

### Данные

В каждой таблице по 10 записей: 10 велосипедов, 10 клиентов, 10 аренд,
10 записей обслуживания. Данные создавались через Metadata API Xano и
проверены в интерфейсе (Record Count = 10).

Служебная таблица `user` (0 записей) создана Xano автоматически для
аутентификации; в предметную модель она не входит и не учитывается в
требовании «10 записей в каждой таблице».

## Промпт для ИИ и ответ

### Промпт

> «Придумай уникальную предметную область для учебного бэкенда на Xano.
> Нужно 3–4 связанные таблицы, минимум 2 связи reference, поля типов text,
> integer, decimal, boolean, timestamp, enum, reference. Опиши модель данных
> и предложи минимум 4 REST-эндпоинта: список, получение по id, создание,
> обновление. Укажи, где нужны path- и query-параметры. Добавь одну полезную
> агрегацию».

### Ответ ИИ (сокращённо)

> Предметная область — сервис проката велосипедов. Таблицы:
>
> 1. **bikes** — name (text), type (text), year (integer), price_per_day
>    (decimal), is_available (boolean).
> 2. **customers** — full_name (text), email (text), phone (text),
>    loyalty_points (integer).
> 3. **rentals** — bike_id (reference), customer_id (reference), start_date и
>    end_date (timestamp), status (text), total_price (decimal).
> 4. **maintenance** — bike_id (reference), description (text), cost
>    (decimal), is_done (boolean), done_at (timestamp).
> 5. **payments** — справочник платежей (rental_id, amount, method, paid_at).
>
> Эндпоинты: `GET /rentals`, `GET /rentals/{id}`, `POST /rentals`,
> `PUT /rentals/{id}`. Фильтрацию предложено делать через тело запроса, а
> `total_price` вычислять автоматически при создании аренды через
> middleware. Для сортировки ИИ предложил принимать имя поля в параметре
> `sort`.

## Что исправлено после проверки

1. **Убрана пятая таблица `payments`.** Для задания достаточно 3–4 таблиц;
   платежи не участвуют в сценариях и только усложняли модель. Осталось
   четыре таблицы с тремя связями.
2. **Статусы переведены в enum.** Вместо свободного текста у `rentals.status`
   заданы значения `active / completed / cancelled`, у `bikes.type` —
   `road / mountain / city / kids`. Это даёт валидацию на уровне базы.
3. **Добавлен integer-поле `bikes.year`.** В схеме ИИ integer-поля были только
   у клиентов; для полноты типов добавлен год выпуска велосипеда.
4. **`total_price` хранится как decimal.** Автоматический расчёт через
   middleware/triggers недоступен на Free-тарифе и избыточен для учебной
   работы, поэтому стоимость записывается в запись аренды.
5. **Фильтрация вынесена в query-параметр.** Вместо тела запроса сделан
   `GET /rentals-search?status=active` — это соответствует REST и требованию
   «эндпоинт с query-параметром».
6. **Сортировка сделана условной.** Xano не позволяет подставлять `$input` в
   направление сортировки (`db.query` принимает только `asc/desc`), поэтому
   реализовано условие `if order == "asc" / else`, а `page` и `per_page`
   передаются в `paging`.
7. **Добавлен эндпоинт агрегации** `GET /stats/rentals`, которого не было в
   ответе ИИ: он возвращает количество аренд по статусам и число доступных
   велосипедов.

## Эндпоинты

| Метод | Путь | Параметры | Назначение |
|---|---|---|---|
| GET | `/rentals` | — | список аренд, сортировка по дате создания |
| GET | `/rentals/{rentals_id}` | path: `rentals_id` | одна аренда по id |
| POST | `/rentals` | body: поля аренды | создание аренды |
| PUT | `/rentals/{rentals_id}` | path + body | полное обновление |
| PATCH | `/rentals/{rentals_id}` | path + body | частичное обновление |
| DELETE | `/rentals/{rentals_id}` | path: `rentals_id` | удаление |
| GET | `/rentals-search` | query: `status` | фильтрация по статусу |
| GET | `/rentals-paged` | query: `page`, `per_page`, `order` | пагинация и сортировка |
| GET | `/stats/rentals` | — | агрегированная статистика |

Примеры запросов:

```http
GET https://x8ki-letl-twmt.n7.xano.io/api:pSueJIKD/rentals-search?status=active
GET https://x8ki-letl-twmt.n7.xano.io/api:pSueJIKD/rentals-paged?page=1&per_page=3&order=asc
GET https://x8ki-letl-twmt.n7.xano.io/api:pSueJIKD/stats/rentals
```

## Пагинация и сортировка

Эндпоинт `GET /rentals-paged` принимает `page`, `per_page` и `order`
(`asc`/`desc`), применяет `db.query` с `paging` и возвращает метаданные:
`itemsReceived`, `curPage`, `nextPage`, `prevPage`, `offset`, `perPage`,
`itemsTotal`, `pageTotal`, `items`.

Проверка: `?page=1&per_page=3&order=asc` вернул 3 записи (id 1, 2, 3) и
`itemsTotal: 10`, `pageTotal: 4`; `?page=2&per_page=3&order=desc` вернул
id 7, 6, 5 и `curPage: 2`.

![Настройки пагинации и сортировки](../screenshots/06-pagination.png)

## Агрегация статистики

Эндпоинт `GET /stats/rentals` выполняет четыре запроса с `return = {type:
"count"}` и собирает результат:

```json
{
  "total": 10,
  "active": 4,
  "completed": 5,
  "available_bikes": 7
}
```

Агрегация считается на бэкенде, клиенту приходит готовый JSON.

![Выполнение stats-эндпоинта в Swagger](../screenshots/07-swagger-execute.png)

## Работа со Swagger

Публичный Swagger доступен по ссылке
<https://x8ki-letl-twmt.n7.xano.io/api:pSueJIKD>. В нём видны все девять
операций, сгруппированных по `rentals`, `rentals-paged`, `rentals-search`,
`stats`, а также заголовок **lab8-goncharevich-api** и описание с фамилией.

В Swagger выполнены **Try it out → Execute** для `/stats/rentals`: показан
Curl-запрос, Request URL, код **200** и тело ответа с агрегатами. Эндпоинты
публичные, поэтому кнопка **Authorize** не требуется — токен не используется.

![Swagger со всеми эндпоинтами](../screenshots/05-swagger.png)

## Публикация и экспорт

- Swagger опубликован (Swagger → Public) и открывается без входа в Xano:
  <https://x8ki-letl-twmt.n7.xano.io/api:pSueJIKD>.
- Спецификация OpenAPI сохранена в
  [`exports/openapi.json`](../exports/openapi.json).
- XanoScript трёх кастомных эндпоинтов сохранён в
  [`exports/rentals-search.xs`](../exports/rentals-search.xs),
  [`exports/rentals-paged.xs`](../exports/rentals-paged.xs),
  [`exports/stats-rentals.xs`](../exports/stats-rentals.xs).

## Какие AI-промпты использовались

1. > «Придумай уникальную предметную область для учебного бэкенда на Xano:
   > 3–4 таблицы, минимум 2 связи reference, типы text, integer, decimal,
   > boolean, timestamp, enum, reference, и 4 REST-эндпоинта».

2. > «Как в Xano сделать эндпоинт с query-параметром для фильтрации по
   > статусу и чем это отличается от path-параметра?»

3. > «Как в XanoScript вернуть метаданные пагинации (curPage, itemsTotal,
   > pageTotal) и отсортировать записи по дате?»

4. > «Как в XanoScript реализовать условную сортировку asc/desc, если
   > направление нельзя передать переменной?»

5. > «Как посчитать количество записей по статусу и число доступных
   > велосипедов в одном эндпоинте и как открыть Swagger публично?»

## Освоенные компоненты и настройки Xano

- таблицы базы данных, поля типов text, integer, decimal, boolean, timestamp,
  enum, email, reference;
- связи reference между таблицами и отображение связанных записей;
- автоматическая генерация CRUD-эндпоинтов для таблицы;
- path- и query-параметры, валидация inputs (`min`, `max`, enum);
- XanoScript: `db.query`, `db.get`, `db.add`, `db.edit`, `db.patch`, `db.del`,
  `conditional`, `return`, `paging`;
- представление ответа с метаданными пагинации и totals;
- публикация Swagger и работа с Try it out / Execute / Curl;
- Metadata API: access token со scopes, создание таблиц/полей/записей,
  экспорт OpenAPI;
- workspace export (XanoScript MultiDoc) и ветки `v1` / `live`.

## Ограничения бесплатного тарифа

- **Rate limit 25 запросов за 20 секунд** — проявился при массовой загрузке
  записей через Metadata API; пришлось разбивать вставку на пачки и ждать.
- **Middleware и Triggers недоступны** на Free-тарифе, поэтому автоматический
  расчёт стоимости аренды не делался, а `total_price` хранится в записи.
- Free-инстанс общий, workspace один; доступны ограниченные ресурсы CPU и
  хранения.
- Лимит на отправку писем (100) не использовался — email-эндпоинт не
  реализовывался.

## Выводы

1. Xano позволяет собрать рабочий REST-бэкенд без написания классического
   кода: таблицы, связи и эндпоинты настраиваются визуально.
2. Генератор CRUD-эндпоинтов быстро закрывает базовые операции, но
   фильтрацию, пагинацию и агрегацию удобнее описывать через XanoScript.
3. Связи reference дают читаемые ответы: в записи аренды сразу видны
   велосипед и клиент, а не только их id.
4. Query-параметры лучше подходят для фильтрации и пагинации, path-параметры —
   для идентификации конкретной записи.
5. Публичный Swagger — удобная документация и способ проверить API без
   фронтенда; Try it out показывает запрос, ответ и Curl.
6. Ограничения Free-тарифа (rate limit, отсутствие middleware) влияют на
   архитектуру: часть логики приходится переносить в эндпоинты и хранимые
   поля.

## Состав работы

```text
lab8/
├── docs/
│   └── report.md
├── exports/
│   ├── openapi.json
│   ├── rentals-search.xs
│   ├── rentals-paged.xs
│   └── stats-rentals.xs
└── screenshots/
    ├── 01-dashboard.png
    ├── 02-database.png
    ├── 03-rentals-table.png
    ├── 04-endpoints.png
    ├── 05-swagger.png
    ├── 06-pagination.png
    └── 07-swagger-execute.png
```
