# Отчёт по лабораторной работе №2. Node-RED

**Студент:** Гончаревич Максим  
**Группа:** ПИ-24  
**Репозиторий:** <https://github.com/maximgoncharevich-cell/visual-programming-labs-Goncharevich>  
**Папка работы:** `lab2/`

## 1. Краткое описание выполненного

В лабораторной работе освоен Node-RED как low-code инструмент визуального программирования. Node-RED установлен через npm, запущен локально на `http://localhost:1880`, собраны и задеплоены 12 отдельных потоков:

1. `inject → debug` с периодической отправкой сообщения;
2. `function` с обработкой числа и возвратом объекта;
3. `switch` с ветвлением по значению;
4. `change` с изменением `topic`, `timestamp` и `payload`;
5. `template` с Mustache-шаблоном, формирующим JSON;
6. `http request` к публичному API;
7. MQTT-публикация и подписка через публичный брокер HiveMQ;
8. три GET-эндпоинта (`/api/text`, `/api/info`, `/api/items/:category`);
9. dashboard с gauge и графиком температуры;
10. Telegram-бот с командами `/start`, `/help` и эхо-ответом;
11. запись и чтение JSON-файла;
12. счётчики в `flow` и `global` context.

## 2. Установка и версии

Docker на машине не установлен, поэтому использован npm-вариант установки.

| Компонент | Версия / значение |
|-----------|-------------------|
| Node.js | v24.23.0 |
| npm | 11.21.3 |
| Node-RED | 5.0.10 |
| node-red-dashboard | 3.6.6 |
| node-red-contrib-telegrambot | 19.0.5 |
| Порт | 1880 |
| Каталог данных (`userDir`) | `%TEMP%\opencode\nodered-lab2` |
| Файл потоков | `flows.json` |

Команды установки и запуска:

```powershell
npm install -g node-red node-red-dashboard node-red-contrib-telegrambot
node-red --userDir "$env:TEMP\opencode\nodered-lab2" -p 1880
```

Проверка версий:

```powershell
node -v          # v24.23.0
npm -v           # 11.21.3
npm list -g node-red node-red-dashboard node-red-contrib-telegrambot --depth=0
```

Версии также видны во фрагменте лога запуска Node-RED: [`00-versions.png`](../screenshots/00-versions.png).

## 3. Структура lab2

```text
lab2/
├── docs/
│   ├── api.md
│   └── report.md
├── flows/
│   ├── flow-01-inject-debug.json
│   ├── flow-02-function.json
│   ├── flow-03-switch.json
│   ├── flow-04-change.json
│   ├── flow-05-template.json
│   ├── flow-06-http-request.json
│   ├── flow-07-mqtt.json
│   ├── flow-08-endpoints.json
│   ├── flow-09-dashboard.json
│   ├── flow-10-telegram.json
│   ├── flow-11-files.json
│   └── flow-12-context.json
└── screenshots/
    └── *.png
```

Каждый поток лежит в отдельном JSON-файле и может быть импортирован в Node-RED через **☰ → Import**. Для уникальности во всех потоках используются фамилия и группа: `lab2/Гончаревич/...`, `student/Гончаревич/lab2/...`, `Гончаревич Максим`, `ПИ-24`.

## 4. Потоки

### 4.1. Inject → Debug

Inject отправляет строку «Гончаревич Максим» с `msg.topic = "lab2/Гончаревич/basic"` каждые 5 секунд. Debug настроен на **complete msg object**, поэтому в отладочной панели видны `payload`, `topic`, `_msgid` и остальные поля.

![01 Inject → Debug](../screenshots/01-inject-debug.png)

Файл: [`flow-01-inject-debug.json`](../flows/flow-01-inject-debug.json).

### 4.2. Function

Inject передаёт число `42`. Function node использует `const`/`let`, `if/else`, цикл `for`, массив и объект: строит массив квадратов чисел 1–5 и определяет чётность числа. Результат возвращается как объект в `msg.payload`.

![02 Function](../screenshots/02-function.png)

Файл: [`flow-02-function.json`](../flows/flow-02-function.json).

### 4.3. Switch

Inject передаёт числа `42` и `75`. Function node превращает значение в объект `{ value, category }`, после чего Switch проверяет `msg.payload.value >= 50`. Два выхода подключены к разным Debug: «выход 1: ≥ 50» и «выход 2: < 50». На скриншоте видно, что `75` уходит на первый выход, а `42` — на второй.

