# visual-programming-labs-Гончаревич

Лабораторные работы по дисциплине «Основы визуального программирования».

**Студент:** Гончаревич Максим

## Работы

| № | Тема | Папка |
|---|------|-------|
| 1 | Моделирование процессов (Git, BPMN, UML, Mermaid) | [`lab1/`](lab1/) |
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
