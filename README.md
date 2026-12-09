# visual-programming-labs-Гончаревич

Лабораторные работы по дисциплине «Основы визуального программирования».

**Студент:** Гончаревич Максим

## Работы

| № | Тема | Папка |
|---|------|-------|
| 1 | Моделирование процессов (Git, BPMN, UML, Mermaid) | [`lab1/`](lab1/) |
| 2 | Node-RED — low-code потоки, API, MQTT, dashboard | [`lab2/`](lab2/) |
| 3 | Bubble — no-code разработка web-приложения | [`lab3/`](lab3/) |
| 4 | n8n — low-code автоматизация, Redis | [`lab4/`](lab4/) |
| 5 | TypeBot — чат-бот: сценарий, переменные, условие, webhook | [`lab5/`](lab5/) |
| 6 | Kodular — Android-приложение: компоненты, блоки, Notifier | [`lab6/`](lab6/) |
| 7 | Notion — базы данных, связи, формулы, кнопки, публикация | [`lab7/`](lab7/) |
| 8 | Xano — бэкенд: таблицы, связи, API, Swagger | [`lab8/`](lab8/) |

## Лабораторная работа №1. Моделирование процессов

**Тема процесса:** регистрация пациента в клинике.

Созданы описание процесса, BPMN-диаграмма, UML Activity Diagram, Sequence Diagram и Flowchart. Текстовые форматы (`.bpmn`, `.drawio`, Mermaid) хранятся рядом с экспортированными PNG, чтобы было видно разницу между текстовыми и бинарными файлами в `git diff`.

Материалы: [описание](lab1/docs/process_description.md) · [sequence](lab1/docs/sequence.md) · [flowchart](lab1/docs/flowchart.md) · [диаграммы](lab1/diagrams/) · [отчёт](lab1/report.md).

### Структура lab1

```text
lab1/
├── docs/
│   ├── process_description.md
│   ├── sequence.md
│   └── flowchart.md
├── diagrams/
│   ├── process.bpmn
│   ├── process-bpmn.png
│   ├── activity.drawio
│   ├── activity-uml.png
│   ├── sequence.png
│   └── flowchart.png
└── report.md
```

## Лабораторная работа №2. Node-RED

**Тема:** low-code потоки, REST API, MQTT, dashboard, Telegram-бот, файлы и контекст.

Node-RED установлен через npm. Собраны 12 отдельных потоков: inject → debug, function, switch, change, template, http request, MQTT с публичным брокером HiveMQ, три GET-эндпоинта, dashboard с gauge и графиком, Telegram-бот, чтение/запись файла и работа с `flow`/`global` context.

**Версии:** Node.js v24.23.0, Node-RED v5.0.10, node-red-dashboard 3.6.6, node-red-contrib-telegrambot 19.0.5.

Материалы: [отчёт](lab2/docs/report.md) · [API](lab2/docs/api.md) · [потоки](lab2/flows/) · [скриншоты](lab2/screenshots/).

### Структура lab2

```text
lab2/
├── docs/
│   ├── api.md        # описание GET-эндпоинтов и ошибок
│   └── report.md     # отчёт по лабораторной работе
├── flows/            # 12 потоков flow-NN-<имя>.json
└── screenshots/      # скриншоты потоков, dashboard и эндпоинтов
```

## Лабораторная работа №3. Bubble

**Тема приложения:** «Учёт расходов» — личный журнал трат с категориями, датами и итоговой суммой.