![03 Switch](../screenshots/03-switch.png)

Файл: [`flow-03-switch.json`](../flows/flow-03-switch.json).

### 4.4. Change / Set

Change node выполняет три правила:

- `Set msg.topic = "lab2/Гончаревич/change"`;
- `Set msg.timestamp = $now()` (JSONata);
- `Set msg.payload = "Изменено change-нодой"`.

Debug показывает complete msg object, поэтому видны все три изменения.

![04 Change](../screenshots/04-change.png)

Файл: [`flow-04-change.json`](../flows/flow-04-change.json).

### 4.5. Template

Inject передаёт объект с четырьмя полями (`name`, `surname`, `group`, `lab`). Template node с синтаксисом **Mustache** и форматом **JSON** формирует итоговый JSON-объект:

```json
{
  "student": "Гончаревич Максим",
  "group": "ПИ-24",
  "lab": 2,
  "topic": "lab2/Гончаревич/template"
}
```

![05 Template](../screenshots/05-template.png)

Файл: [`flow-05-template.json`](../flows/flow-05-template.json).

### 4.6. HTTP Request

Inject запускает GET-запрос к публичному API `https://api.chucknorris.io/jokes/random` без токена. В HTTP Request выбраны метод **GET** и **Return = a parsed JSON object**. Ответ выводится в Debug.

![06 HTTP Request](../screenshots/06-http-request.png)

Файл: [`flow-06-http-request.json`](../flows/flow-06-http-request.json).

### 4.7. MQTT с публичным брокером

Использован публичный брокер `broker.hivemq.com:1883`. Одна ветка раз в 5 секунд генерирует случайную температуру 18–28 °C и публикует её в топик `student/Гончаревич/lab2/temperature`. Вторая ветка подписана на тот же топик через `mqtt in` и выводит принятое сообщение в Debug. На скриншоте видно, что сообщение приходит обратно.

![07 MQTT](../screenshots/07-mqtt.png)

Файл: [`flow-07-mqtt.json`](../flows/flow-07-mqtt.json).

### 4.8. GET-эндпоинты

Реализованы три эндпоинта, у каждого свой `http in` и свой `http response`:

| Эндпоинт | Что делает |
|----------|------------|
| `GET /api/text` | возвращает текст `Node-RED lab2: Гончаревич Максим` |
| `GET /api/info` | возвращает JSON с полями `student`, `group`, `lab`, `timestamp` |
| `GET /api/items/:category?limit=N` | возвращает элементы категории; при неверной категории — 404, при неверном `limit` — 400 |

Полное описание с примерами запросов и ответов: [`docs/api.md`](api.md).

Редактор потока:

![08 GET endpoints](../screenshots/08-endpoints.png)

Успешный запрос `/api/text`:

![08 endpoints text](../screenshots/08-endpoints-text.png)

Успешный запрос `/api/info`:

![08 endpoints info](../screenshots/08-endpoints-info.png)

Успешный запрос `/api/items/books?limit=2`:

![08 endpoints items ok](../screenshots/08-endpoints-items-ok.png)

Ошибка 404 — `/api/items/unknown`:

![08 endpoints 404](../screenshots/08-endpoints-404.png)

Ошибка 400 — `/api/items/books?limit=99`:

![08 endpoints 400](../screenshots/08-endpoints-400.png)

Файл: [`flow-08-endpoints.json`](../flows/flow-08-endpoints.json).

### 4.9. Dashboard с gauge и графиком

Установлен `node-red-dashboard`. Создана вкладка «Лабораторная 2» и группа «Датчик температуры». Inject раз в 2 секунды имитирует датчик температуры 20–28 °C. Значение выводится на gauge (диапазон 0–40 °C) и на линейный график истории.

Редактор потока:

![09 Dashboard editor](../screenshots/09-dashboard-editor.png)

Страница dashboard `http://localhost:1880/ui`:

![09 Dashboard UI](../screenshots/09-dashboard-ui.png)

Файл: [`flow-09-dashboard.json`](../flows/flow-09-dashboard.json).

### 4.10. Telegram-бот

Установлен `node-red-contrib-telegrambot`. В потоке собраны:

- `telegram bot` — конфигурация бота `tvl_lab2_goncharevich_bot`;
- `telegram command` `/start` — приветствие;
- `telegram command` `/help` — справка по командам;
- `telegram receiver` — приём произвольного текста;
- `function` — формирование ответа;
- `telegram sender` — отправка сообщения.

После создания бота через BotFather токен был вставлен в поле **Token** узла `telegram bot` и поток задеплоен. Бот запустился в режиме polling, команды `/start`, `/help` и эхо-ответ на произвольный текст проверены в чате. У `telegram receiver` включён фильтр команд, поэтому команды обрабатываются только command-нодами и не дублируются эхо-ответом.

Скриншот чата:

![10 Telegram chat](../screenshots/10-telegram-chat.png)

Файл: [`flow-10-telegram.json`](../flows/flow-10-telegram.json).

> Токен в репозиторий не добавлялся: он хранится только локально в `flows_cred.json` каталога данных Node-RED, а в `flows.json` его нет.

### 4.11. Чтение и запись файла

Поток содержит две ветки:

- **Запись:** кнопка inject → function (формирует JSON с фамилией, группой, временем и температурой) → `file out` в `data/lab2/students.json`;
- **Чтение:** inject с задержкой 3 секунды после старта → `file in` → Debug.

Файл сохраняется в каталоге данных Node-RED и не удаляется при перезапуске. На скриншоте видно, что чтение возвращает сохранённый JSON с диска (`filename: data/lab2/students.json`).

![11 Files](../screenshots/11-files.png)

Файл: [`flow-11-files.json`](../flows/flow-11-files.json).

Пример сохранённого файла:

```json
{
  "student": "Гончаревич Максим",
  "group": "ПИ-24",
  "lab": 2,
  "savedAt": "2026-12-01T18:28:56.833Z",
  "temperature": 20.6
}
```

### 4.12. Работа с контекстом

Inject раз в секунду запускает function node, которая увеличивает два счётчика:

- `flow.get("counter")` / `flow.set("counter", ...)` — контекст потока;
- `global.get("lab2Counter")` / `global.set("lab2Counter", ...)` — глобальный контекст.

Значения живут между сообщениями, поэтому счётчики растут при каждом срабатывании inject.

![12 Context](../screenshots/12-context.png)

Файл: [`flow-12-context.json`](../flows/flow-12-context.json).

## 5. Использованные AI-промпты

Ниже — ключевые промпты, по которым генерировались фрагменты потоков и кода.

1. **Function node для 2.2:**
   > «Сгенерируй код function node для Node-RED. На вход приходит число в `msg.payload`. Используй `let`/`const`, `if/else`, цикл `for`, массив и объект. Верни объект с полями `input`, `squares`, `category`, где `category` — "чётное" или "нечётное".»

2. **Switch для 2.3:**
   > «Собери JSON-фрагмент потока Node-RED: inject → function → switch → два debug. Switch должен проверять `msg.payload.value >= 50` и отправлять сообщение на первый выход при истине и на второй при ложном результате.»

3. **Change для 2.4:**
   > «Покажи, как в Node-RED change-ноде задать три правила: `msg.topic`, `msg.timestamp` через JSONata `$now()` и `msg.payload`.»

4. **Template для 2.5:**
   > «Составь Mustache-шаблон для template node: на вход объект с полями `name`, `surname`, `group`, `lab`. Шаблон должен сформировать валидный JSON с полями `student`, `group`, `lab`, `topic`.»

5. **HTTP Request для 2.6:**
   > «Подбери публичный API без регистрации и токена для GET-запроса в Node-RED и покажи настройки http request: метод GET, Return = parsed JSON object.»

6. **MQTT для 2.7:**
   > «Собери ветку Node-RED: inject каждые 5 секунд → function с случайной температурой → mqtt out в `student/Гончаревич/lab2/temperature`, и mqtt in на тот же топик → debug. Брокер `broker.hivemq.com:1883`.»

7. **GET-эндпоинты для 2.8:**
   > «Напиши function node для `GET /api/items/:category?limit=N`: категории `books`, `food`, `tools`, `limit` от 1 до 3. При неизвестной категории верни 404, при неверном `limit` — 400. Заголовок `Content-Type: application/json; charset=utf-8`.»

8. **Dashboard для 2.9:**
   > «Собери JSON для Node-RED dashboard: вкладка, группа, ui_gauge 0–40 °C и ui_chart (line) для истории температуры. Inject раз в 2 секунды имитирует датчик.»

