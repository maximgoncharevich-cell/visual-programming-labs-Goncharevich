# Отчёт по лабораторной работе №1

**Тема:** моделирование процессов с использованием Git и визуальных нотаций.
**Процесс:** регистрация пациента в клинике.

## 1. Краткое описание процесса

Пациент приходит в регистратуру и сообщает цель визита. Регистратор ищет карту в базе: если пациент новый, карта создаётся заново и запрашиваются паспорт и полис ОМС, если постоянный — карта находится по номеру телефона. Затем пациент заполняет анкету и подписывает согласие на обработку данных. Два действия выполняются параллельно: регистратор проверяет срок действия полиса ОМС, а кассир проверяет задолженность. Если полис недействителен, визит оформляется как самоплатный; если задолженность есть, пациент оплачивает её в кассе. После успешных проверок регистратор назначает время, выдаёт талон и уведомляет врача. Врач принимает пациента и решает, нужны ли дополнительные обследования. В конце регистратор закрывает визит, отправляет SMS и отмечает визит в журнале.

Подробное описание с промптом и ролями: [`docs/process_description.md`](docs/process_description.md).

## 2. Диаграммы

### BPMN (start → tasks → gateways → end)

![BPMN-диаграмма](diagrams/process-bpmn.png)

Исходник: [`diagrams/process.bpmn`](diagrams/process.bpmn). В диаграмме есть стартовое событие, 14 задач, четыре шлюза XOR (`gw1`, `gw2`, `gw3`, `gw4`) и два шлюза AND (`fork`, `join`), а также конечное событие. Параллельная ветка — проверка полиса и проверка задолженности.

### UML Activity Diagram

![UML Activity](diagrams/activity-uml.png)

Исходник: [`diagrams/activity.drawio`](diagrams/activity.drawio). Диаграмма детализирует шаг BPMN «Проверить полис ОМС»: начальный узел, действия, два ромба-решения, цикл повторной проверки и конечные узлы.

### Sequence Diagram (Mermaid)

Код: [`docs/sequence.md`](docs/sequence.md). Участники: пациент, регистратор, кассир, врач. Есть блоки `alt` и `par`, 20 сообщений.

![Sequence-диаграмма](diagrams/sequence.png)

### Flowchart (Mermaid)

Код: [`docs/flowchart.md`](docs/flowchart.md). Блок-схема показывает проверку записи, полиса и задолженности перед выдачей талона.

![Flowchart](diagrams/flowchart.png)

## 3. Демонстрация diff: текст против бинарника

Изменение вносилось после коммита `68c3508`. В `.bpmn` добавили задачу `t14` «Отметить визит в журнале» и перестроили потоки `flow25` / `flow26`.

### Текстовый файл `.bpmn` — видно конкретные строки

