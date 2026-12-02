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
│   └── activity-uml.png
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

**Тема приложения:** «Список задач» (to-do) — планирование дел с приоритетами и сроками.

Приложение собрано с нуля на no-code платформе [Bubble](https://bubble.io) в новом приложении `maximgoncharevich`:

- структура приложения (header + body + footer, формы, список задач) сгенерирована встроенным AI-агентом Bubble по промпту;
- UI доработан вручную: заголовок «Список задач — Максим», Global variable `primary-color`, стиль `Button Primary`, готовый компонент `Group Statistics` из панели COMPONENTS;
- данные: тип `Task` — поля `title` (text), `description` (text), `done` (yes/no), `priority` (text), `due_date` (date) плюс встроенные `Created By` (User), `Created Date` (date) и `Slug` (text); 6 записей в App data и ещё одна, созданная при проверке CRUD;
- логика: CRUD через Workflows — создание, чтение, изменение (выполнение и название) и удаление задачи, каждая операция отдельным workflow;
- дополнительная ачивка (вариант 1): API Connector + внешний REST API JSONPlaceholder — вызовы GET / POST / PUT / DELETE и страница `api` с демонстрацией.

**Dev-версия:** <https://maximgoncharevich.bubbleapps.io/version-test>  
**Страница API-демо:** <https://maximgoncharevich.bubbleapps.io/version-test/api>

Материалы: [отчёт](lab3/docs/report.md) · [API](lab3/docs/api.md) · [скриншоты](lab3/screenshots/)

### Структура lab3

```text
lab3/
├── docs/
│   ├── api.md        # описание API Connector и эндпоинтов JSONPlaceholder
│   └── report.md     # отчёт по лабораторной работе
└── screenshots/      # скриншоты по шагам (01-prompt.png ... 13-preview-update-delete.png)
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
