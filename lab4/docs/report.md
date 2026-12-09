# Лабораторная работа №4. n8n

**Студент:** Гончаревич Максим, группа ПИ-24

**Тема:** low-code автоматизация в n8n: установка через Docker, базовые ноды, HTTP и расписание, Redis.

## Краткое описание

В работе я развернул n8n 3.4.1 в Docker Desktop (движок 29.10.1, Linux-контейнеры через WSL2) с двумя volume: для данных самого n8n (`/home/node/.n8n`) и для обмена файлами (`/data`). Инстанс слушает порт `5678`, владелец зарегистрирован на `http://localhost:5678`.

Собраны и вручную выполнены 8 workflow: шесть по базовым нодам (Manual Trigger, Set, Code, IF, HTTP Request, Schedule Trigger) и два по Redis (создание/чтение ключа и удаление с проверкой отсутствия). Все экспорты лежат в [`lab4/flows/`](../flows/), скриншоты — в [`lab4/screenshots/`](../screenshots/).

Во всех названиях workflow, в payload и в значениях используются фамилия **Гончаревич** и группа **ПИ-24**; ключ Redis — `goncharevich`, topic — `lab4/goncharevich/basic`.

## Стенд и версии

| Компонент | Версия |
|---|---|
| ОС | Windows 11 Pro, сборка 26300.9974 |
| Docker Desktop | 4.101.0 |
| Docker Engine (Linux) | 29.10.1 |
| WSL | 3.0.5 |
| n8n | 3.4.1 (`docker.n8n.io/n8nio/n8n:latest`) |
| Redis | 7.4.12 (образ `redis:7`) |

Скриншот страницы настроек с версией n8n:

![Версия n8n 3.4.1](../screenshots/01-version.png)

## Часть 1. Установка и запуск n8n

n8n запускается отдельным контейнером. Данные n8n (SQLite-база, ключ шифрования, настройки) вынесены в локальную папку `lab4/n8n-data`, а папка `lab4/data` подключена как `/data` — через неё я копировал JSON-файлы workflow внутрь контейнера и забирал экспорт обратно.

Команда запуска (PowerShell, путь к репозиторию сокращён до `<repo>`):

```powershell
docker run -d --name n8n -p 5678:5678 `
  -v "<repo>\lab4\n8n-data:/home/node/.n8n" `
  -v "<repo>\lab4\data:/data" `
  -e N8N_SECURE_COOKIE=false `
  -e GENERIC_TIMEZONE=Europe/Minsk `
  docker.n8n.io/n8nio/n8n
```

Что здесь важно:

- `-p 5678:5678` — порт, по которому открывается редактор (`http://localhost:5678`);
- `-v ...:/home/node/.n8n` — обязательный volume с данными n8n, иначе после пересоздания контейнера пропадут пользователь, credentials и workflow;
- `-v ...:/data` — второй volume, папка для импорта/экспорта JSON;
- `N8N_SECURE_COOKIE=false` — разрешает cookie по HTTP на localhost (без HTTPS сертификата);
- `GENERIC_TIMEZONE=Europe/Minsk` — часовой пояс для расписаний и `$now`.

После старта я проверил, что контейнер поднялся и отвечает:

```text
docker ps
n8n    Up ...   0.0.0.0:5678->5678/tcp, [::]:5678->5678/tcp

curl http://localhost:5678/healthz
200
```

Затем открыл `http://localhost:5678`, прошёл первичную регистрацию владельца (email, имя, пароль). На этом же шаге n8n предложил персонализацию и лицензию Community — оба шага можно пропустить, на работу workflow они не влияют.

## Часть 2. Ноды и workflow

Все workflow запускались кнопкой **Execute workflow** в редакторе, результаты видны на скриншотах: зелёные отметки на нодах, панель OUTPUT и сообщение `Workflow executed successfully`.

### 2.1. Manual Trigger → Set → Code

Файл: [`flow-01-manual-set.json`](../flows/flow-01-manual-set.json)

В ноде **Set** заданы два поля:

| Поле | Значение |
|---|---|
| `payload` | `Гончаревич Максим, группа ПИ-24, lab4` |
| `topic` | `lab4/goncharevich/basic` |

Нода **Code** получает данные через `$input.first().json`, выводит их в `console.log` и возвращает объект дальше:

```js
const data = $input.first().json;
console.log('payload =', data.payload);
console.log('topic   =', data.topic);
return [{ json: data }];
```

![Workflow 01 после выполнения](../screenshots/02-flow-01-manual-set.png)

![Выход ноды Code: payload и topic](../screenshots/03-flow-01-code-output.png)

### 2.2. Code node: базовый JavaScript

Файл: [`flow-02-code.json`](../flows/flow-02-code.json)

Схема: Manual Trigger → Code → NoOp. В коде используются `const` и `let`, объект, массив, цикл `for`, условие `if/else`; функция возвращает объект с полем `payload`:

