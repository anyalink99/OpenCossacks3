# GLScene: сцена, контейнеры и rendering boundaries

В основную сборку установлены **93 полных Pascal-тела / 3 939 новых indexed bytes**.
Проверены все 127 кандидатов согласованного этапа: 93 приняты, 22 отклонены полным
proof checker, 12 исключены при проверке исходника/принадлежности. Весь исходный
GLScene не восстановлен. Перечень установленных перегрузок: [API.md](API.md).

Установка: GLScene 29, VectorLists 16, GLTexture 35, GLState 7, GLSilhouette 6.
Уже принятые 23 тела scene/coordinates и 43 математических тела остаются в своих
слоях и повторно не засчитываются. Ранее отвергнутый child getter 004C9D70 теперь
доказан полным историческим Pascal-методом с настоящим вызовом списка.

## API и типы

* Сцена: дети/Count/Index/HasParent, абсолютная позиция/direction/up, локальная
  матрица и её borrowed address, roll/turn, notifications, scene association,
  удаление детей, BeginUpdate и callbacks отдельного nonvisual viewer.
* Контейнеры: capacity/flush, адрес элемента, affine get/index/normalize/translate,
  vector Add/AddPoint, integer get/put, byte put, writer wrapper и paired sort.
* Текстуры: color initialization, shader users/destructor, image properties,
  filtering/wrap/mode/enabled, S/T mapping, material/library helpers и texture matrix.
* GLState: polygon mode, material colors/alpha, texture matrix reset и front-face cache.
* Silhouette/connectivity: flush/clear/destructor, vertex reuse, indexed edges/faces.

Это Win32 Delphi register ABI. Affine vector имеет 12 байт, homogeneous vector 16,
матрица 64; матрицы используют homogeneous W и столбцы, как исходная GLScene.
Методы с `Single`, managed strings и method pointers сохраняют исходные прототипы.
Callback — пара Code/Data (8 байт), не одиночный указатель на функцию.
Полные source line/prototype ownership и callee/global bindings сохранены в proofs.

## Владение и native-границы

Исторические `TGL...` классы — compiler views для выбранных тел. Они НЕ являются
универсальными owning-типами native `TOSW...` объектов: полный layout/наследование
может отличаться. Нельзя создавать, memcpy-копировать, уничтожать native объекты
или менять их VMT через исторические классы. Выбранные destructor/DeleteChildren
сохраняют существующие native функции освобождения и допустимы только в исходном
контексте владения; наличие source тела не разрешает освобождать borrowed объект.

Матрицы, coordinate objects, дочерние списки, raw item buffers, materials и shaders
принадлежат engine. Borrowed pointer действителен пока жив владелец и не изменена
capacity/структура. Индексы должны быть допустимыми; пустой allocated list не даёт
права читать элемент 0. Граф должен быть ациклическим, менять его во время обхода
нельзя. Парная сортировка требует одинаковых длин и соответствующих ассоциаций.
Методы списков сохраняют native virtual slots, allocator и caller ownership.

Все native callees, OpenGL entrypoints и globals остаются на исходных адресах.
DLL/carrier startup, большинство constructors, невыбранные helpers и inline ASM
в EXE не устанавливаются и source credit не получают. Изменение этих helpers
в carrier не меняет игру. Глобальные values/pointer cells принадлежат engine.
Class-reference cells проверены self VMT, ClassName, InstanceSize и независимым
native RTTI; alias TGL→TOSW не означает идентичности полного класса.

## Адаптации и доказательства

Исходники: GLScene 0.9.1, SVN snapshots конца 2003 / июня 2004 и 1.0.0.0714.
Оригинальные notices сохранены. Отдельные carriers сохраняют compiler retention
и overload ownership; копии зависимостей не являются дополнительным покрытием.
`{$C-}` на строке unit убирает path-dependent assertions в неустановленных helpers.
В выбранных активных телах Assert нет; IFOPT R+ блоки неактивны при закреплённом R-.
Include ../GLScene.inc адаптирован к flat carrier без изменения source lines.
Единственная алгоритмическая адаптация — GetMappingTCoordinates: XHmgVector→YHmgVector.
Полные 16 байт native Y vector и все байты caller доказаны; исходный X отвергнут.

Каждое тело имеет полный native index interval, независимые MAP/CFG bounds,
source line ownership, строгую проверку каждого неадресного байта и явных ссылок.
Core checker не изменён. Полный EXE должен совпасть с pinned baseline.

## Проверка и правки

```powershell
python decomp/decomp.py mixed build --project recovered
python decomp/experiments/glscene-scene-batch-20261025/verify.py
python tools/recovery.py ledger --check
```

Для правок создайте свою копию:
```powershell
python decomp/decomp.py batch init --source recovered --project .local/my-scene
python decomp/decomp.py mixed build --project .local/my-scene --allow-changes
```

Менять следует установленную перегрузку из API.md. Это fixed-slot путь:
сохраняются ABI, compiler roots, размеры/границы инструкций и проверенные ссылки.
Правки констант/условий возможны только в этих ограничениях; рост/перенос функций,
добавление методов и расширение native layouts требуют отдельного backend/proof.

CPU fixtures выполняют 44 820 проверок: списки/сортировка, иерархия parent/child,
local/world translation, direction/up, borrowed matrix, углы и адаптированные S/T.
Fixtures владеют историческими объектами и используют исторические helpers;
это не native helper proof и не проверка рендера. GLState/OpenGL, lifetime в движке,
shader execution, context loss, script loading и произвольные edits не проверены.
Игра не запускалась. Стадия объёма: восстановлен и интегрирован; вся подсистема
не объявляется готовой или проверенной в движке.

Следующий [lifecycle-этап](../pascal-glscene-lifecycle/README.md) восстановил все
22 прежних full-proof отказа в отдельных carriers. Этот первоначальный whitelist
из 93 тел и его frozen proofs остаются неизменными; 12 selection/identity исключений
не переобъявляются восстановленными.
