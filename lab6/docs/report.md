# Лабораторная работа №6. Kodular

**Студент:** Гончаревич Максим, группа ПИ-24  
**Платформа:** Kodular Creator (Free)  
**Проект:** `lab6_goncharevich`  
**Приложение:** `lab6-goncharevich-hello`  
**Экспорт:** [`exports/lab6-goncharevich.aia`](../exports/lab6-goncharevich.aia)

## Краткое описание

Создано Android-приложение «Приветствие» в Kodular. На экране размещены
заголовок экрана **Goncharevich PI-24**, поле ввода имени, кнопка, результат
приветствия и обязательная подпись **Goncharevich, PI-24** на английском
(жирным шрифтом, 18 pt). Логика собрана в Blocks: при нажатии кнопки
проверяется, пустое ли поле, и выводится либо «Введите имя!», либо
«Привет, <имя>!». Дополнительно реализовано уведомление **Notifier**: после
успешного приветствия показывается всплывающее уведомление.

Имена проекта, экрана и всех компонентов содержат фамилию и группу:
`lab6_goncharevich`, заголовок экрана `Goncharevich PI-24`, компоненты
`*_Goncharevich_PI24`. В Kodular переименование самого экрана недоступно,
поэтому идентификация экрана задана его заголовком (Title), который виден в
шапке приложения.

## Базовое задание

### Компоненты Screen1

| Компонент | Свойство | Значение |
|---|---|---|
| LabelPrompt_Goncharevich_PI24 | Text | «Введите имя» |
| TextBox_Goncharevich_PI24 | Hint | «Ваше имя» |
| Button_Goncharevich_PI24 | Text | «Поздороваться» |
| LabelResult_Goncharevich_PI24 | Text | «Здесь будет приветствие» |
| LabelSign_Goncharevich_PI24 | Text | **Goncharevich, PI-24** (Font Bold, 18 pt) |
| Notifier_Goncharevich_PI24 | — | невидимый компонент для уведомления |
| Screen1 | Title | **Goncharevich PI-24** |

![Screen1 в дизайнере](../screenshots/01-screen1.png)

### Блоки

Логика:

```text
when Button_Goncharevich_PI24.Click
  if is empty TextBox_Goncharevich_PI24.Text
  then set LabelResult_Goncharevich_PI24.Text to "Введите имя!"
  else set LabelResult_Goncharevich_PI24.Text to join("Привет, ", TextBox_Goncharevich_PI24.Text, "!")
       call Notifier_Goncharevich_PI24.ShowAlert "Приветствие отправлено"
```

Использованы условный блок `if / then / else`, проверка `is empty`, блок
соединения строк `join` и обращение к свойству `TextBox_Goncharevich_PI24.Text`.

![Блоки базовой логики](../screenshots/02-blocks-base.png)

## Уведомление Notifier

После успешного приветствия вызывается `Notifier_Goncharevich_PI24.ShowAlert`
с текстом «Приветствие отправлено». Это демонстрирует работу невидимого
компонента и всплывающего уведомления.

![Фрагмент блоков с Notifier1.ShowAlert](../screenshots/03-notifier.png)

## Ссылка на проект

Проект не публиковался в Kodular Gallery. Для проверки приложен экспорт
[`lab6-goncharevich.aia`](../exports/lab6-goncharevich.aia): его можно
импортировать в Kodular Creator через **Project → Import project (.aia)**.

## Какие AI-промпты использовались

1. > «Как в Kodular собрать Screen1 с Label, TextBox, Button и ещё одним Label
   > для результата, чтобы фамилия Goncharevich была видна на экране?»

2. > «Как в блоках Kodular проверить, что TextBox пустой, и вывести либо
   > «Введите имя!», либо «Привет, <имя>!» через if/else и join?»

3. > «Как добавить Notifier и показать всплывающее уведомление после успешного
   > приветствия?»

4. > «Как экспортировать проект Kodular в .aia и какие ограничения у Free
   > тарифа?»

## Освоенные компоненты и блоки

**Компоненты:** Label, TextBox, Button, Notifier.  
**Блоки:** `when ... Click`, `if / then / else`, `is empty`, `set ... Text`,
`join`, `call ... ShowAlert`.  
**Экспорт:** `.aia` через **Project → Export selected project (.aia)**.

## Ограничения Free-тарифа Kodular

- до 10 проектов;
- до 10 МБ ассетов;
- до 5 расширений (extensions);
- на бесплатном тарифе доступен экспорт `.aia`, но публикация в Gallery и
  некоторые возможности могут быть ограничены.

## Выводы

1. Kodular позволяет собрать простое Android-приложение из визуальных
   компонентов и блоков без написания кода.
2. Для проверки пустого поля достаточно блока `is empty` и конструкции
   `if / then / else`; `join` собирает приветствие из строки и введённого имени.
3. Notifier — простой невидимый компонент, который добавляет обратную связь
   пользователю.
4. Экспорт `.aia` — удобный способ сдать проект: файл содержит Screen1, блоки и
   может быть импортирован в Kodular.

## Состав работы

```text
lab6/
├── docs/
│   └── report.md
├── exports/
│   └── lab6-goncharevich.aia
└── screenshots/
    ├── 01-screen1.png
    ├── 02-blocks-base.png
    └── 03-notifier.png
```