```js
const student = { surname: 'Гончаревич', group: 'ПИ-24', lab: 4 };
let nodes = ['manual', 'code', 'if', 'set', 'http', 'schedule'];

const steps = [];
for (let i = 0; i < nodes.length; i++) {
  steps.push({ n: i + 1, node: nodes[i] });
}

let summary = '';
if (steps.length === 6) {
  summary = 'все базовые ноды покрыты';
} else {
  summary = 'набор нод неполный';
}

return [{ json: { payload: `Гончаревич / ПИ-24: ${summary}`, student, steps, total: steps.length } }];
```

![Workflow 02](../screenshots/04-flow-02-code.png)

![Результат выполнения Code: payload, массив шагов, объект student](../screenshots/05-flow-02-code-output.png)

### 2.3. IF node

Файл: [`flow-03-if.json`](../flows/flow-03-if.json)

Схема: Manual Trigger → Code → IF → две ветки NoOp (true/false). Code считает балл и формирует `payload` (`ok` при балле ≥ 4), а IF проверяет строковое условие `{{ $json.payload }} equals "ok"`. При выполнении пошла ветка **true**, ветка **false** осталась неактивной — это видно по подсветке соединений.

![Workflow 03: сработала ветка true](../screenshots/06-flow-03-if.png)

### 2.4. Set: topic, timestamp, payload

Файл: [`flow-04-set.json`](../flows/flow-04-set.json)

В **Set** задаются три поля: `topic = lab4/goncharevich/set`, `timestamp = {{ $now.toISO() }}`, `payload` со фамилией и группой. Нода **Code** показывает полный объект сообщения, который пришёл из Set:

```js
return items.map((item) => ({
  json: {
    completeMessage: item.json,
    fields: Object.keys(item.json),
    processedAt: new Date().toISOString(),
  },
}));
```

![Workflow 04](../screenshots/07-flow-04-set.png)

![Complete message: topic, timestamp, payload и список полей](../screenshots/08-flow-04-complete-message.png)

### 2.5. HTTP Request

Файл: [`flow-05-http.json`](../flows/flow-05-http.json)

Схема: Manual Trigger → HTTP Request → Code. Запрос: метод **GET**, URL `https://catfact.ninja/fact`, Response Format — **JSON** (публичный API без токена). Code перекладывает ответ в удобный вид и добавляет подпись студента:

```js
return $input.all().map((item) => ({
  json: {
    student: 'Гончаревич',
    group: 'ПИ-24',
    fact: item.json.fact,
    factLength: item.json.length,
    source: 'https://catfact.ninja/fact',
  },
}));
```

![Workflow 05](../screenshots/09-flow-05-http.png)

![Ответ API и результат Code](../screenshots/10-flow-05-http-output.png)

### 2.6. Schedule Trigger

Файл: [`flow-06-schedule.json`](../flows/flow-06-schedule.json)

Триггер настроен на запуск **каждые 5 минут** (`minutesInterval: 5`). Code возвращает текущее время в ISO и локальном формате:

```js
const now = new Date();
return [{ json: {
  student: 'Гончаревич',
  group: 'ПИ-24',
  iso: now.toISOString(),
  local: now.toLocaleString('ru-RU'),
  trigger: 'Schedule Trigger, каждые 5 минут',
} }];
```

Для скриншота workflow выполнен вручную; при активации он запускается по расписанию каждые 5 минут.

![Workflow 06](../screenshots/11-flow-06-schedule.png)

![Текущее время из Code](../screenshots/12-flow-06-schedule-output.png)

## Часть 3. Redis

Redis 7 поднят отдельным контейнером, в n8n создан credential с хостом `host.docker.internal` и портом `6379`. Собраны два workflow:

- [`flow-09-redis.json`](../flows/flow-09-redis.json) — Manual Trigger → Redis Set (`goncharevich`) → Redis Get;
- [`flow-10-redis.json`](../flows/flow-10-redis.json) — Manual Trigger → Redis Delete (`goncharevich`) → Redis Exists (Get).

Подробное описание, настройка credential, выводы и разбор скриншотов — в отдельном файле [`redis.md`](redis.md).

![Workflow 09: создание и чтение ключа](../screenshots/13-flow-09-redis.png)

![Redis Set: ключ goncharevich и значение](../screenshots/14-flow-09-redis-set.png)

![Ключ создан, Redis Get вернул значение](../screenshots/15-flow-09-redis-get.png)

![Workflow 10: удаление и проверка отсутствия](../screenshots/16-flow-10-redis.png)

![Redis Delete: удаление ключа goncharevich](../screenshots/17-flow-10-redis-delete.png)

![После удаления Get возвращает null](../screenshots/18-flow-10-redis-absent.png)

## Часть 4. Дополнительные интеграции

Дополнительные интеграции в этой работе не использовались.

## Какие AI-промпты использовались

Ниже — ключевые запросы, с которыми я работал над лабораторной (цитаты из рабочей переписки с ассистентом).

1. > «Смотрим лабу 4 из файла. Нужно поднять n8n в Docker: порт 5678, volume на `/home/node/.n8n` и второй volume на `/data`, потом зарегистрироваться на `localhost:5678`.»

   Результат: команда `docker run`, объяснение, зачем нужен каждый volume, и порядок первичной регистрации.