9. **Telegram для 2.10:**
   > «Собери поток node-red-contrib-telegrambot: команда `/start`, команда `/help`, приём произвольного текста и эхо-ответ через telegram sender.»

10. **Файлы и контекст для 2.11–2.12:**
    > «Собери flow с записью JSON в файл через file out и чтением через file in, а также flow со счётчиками `flow` и `global` context, которые увеличиваются на каждом сообщении.»

## 6. Освоенные ноды

| Нода | Где использована | Что освоено |
|------|------------------|-------------|
| `inject` | все потоки | payload, topic, repeat, once, delay |
| `debug` | все потоки | payload и complete msg object, вывод в sidebar и консоль |
| `function` | 02, 03, 07, 08, 09, 11, 12 | JS: переменные, условия, циклы, массивы, объекты, context |
| `switch` | 03 | правила ветвления и несколько выходов |
| `change` | 04 | set свойства, JSONata `$now()` |
| `template` | 05 | Mustache, property, format JSON |
| `http request` | 06 | GET, URL, parsed JSON |
| `mqtt in` / `mqtt out` | 07 | публичный брокер, топики, QoS |
| `http in` / `http response` | 08 | path/query params, статусы 200/400/404, заголовки |
| `ui_gauge` / `ui_chart` | 09 | dashboard, группы, вкладки, диапазоны |
| `telegram bot` / `command` / `receiver` / `sender` | 10 | команды, приём и отправка сообщений |
| `file` / `file in` | 11 | запись и чтение JSON, сохранение между перезапусками |
| `flow` / `global` context | 12 | счётчики, время жизни данных |

## 7. Установка через npm: отличия от Docker

Node-RED установлен не через Docker, а через npm:

```powershell
npm install -g node-red node-red-dashboard node-red-contrib-telegrambot
node-red --userDir "$env:TEMP\opencode\nodered-lab2" -p 1880
```

Версии: Node.js v24.23.0, Node-RED v5.0.10. Старт стабильный, редактор доступен на `http://localhost:1880`, dashboard — на `http://localhost:1880/ui`.

Отличия от Docker:

- npm-установка использует Node.js и npm, установленные на хост-машине, и не требует Docker Desktop;
- глобальные модули лежат в каталоге Node.js, а данные (`flows.json`, `settings.js`, файлы) — в `userDir`;
- Docker изолирует окружение и версии Node.js внутри контейнера, а при npm-установке версия Node.js общая для системы;
- для переноса npm-установки нужно отдельно переносить `userDir` и список глобальных пакетов, а Docker-контейнер переносится образом вместе с volume.

## 8. История коммитов

```text
fca64c6 lab2: update Telegram chat screenshot after command filtering
d063d07 lab2: filter commands in Telegram receiver to avoid duplicate echo
011d034 lab2: verify Telegram bot and add chat screenshot
7cd5a54 lab2: fill commit history in report
5fb9170 lab2: document GET endpoints, parameters and error cases
830b3c2 lab2: add screenshots for all flows, dashboard and API errors
4897a6c lab2: add dashboard, Telegram, file and context flows
7125fcb lab2: add template, HTTP request, MQTT and GET endpoints flows
eb14059 lab2: add basic Node-RED flows (inject, function, switch, change)
```

Полный список: `git log --oneline -- lab2`.

## 9. Выводы

В ходе работы я научился собирать потоки в Node-RED и деплоить их, а также увидел, что один и тот же инструмент позволяет решать разные задачи: от простой передачи сообщения до REST API, MQTT, dashboard и Telegram-бота. Удобно, что логика собирается из готовых нод визуально, а function node позволяет дописать недостающую логику на JavaScript. Отдельно понял, как работают контексты: `flow` хранит данные в пределах потока, `global` — для всего экземпляра Node-RED, а файл сохраняет данные между перезапусками. MQTT показал схему «публикация — подписка» на практике: сообщение уходит в топик и возвращается в подписанную ветку. GET-эндпоинты потребовали аккуратной работы со статусами и заголовками, а dashboard — настройки групп и диапазонов. Главная сложность — Telegram-бот: без токена BotFather он не запускается, но после вставки токена команды и эхо-ответ заработали. В целом Node-RED оказался удобным low-code инструментом для быстрого прототипирования интеграций.
