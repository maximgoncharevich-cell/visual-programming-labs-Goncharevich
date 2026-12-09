# Модель данных lab7 — трекер проекта «Киноклуб»

Предметная область: учебный проект по разработке сайта киноклуба. Команда
ведёт проекты, задачи, документы и встречи; всё связано с конкретным проектом.

## Сущности и свойства

### lab7 Projects — проекты

| Свойство | Тип | Назначение |
|---|---|---|
| Name | Title | название проекта |
| Lead | Person | ответственный из участников пространства |
| Timeline | Date | срок проекта |
| Бюджет, ₽ | Number | бюджет проекта в рублях |
| Tasks | Relation → lab7 Tasks | задачи проекта |
| Docs | Relation → lab7 Docs | документы проекта |
| Meetings | Relation → lab7 Meetings | встречи по проекту |

### lab7 Tasks — задачи

| Свойство | Тип | Назначение |
|---|---|---|
| Name | Title | формулировка задачи |
| Assignee | Person | исполнитель |
| Status | Status | Not started / In progress / Done |
| Due date | Date | дедлайн |
| Project | Relation → lab7 Projects | проект задачи |
| Deadline | Formula | текстовый статус дедлайна |
| Button | Button | «Отметить выполненным» |

### lab7 Docs — документы

| Свойство | Тип | Назначение |
|---|---|---|
| Name | Title | название документа |
| Project | Relation → lab7 Projects | проект документа |
| Type | Select | ТЗ, дизайн, API, отчёт и т. п. |
| Created by | Created by | автор записи |

### lab7 Meetings — встречи

| Свойство | Тип | Назначение |
|---|---|---|
| Name | Title | тема встречи |
| Project | Relation → lab7 Projects | проект встречи |
| Attendees | Person | участники |
| Date | Date | дата встречи |

## Связи

```mermaid
erDiagram
    PROJECTS ||--o{ TASKS : "Tasks / Project"
    PROJECTS ||--o{ DOCS : "Docs / Project"
    PROJECTS ||--o{ MEETINGS : "Meetings / Project"

    PROJECTS {
        title Name
        person Lead
        date Timeline
        number Budget
    }
    TASKS {
        title Name
        status Status
        date DueDate
        relation Project
        formula Deadline
    }
    DOCS {
        title Name
        select Type
        relation Project
    }
    MEETINGS {
        title Name
        date Date
        relation Project
    }
```

Связи двусторонние: в `lab7 Projects` видны все задачи, документы и встречи
проекта, а в дочерних базах — обратное свойство `Project`. Итого три связи
Relation (требование — минимум две).

## Формула Deadline

```text
if(empty(prop("Due date")), "Без срока",
  if(prop("Due date") < now(), "Просрочено", "В срок"))
```

Формула возвращает текст: «Без срока», если дата не заполнена, «Просрочено»,
если дедлайн уже прошёл, иначе «В срок».

## Кнопка «Отметить выполненным»

Кнопка (свойство типа Button в `lab7 Tasks`) выполняет действие
**Edit this page → Status = Done**: одним нажатием в таблице задача переводится
в статус Done.

## Представления

Для `lab7 Tasks` настроены два представления:

- **Table** — таблица со всеми свойствами, включая формулу `Deadline`;
- **Board** — канбан по свойству `Status` (Not started / In progress / Done).
