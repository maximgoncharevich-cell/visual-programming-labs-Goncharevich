# Redis в n8n: создание, чтение и удаление ключа

**Студент:** Гончаревич Максим, группа ПИ-24

## 1. Запуск Redis

Redis 7 запущен отдельным контейнером рядом с n8n:

```powershell
docker run -d --name redis -p 6379:6379 redis:7
```

Проверка:

```text
docker ps
redis   Up ...   0.0.0.0:6379->6379/tcp, [::]:6379->6379/tcp

docker exec redis redis-server --version
Redis server v=7.4.12
```

Порт `6379` опубликован на хост, поэтому к Redis можно обращаться и с хоста, и из контейнера n8n.

## 2. Credential в n8n

В n8n создан credential типа **Redis**:

| Поле | Значение |
|---|---|
| Name | `Redis local (Гончаревич ПИ-24)` |
| Host | `host.docker.internal` |
| Port | `6379` |
| Database Number | `0` |
| User / Password | пусто (Redis без пароля) |
| SSL | выключен |

**Почему не `localhost`.** n8n работает в контейнере, для него `localhost` — это сам контейнер, а не Windows-хост. `host.docker.internal` — специальное имя, которое Docker Desktop резолвит в хост-машину. Если указать `localhost:6379`, нода падает с `ECONNREFUSED`, потому что внутри контейнера n8n Redis не запущен.

Оба workflow используют один и тот же credential, поэтому ключ и параметры подключения совпадают.

## 3. Workflow 09 — создание и чтение ключа

Файл: [`flow-09-redis.json`](../flows/flow-09-redis.json)

Схема:

```text
Manual Trigger → Redis Set → Redis Get
```

Параметры **Redis Set**:

| Параметр | Значение |
|---|---|
| Operation | Set |
| Key | `goncharevich` |
| Key Type | String |
| Value | `Гончаревич Максим, группа ПИ-24, lab4: значение записано в Redis` |
| Expire | выключено |

Параметры **Redis Get**:

| Параметр | Значение |
|---|---|
| Operation | Get |
| Key | `goncharevich` |
| Property Name | `value` |
| Key Type | Automatic |

После ручного запуска обе ноды отработали успешно. `Redis Get` вернул объект `{ "value": "Гончаревич Максим, группа ПИ-24, lab4: значение записано в Redis" }` — это и есть чтение только что созданного ключа.

![Workflow 09 после выполнения](../screenshots/13-flow-09-redis.png)

![Redis Set: ключ и значение](../screenshots/14-flow-09-redis-set.png)

![Redis Get: прочитанное значение](../screenshots/15-flow-09-redis-get.png)

## 4. Workflow 10 — удаление и проверка отсутствия

Файл: [`flow-10-redis.json`](../flows/flow-10-redis.json)

Схема:

```text
Manual Trigger → Redis Delete → Redis Exists (Get)
```

**Redis Delete**: операция Delete, ключ `goncharevich`.

**Redis Exists (Get)**: операция Get, ключ `goncharevich`, Property Name `value`, Key Type Automatic. После удаления ключа нода возвращает `null` — это и есть подтверждение, что ключа больше нет.

![Workflow 10 после выполнения](../screenshots/16-flow-10-redis.png)

![Redis Delete: ключ удалён](../screenshots/17-flow-10-redis-delete.png)

![Redis Exists (Get): значение null, ключ отсутствует](../screenshots/18-flow-10-redis-absent.png)

### Про операцию Exists

В версии Redis-ноды, которая идёт с n8n 3.4.1 (`n8n-nodes-base.redis`, nodeVersion 1.0), доступны операции Delete, Get, Increment, Info, Keys, List Length, Pop, Publish, Push и Set — отдельной операции `Exists` нет. Поэтому проверку absence я сделал через `Get`:

- ключ есть → `Get` возвращает строку;
- ключа нет → `Get` возвращает `null`.

Альтернативный вариант — операция `Keys` с шаблоном `goncharevich`: после удаления она вернёт пустой список. Я оставил `Get`, потому что `null` в OUTPUT нагляднее и не требует разбирать пустой массив.

Это не меняет смысл проверки: `GET` в Redis для несуществующего ключа возвращает `nil`, а n8n показывает его как `null`.

## 5. Проверка из консоли

После выполнения `flow-10` я дополнительно проверил состояние Redis через `redis-cli` в контейнере:

```text
docker exec redis redis-cli GET goncharevich
(nil)

docker exec redis redis-cli EXISTS goncharevich
0
```

То есть к моменту проверки ключ действительно удалён, а не просто «не виден» n8n.

## 6. Итог

- Redis 7 запущен в Docker и доступен по `localhost:6379` с хоста и по `host.docker.internal:6379` из n8n.
- Credential создан один раз и переиспользуется в двух workflow.
- `flow-09` создаёт ключ `goncharevich` и сразу читает его.
- `flow-10` удаляет ключ и подтверждает отсутствие через `Get → null`.
- Скриншоты показывают все четыре состояния: создание, чтение, удаление, отсутствие.