Приложение собрано с нуля на no-code платформе [Bubble](https://bubble.io) в новом приложении `expensesgoncharevich`:

- структура приложения (header + body + footer, форма, список расходов) сгенерирована встроенным AI-агентом Bubble по промпту;
- UI доработан вручную: заголовок «Учёт расходов — Максим», Global variable `primary-color`, стиль `Button Primary`, готовый компонент `Group Statistics` из панели COMPONENTS;
- данные: тип `Expense` — поля `title` (text), `amount` (number), `category` (text), `date` (date) плюс встроенные `Creator` (User), `Created Date` (date), `Modified Date` (date) и `Slug` (text); 3 записи в App data;
- логика: CRUD через Workflows — создание, чтение, изменение и удаление расхода, каждая операция отдельным workflow.

**Dev-версия:** <https://expensesgoncharevich.bubbleapps.io/version-test>

Материалы: [отчёт](lab3/docs/report.md) · [скриншоты](lab3/screenshots/)

### Структура lab3

```text
lab3/
├── docs/
│   └── report.md     # отчёт по лабораторной работе
└── screenshots/      # скриншоты по шагам (01-prompt.png ... 14-preview-delete.png)
```

## Лабораторная работа №4. n8n

**Тема:** low-code автоматизация: установка n8n в Docker, базовые и продвинутые ноды, Redis.

n8n 3.4.1 запущен в Docker Desktop (движок 29.10.1) с двумя volume: `/home/node/.n8n` (данные n8n) и `/data` (обмен JSON), порт `5678`. Собраны и выполнены 8 workflow: Manual Trigger → Set → Code, Code с базовым JavaScript, IF с двумя ветками, Set с `topic`/`timestamp`/`payload`, HTTP Request к публичному API, Schedule Trigger каждые 5 минут, а также Redis Set/Get и Delete/проверка отсутствия.

Во всех workflow используются фамилия **Гончаревич** и группа **ПИ-24**; ключ Redis — `goncharevich`.

**Версии:** n8n 3.4.1, Docker Engine 29.10.1, Redis 7.4.12.

Материалы: [отчёт](lab4/docs/report.md) · [Redis](lab4/docs/redis.md) · [workflow](lab4/flows/) · [скриншоты](lab4/screenshots/).

### Структура lab4

```text
lab4/
├── docs/
│   ├── report.md     # отчёт по лабораторной работе
│   └── redis.md      # Redis: запуск, credential, workflow, скриншоты
├── flows/            # экспорт n8n: flow-NN-<имя>.json
└── screenshots/      # скриншоты выполнения (01-version.png ... 18-redis-absent.png)
```

## Лабораторная работа №5. Чат-боты

**Трек:** C. TypeBot Cloud.

**Workspace:** `lab5-goncharevich`  
**Бот:** `lab5-goncharevich-bot`  
**Публичная ссылка:** <https://typebot.co/lab5-goncharevich-bot-s72wnrd>

Бот создан на основе готового шаблона FAQ и полностью русифицирован. В сценарий добавлены переменные `userName` и `contact`, условие `userName = Максим`, меню с кнопками, блоки заявки и своего вопроса, а также Webhook для интеграции с внешним сервисом. Бот опубликован, заголовок и описание изменены в Share → Site preview metadata.

Материалы: [отчёт](lab5/docs/report.md) · [экспорт flow](lab5/exports/flow-01-lab5-goncharevich-bot.json) · [скриншоты](lab5/screenshots/).

### Структура lab5

```text
lab5/
├── docs/
│   └── report.md     # отчёт по лабораторной работе
├── exports/          # экспорт flow из TypeBot
│   └── flow-01-lab5-goncharevich-bot.json
└── screenshots/      # скриншоты до/после, переменных, условия, webhook и тестов
```

## Лабораторная работа №6. Kodular

**Проект:** `lab6_goncharevich`  
**Приложение:** `lab6-goncharevich-hello`  
**Экспорт:** [lab6-goncharevich.aia](lab6/exports/lab6-goncharevich.aia)

Android-приложение «Приветствие» собрано в Kodular Creator. На экране (заголовок **Goncharevich PI-24**) размещены поле ввода имени, кнопка «Поздороваться», поле результата и обязательная подпись **Goncharevich, PI-24** (жирная, 18 pt). Компоненты названы с фамилией и группой (`*_Goncharevich_PI24`). В Blocks реализована проверка пустого поля: при пустом вводе выводится «Введите имя!», иначе — «Привет, <имя>!». Дополнительно реализовано уведомление **Notifier** — всплывающее уведомление после успешного приветствия.

Материалы: [отчёт](lab6/docs/report.md) · [экспорт .aia](lab6/exports/lab6-goncharevich.aia) · [скриншоты](lab6/screenshots/).

### Структура lab6

```text
lab6/
├── docs/
│   └── report.md     # отчёт по лабораторной работе
├── exports/
│   └── lab6-goncharevich.aia
└── screenshots/      # Screen1, блоки и фрагмент с Notifier
```

## Лабораторная работа №7. Notion

**Главная страница:** `lab7-goncharevich-notion`  
**Публичная страница:** <https://factual-learning-d56.notion.site/lab7-goncharevich-notion-430938bf23f7805e9d06f3145429a86b>  
**Экспорт:** [lab7-goncharevich.md](lab7/exports/lab7-goncharevich.md)

Трекер учебного проекта «Киноклуб: сайт» в Notion: четыре связанные базы
(Проекты, Задачи, Документы, Встречи) по 10 записей, три связи Relation,
формула `Deadline`, кнопка «Отметить выполненным» и два представления задач —
таблица и канбан. Дополнительно реализованы формула и Notion API.
Страница опубликована в веб, фамилия **Goncharevich** видна на главной.

Материалы: [отчёт](lab7/docs/report.md) · [схема данных](lab7/docs/schema.md) · [скриншоты](lab7/screenshots/).

### Структура lab7

```text
lab7/
├── docs/
│   ├── report.md          # отчёт по лабораторной работе
│   └── schema.md          # сущности, свойства, связи и формула
├── exports/
│   └── lab7-goncharevich.md
└── screenshots/           # главная страница, таблица, канбан, формула, кнопка, публикация, API
```

## Лабораторная работа №8. Xano

**Workspace:** `lab8-goncharevich-api`  
**Swagger:** <https://x8ki-letl-twmt.n7.xano.io/api:pSueJIKD>  
**Экспорт:** [openapi.json](lab8/exports/openapi.json)

Бэкенд сервиса проката велосипедов в Xano: четыре таблицы (`bikes`,
`customers`, `rentals`, `maintenance`) по 10 записей, три связи reference,
CRUD-эндпоинты аренды, фильтрация по статусу (`query`-параметр), пагинация с
сортировкой и метаданными, агрегированная статистика.
Фамилия **Goncharevich** видна в названии workspace и в заголовке Swagger.

Материалы: [отчёт](lab8/docs/report.md) · [Swagger](https://x8ki-letl-twmt.n7.xano.io/api:pSueJIKD) · [экспорт OpenAPI](lab8/exports/openapi.json) · [скриншоты](lab8/screenshots/).

### Структура lab8

```text
lab8/
├── docs/
│   └── report.md          # отчёт по лабораторной работе
├── exports/
│   ├── openapi.json
│   ├── rentals-search.xs
│   ├── rentals-paged.xs
│   └── stats-rentals.xs
└── screenshots/           # dashboard, база, таблица аренд, эндпоинты, Swagger, пагинация, Execute
```
