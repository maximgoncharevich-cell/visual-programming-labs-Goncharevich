# visual-programming-labs-Гончаревич

Лабораторные работы по дисциплине «Основы визуального программирования».

**Студент:** Гончаревич Максим

## Работы

| № | Тема | Папка |
|---|------|-------|
| 1 | Моделирование процессов (Git, BPMN, UML, Mermaid) | [`lab1/`](lab1/) |
| 2 | Node-RED — low-code потоки, API, MQTT, dashboard | [`lab2/`](lab2/) |
| 3 | Bubble — no-code разработка web-приложения | [`lab3/`](lab3/) |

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

Node-RED установлен через npm (ачивка 8). Собраны 12 отдельных потоков: inject → debug, function, switch, change, template, http request, MQTT с публичным брокером HiveMQ, три GET-эндпоинта, dashboard с gauge и графиком, Telegram-бот, чтение/запись файла и работа с `flow`/`global` context.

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

Приложение собрано на no-code платформе [Bubble](https://bubble.io):

- структура приложения (header + body + footer, формы, список задач) сгенерирована встроенным AI-ассистентом Bubble по промпту;
- UI доработан вручную: заменён заголовок hero-блока, создана Global variable `primary-color` и стиль `Button Primary`, фон кнопки привязан к переменной;
- данные: тип `Task` — поля `Название` (text), `Описание` (text), `Priority` (number), `Done` (yes/no), `Срок выполнения` (date), `Приоритет` (option set), `Статус` (option set), `Владелец` (User);
- логика: CRUD через Workflows — создание, чтение, изменение и удаление задачи, каждая операция отдельным workflow.

**Dev-версия:** <https://dailydo-68815.bubbleapps.io/version-test>

Материалы: [отчёт](lab3/docs/report.md) · [скриншоты](lab3/screenshots/)

### Структура lab3

```text
lab3/
├── docs/
│   └── report.md     # отчёт по лабораторной работе
└── screenshots/      # скриншоты по шагам (01-prompt.png ... 10-workflow-delete.png)
```
