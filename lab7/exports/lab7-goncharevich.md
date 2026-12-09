# lab7-goncharevich-notion

Экспорт главной страницы рабочего пространства Notion (Markdown).

**Студент:** Гончаревич Максим, ПИ-24  
**Публичная страница:** <https://factual-learning-d56.notion.site/lab7-goncharevich-notion-430938bf23f7805e9d06f3145429a86b>

## Goncharevich

Учебный проект по Notion: проекты, задачи, документы, встречи и команда.
Гончаревич Максим, ПИ-24.

## Базы данных

| База данных | Записей | Связи |
|---|---|---|
| lab7 Projects | 10 | Задачи, Документы, Встречи |
| lab7 Tasks | 10 | Проект |
| lab7 Docs | 10 | Проект |
| lab7 Meetings | 10 | Проект |

## Что реализовано

- 4 базы данных: Проекты, Задачи, Документы, Встречи
- Связи: Проекты ↔ Задачи, Проекты ↔ Документы, Проекты ↔ Встречи
- Формула Deadline в Задачах: Без срока / Просрочено / В срок
- Кнопка «Отметить выполненным» переводит задачу в статус Done
- Два представления базы Задачи: таблица и канбан (Board)

## Публичная страница

<https://factual-learning-d56.notion.site/lab7-goncharevich-notion-430938bf23f7805e9d06f3145429a86b>

## Состав моделей

### lab7 Projects

- Name — Title
- Lead — Person
- Timeline — Date
- Бюджет, ₽ — Number
- Tasks — Relation → lab7 Tasks
- Docs — Relation → lab7 Docs
- Meetings — Relation → lab7 Meetings

### lab7 Tasks

- Name — Title
- Assignee — Person
- Status — Status (Not started / In progress / Done)
- Due date — Date
- Project — Relation → lab7 Projects
- Deadline — Formula: `if(empty(prop("Due date")), "Без срока", if(prop("Due date") < now(), "Просрочено", "В срок"))`
- Button — «Отметить выполненным» (Edit this page → Status = Done)

### lab7 Docs

- Name — Title
- Project — Relation → lab7 Projects
- Type — Select
- Created by — Created by

### lab7 Meetings

- Name — Title
- Project — Relation → lab7 Projects
- Attendees — Person
- Date — Date

## Представления

- lab7 Tasks — Table
- lab7 Tasks — Board (группировка по Status)

## Проекты (10 записей)

1. Киноклуб: сайт
2. Мобильное приложение
3. Дашборд аналитики
4. Бот поддержки
5. База знаний
6. API интеграции
7. Дизайн-система
8. Тестирование
9. Деплой
10. Документация

## Задачи (10 записей)

1. Собрать требования
2. Сверстать макет
3. Настроить базу данных
4. Написать API
5. Подключить интеграцию
6. Провести тестирование
7. Исправить баги
8. Подготовить документацию
9. Провести демо
10. Задеплоить проект

## Документы (10 записей)

1. ТЗ
2. Архитектура
3. API-спецификация
4. Гайд по установке
5. Чек-лист тестирования
6. Отчёт по проекту
7. Презентация
8. Регламент работы
9. Дизайн-гайд
10. Roadmap

## Встречи (10 записей)

1. Старт проекта
2. Демо макета
3. Ревью API
4. Тестирование
5. Ретро спринта
6. Планирование
7. Встреча с заказчиком
8. Демо проекта
9. Итоги
10. Защита
