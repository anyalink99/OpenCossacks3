# Конструкторы коллекций и событий Delphi 7

Пять конструкторов из [Contnrs.pas](../../recovered/pascal-stock-support-20261120/Contnrs.pas)
и [SyncObjs.pas](../../recovered/pascal-stock-support-20261120/SyncObjs.pas)
дают 341 байт исходников в основной сборке. [Доказательство](proof.json)
содержит свежие тела Delphi, строки MAP, CFG и точный replay.

- Две перегрузки `TObjectList.Create` задают владение элементами. По умолчанию
  список владеет объектами. Перегрузка с `AOwnsObjects` хранит переданное значение.
- `TOrderedList.Create` создаёт принадлежащий коллекции `TList`. При проверке
  подтверждены имя, VMT и релокация указателя на класс. Деструктор списка
  использует по-прежнему установленную привязку.
- `TEvent.Create` создаёт дескриптор Win32 с переданными атрибутами, режимом
  сброса, начальным состоянием и именем. `TSimpleEvent.Create` создаёт
  безымянное событие ручного сброса без начального сигнала.
  Владелец дескриптора закрывает его по существующему пути `THandleObject.Destroy`.

Носитель [RTLConstructors.dpr](../../recovered/pascal-rtl-constructors-20261120/RTLConstructors.dpr)
делает достижимыми все пять тел при сборке DLL. Точки входа носителя
остаются за пределами игрового образа.

```powershell
python tools/recovery.py run --claim CLAIM -- PATH_TO_CORE_PYTHON decomp/experiments/rtl-container-event-constructors-20261120/verify.py
```

`--work NEW_DIRECTORY` сохраняет DLL и MAP. После правки Pascal соберите
[полный EXE](../../recovered/README.md). Для испытания в изолированной среде
проверьте удаление элементов при обоих значениях `AOwnsObjects`, ручной
и автоматический сброс события, переходы состояния и закрытие дескриптора.
Проверка этих сценариев и общий чекпоинт ожидаются.
