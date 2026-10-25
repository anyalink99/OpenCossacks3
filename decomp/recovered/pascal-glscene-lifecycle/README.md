# GLScene lifecycle и texture boundaries

Новый объём: **22 полных Pascal-тела / 2 126 байт**, из них **2 083 внутри
закреплённого индекса и 43 вне индекса**. Все 22 кандидата этого этапа приняты;
предыдущие 93 тела остаются в отдельных прежних carriers без изменений.
Полный список перегрузок, адресов, source lines: [API.md](API.md).

## Поддерживаемый объём

13 конструкторов: affine/texpoint/byte lists, silhouette/base connectivity/
connectivity, direct scene object, fog, color/default-initialized color, texture
image, shader и material library. Ещё девять методов: ReadState сцены, поиск
image-класса, DefineProperties цвета, lazy GetPicture, SetImage/SetImageClassName,
PushModelViewMatrix и Apply/UnApply расширенного texture item.

Это исходные методы и исходный Win32 Delphi register ABI. Скрытый DL конструктора
различает внешний factory вызов и inherited-вызов; @ClassCreate и
@AfterConstruction остаются оригинальными runtime routines. Сам тип carrier
нельзя считать owning-layout всех native классов. Выбранный конструктор безопасен
как замена в его исходном engine call site с исходным native VMT/allocator;
нельзя выделять native объекты по SizeOf/InstanceSize исторических TGL views.

## Типы, владение и границы

TAffineVector — 12 байт, TTexPoint — 8, Byte — 1; growth delta в проверенных
конструкторах равен 16. Конструкторы сохраняют порядок инициализации и inherited
calls, выделения вложенных списков и исходные runtime cleanup branches.
Silhouette/connectivity владеют своими списками в исходном контексте объекта;
не передавайте borrowed lists в owning release и не делайте memcpy native объектов.
Наличие исходника конструктора не означает доказательство полного lifecycle класса.

TGLColor хранит 16-байтный RGBA vector. Native stream callbacks Read/Write имеют
проверенные полные тела, но остаются native identities без source credit. Managed
AnsiString и var-string параметры сохраняют D7 ширины/ссылочный lifetime.
GetPicture возвращает borrowed cached picture, принадлежащую image object.
SetImage и SetImageClassName сохраняют исходное освобождение/замену FImage и установку
Code/Data callback. Не переносите ответственность за освобождение между владельцами.

Method pointer — 8 байт, Code/Data. NativeCallbacks.pas в proof experiment описывает
две частичные borrowed ABI views: native picture Invalidate virtual slot +$34 вместо
исторического dynamic dispatch; texture event Code/Data +$48/4C вместо +$40/44.
Их полные callback тела доказаны отдельно; views/adapter DLL не устанавливаются и
не считаются дополнительными исходниками. Нельзя создавать/копировать/free native
объекты через эти views. Fixture создаёт только свои Pascal instances.

FindGLTextureImageClass читает оригинальный engine-owned TList registry. Его BSS
storage установлен через именованный MAP и независимо найденный native writer:
семь именованных image-классов регистрируются в нём; writer, TObject.Create,
TList.Add и native TList VMT проверены полными строгими identities. Нулевые соседние
BSS slots не принимаются. Регистрация и registry storage остаются native.
Названия TGL в carrier не переименовывают native RTTI TOSW.

PushModelViewMatrix сохраняет native dynamic array ownership. Проверены kind=17,
element size=64, elementType=0, variantType=-1, elementType2=0 и GLScene/OSWScene
unit identities полного RTTI descriptor. Anonymous ordinal — имя, не поведение.
OpenGL procedure slot доказан собственным wglGetProcAddress("glActiveTextureARB")
loader assignment, IAT import identity, Win32 stdcall ABI и промежуточным pointer
cell. DLL loader export служит удержанию доказательства и в игру не попадает.

## Полнота тел и проверка

Три старых индексных интервала обрывались перед finally handler: ReadState,
FindGLTextureImageClass и SetImageClassName. Новые independent frame/relocation/
continuation proofs добавляют их хвосты (12+17+14=43 байта); индекс и знаменатель
2 997 258 не меняются. Новый EDX-zeroed finally и constructor cleanup принимаются
только отдельными узкими proof helpers. Общие graph/address/SEH checkers не изменены.
Передача произвольной FS инструкции в прежний recovery profile по-прежнему запрещена.

6 728 owned CPU checks проверяют размеры/начальные значения контейнеров, хранение,
геометрию треугольника, конструкторы цвета/fog/shader/material/direct object,
image registry/setters/lazy picture, обычный scene streaming ReadState и borrowed
callback ABI views. 64 deliberate failures после inherited affine constructor
подтверждают однократный destructor unwind. Это не mid-constructor OOM test,
не доказательство отсутствия утечек и не проверка native renderer/context loss.
11 test methods с отрицательными мутациями проверяют FS/stack/runtime/relocations,
RTTI fields, procedure name/import и соседний registry slot.
Игра не запускалась; сохранён точный baseline полного EXE.

## Сборка и правки

```powershell
python decomp/decomp.py mixed build --project recovered
python decomp/experiments/glscene-lifecycle-20261025/verify.py
python tools/recovery.py ledger --check
python decomp/decomp.py batch init --source recovered --project .local/my-lifecycle
python decomp/decomp.py mixed build --project .local/my-lifecycle --allow-changes
```

Меняйте установленную перегрузку из API.md. Fixed-slot backend требует сохранения
ABI, адресов compiler roots, размера/границ инструкций и доказанных ссылок.
Изменение default literals возможно только в этих ограничениях с новой проверкой;
рост тел, иной allocation flow, callbacks/layouts требуют отдельного backend/proof.
Правка неустановленного helper или carrier startup игру не меняет. Поведение
произвольных edits в движке здесь не проверялось. Стадия данного объёма:
восстановлен и интегрирован с CPU fixtures; весь GLScene не объявлен завершённым.