2. > «Сгенерируй JSON для импорта в n8n: Manual Trigger → Set → Code, в Set поля `payload` с фамилией и `topic = lab4/goncharevich/basic`, Code выводит данные в консоль и возвращает их дальше.»

   Результат: заготовка `flow-01-manual-set.json`, которую я импортировал и выполнил в своём инстансе.

3. > «Почему Redis-нода из контейнера n8n не подключается к `localhost:6379`? Что писать в Host?»

   Результат: объяснение, что `localhost` внутри контейнера — это сам контейнер n8n, поэтому нужен `host.docker.internal:6379`.

4. > «В Redis-ноде n8n нет операции Exists. Чем проверить, что ключ удалён, и как честно описать это в отчёте?»

   Результат: проверка через Redis Get (после удаления возвращает `null`) и пояснение в `redis.md`, почему это корректная замена.

5. > «Сделай скриншоты всех workflow после ручного запуска и подпиши, где видно `payload`, complete message и ответ API.»

   Результат: набор скриншотов `02`–`12`, где открыта панель OUTPUT соответствующей ноды.

6. > «Проверь экспорт workflow и имена файлов: `flow-01-manual-set.json`, `flow-02-code.json`, `flow-03-if.json`, `flow-04-set.json`, `flow-05-http.json`, `flow-06-schedule.json`, `flow-09-redis.json`, `flow-10-redis.json`.»

   Результат: экспорт из n8n через `n8n export:workflow` и сверка структуры файлов.

## Освоенные ноды

| Нода | Что делает в работе |
|---|---|
| Manual Trigger | ручной запуск workflow |
| Set | создание и изменение полей (`payload`, `topic`, `timestamp`) |
| Code | JavaScript: `let`/`const`, массив, объект, `for`, `if/else`, `return` |
| IF | ветвление по строковому условию, две ветки true/false |
| NoOp | «пустая» нода для завершения ветки |
| HTTP Request | GET-запрос к публичному API, разбор JSON |
| Schedule Trigger | запуск по расписанию каждые 5 минут |
| Redis | операции `set`, `get`, `delete` |

## Трудности и решения

- **Docker не стартовал после установки.** Docker Desktop требовал WSL2; компоненты Windows были включены, но сам пакет WSL отсутствовал. Установил WSL 3.0.5 через `winget`, после чего движок поднялся без перезагрузки.
- **Первый запуск `docker run`.** Забыл про второй volume `/data` — без него неудобно копировать JSON в контейнер и обратно; добавил папку `lab4/data` и перезапустил контейнер.
- **Redis и `localhost`.** Внутри контейнера n8n `localhost` указывает на сам n8n, а не на хост. Заменил Host на `host.docker.internal`.
- **Операция Exists.** В текущей версии Redis-ноды n8n (nodeVersion 1.0) нет отдельной операции `Exists`, поэтому отсутствие ключа проверяю через `Get`: после удаления он возвращает `null`. Это описано в `redis.md` вместе с альтернативой через `Keys`.
- **Интерфейс n8n 3.x.** Часть элементов переехала (например, вкладка Executions и боковая панель ассистента), поэтому скриншоты снимал уже после того, как разобрался с расположением панелей.

## Выводы

1. n8n в Docker — это обычный контейнер с веб-интерфейсом; всё состояние живёт в volume `/home/node/.n8n`. Если volume не подключить, после пересоздания контейнера потеряются пользователь, credentials и все workflow, поэтому volume — обязательная часть запуска, а не «дополнительная настройка».
2. Ноды n8n обмениваются одним и тем же объектом `{ json: ... }`. Set дополняет его полями, Code читает через `$input`/`items`, IF смотрит на поле и разводит поток по веткам. Поняв этот формат, легко собирать цепочки любой длины.
3. HTTP Request и Schedule Trigger превращают n8n из «ручного конструктора» в автоматизацию: первый забирает данные из внешнего API, второй запускает workflow без человека. Для демонстрации расписания удобно временно запускать вручную, но проверять нужно именно активированный workflow.
4. Redis удобно использовать как быстрое внешнее хранилище: `Set`/`Get`/`Delete` — это три ноды, а проверка отсутствия ключа после удаления надёжно видна по `null` в Get. Главная ловушка — сетевые адреса между контейнерами: `host.docker.internal` вместо `localhost`.
5. Экспорт workflow в JSON — это не «сохранение на память», а полноценный артефакт: по нему видно ноды, их параметры, связи и credential. Импорт такого файла в чистый n8n позволяет воспроизвести работу, поэтому экспорты лежат в репозитории вместе с отчётом.

## Состав работы

```text
lab4/
├── docs/
│   ├── report.md     # этот отчёт
│   └── redis.md      # Redis: запуск, credential, workflow, скриншоты
├── flows/            # экспорт n8n: flow-NN-<имя>.json
└── screenshots/      # скриншоты выполнения (01-version ... 18-redis-absent)
```