```diff
diff --git a/lab1/diagrams/process.bpmn b/lab1/diagrams/process.bpmn
index d774d77..c7a18d6 100644
--- a/lab1/diagrams/process.bpmn
+++ b/lab1/diagrams/process.bpmn
@@ -21,6 +21,7 @@
     <bpmn:exclusiveGateway id="gw4" name="Нужны обследования?" />
     <bpmn:task id="t12" name="Направить на обследования" />
     <bpmn:task id="t13" name="Закрыть визит и отправить SMS" />
+    <bpmn:task id="t14" name="Отметить визит в журнале" />
     <bpmn:endEvent id="end" name="Пациент зарегистрирован" />
 
     <bpmn:sequenceFlow id="flow1" sourceRef="start" targetRef="t1" />
@@ -47,7 +48,8 @@
     <bpmn:sequenceFlow id="flow22" sourceRef="gw4" targetRef="t12" name="Да" />
     <bpmn:sequenceFlow id="flow23" sourceRef="gw4" targetRef="t13" name="Нет" />
     <bpmn:sequenceFlow id="flow24" sourceRef="t12" targetRef="t13" />
-    <bpmn:sequenceFlow id="flow25" sourceRef="t13" targetRef="end" />
+    <bpmn:sequenceFlow id="flow25" sourceRef="t13" targetRef="t14" />
+    <bpmn:sequenceFlow id="flow26" sourceRef="t14" targetRef="end" />
   </bpmn:process>
 
   <bpmndi:BPMNDiagram id="BPMNDiagram_1">
@@ -112,6 +114,9 @@
       <bpmndi:BPMNShape id="Shape_t13" bpmnElement="t13">
         <dc:Bounds x="2010" y="500" width="150" height="72" />
       </bpmndi:BPMNShape>
+      <bpmndi:BPMNShape id="Shape_t14" bpmnElement="t14">
+        <dc:Bounds x="2010" y="620" width="150" height="72" />
+      </bpmndi:BPMNShape>
       <bpmndi:BPMNShape id="Shape_end" bpmnElement="end">
         <dc:Bounds x="2200" y="400" width="36" height="36" />
       </bpmndi:BPMNShape>
@@ -189,7 +194,10 @@
         <di:waypoint x="2085" y="322" /><di:waypoint x="2085" y="500" />
       </bpmndi:BPMNEdge>
       <bpmndi:BPMNEdge id="Edge_flow25" bpmnElement="flow25">
-        <di:waypoint x="2160" y="536" /><di:waypoint x="2190" y="536" /><di:waypoint x="2190" y="418" /><di:waypoint x="2200" y="418" />
+        <di:waypoint x="2085" y="572" /><di:waypoint x="2085" y="620" />
+      </bpmndi:BPMNEdge>
+      <bpmndi:BPMNEdge id="Edge_flow26" bpmnElement="flow26">
+        <di:waypoint x="2160" y="656" /><di:waypoint x="2190" y="656" /><di:waypoint x="2190" y="418" /><di:waypoint x="2200" y="418" />
       </bpmndi:BPMNEdge>
     </bpmndi:BPMNPlane>
   </bpmndi:BPMNDiagram>
```

### Бинарный файл `.png` — деталей нет

```text
 lab1/diagrams/process-bpmn.png | Bin 42502 -> 44510 bytes
 1 file changed, 0 insertions(+), 0 deletions(-)
```

В GitHub вместо строк показывается надпись `Binary files differ`. То есть Git видит, что файл изменился, но не может показать, именно какая часть картинки поменялась.

### Аналогичные изменения в остальных файлах

`activity.drawio`, `sequence.md` и `flowchart.md` — тоже текст, поэтому diff читается так же хорошо, как у `.bpmn`:

```diff
+        <mxCell id="note1" value="Добавлено: фиксация результата проверки" ... />
+    R-->>P: Копия талона в SMS
+    I --> K[Отправить копию талона в SMS]
+    K --> J[Конец: визит зарегистрирован]
```

Команды, которыми можно получить вывод:

```powershell
git diff 68c3508 3d0a036 -- lab1/diagrams/process.bpmn
git diff --stat 68c3508 3d0a036 -- lab1/diagrams/process-bpmn.png
git diff 3d0a036 83555ea -- lab1/diagrams/activity.drawio lab1/docs/sequence.md lab1/docs/flowchart.md
```

## 4. История коммитов

```text
9e5a904 Add lab1 report with diff output
83555ea Update UML Activity and Mermaid diagrams
3d0a036 Update BPMN: add minor element
68c3508 Add all diagrams (BPMN, UML Activity, Sequence, Flowchart)
1197296 Add process description
17a9433 Add .gitignore and lab1 section to README
a0402e4 Лаб 3: каркас репозитория — README и структура lab3
```

Репозиторий был создан раньше для lab3: коммит `a0402e4` добавил README и
структуру, поэтому отдельного коммита «Initial commit: create repo structure»
нет. Коммит `17a9433` добавил `.gitignore` и раздел про lab1 в уже
существующий README.

## 5. Выводы

Работа показала, что текстовые форматы удобно версионировать: в `git diff` сразу видно, какая именно строка изменилась, и это легко проверить перед защитой. У бинарных форматов такого нет — Git сообщает только «файл изменился», поэтому полезно хранить рядом исходник (`.bpmn`, `.drawio`, Mermaid) и экспортированную картинку. Нотации дополняют друг друга: BPMN показывает общий поток ролей и шлюзы, UML Activity — логику одного шага с циклом, Sequence — обмен сообщениями между участниками, а Flowchart — проверку условий перед выдачей талона. Отдельные коммиты на каждом этапе позволяют потом быстро понять, что и когда было добавлено.
