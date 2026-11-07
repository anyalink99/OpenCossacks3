# Script values, строки и borrowed views — этап61

В `project.json` включается связанный прирост: **816 полных Pascal-тел /
50 261 уникальный indexed byte +86 внеиндексных байт =50 347 full bytes**.
Это 755 зарегистрированных script API и 61 реализация связанных native
сервисов. Пачка расширяет редактируемый script ABI; весь движок скриптов,
объектов, GUI или карты завершённым не объявляется.

| Unit | Назначение |
| --- | --- |
| `ScriptEnvironment` | Значения окружения, света, воды и проверки индексов |
| `ScriptObjects` | Объекты, значения движения, имена и состояния |
| `ScriptGroups` | Значения групп, построения и именованные операции |
| `ScriptGUI` | Свойства GUI, строки, выравнивания и аргументы |
| `ScriptMapPlayers` | Значения карты, игроков, армий и ресурсов |
| `ScriptValues` | Parser/behavior/value API остальных групп |
| `NativeValueServices` | 61 scalar/field/name service |
| `ValueViews`, `ValueNative` | Частичные типы и native-границы |

Имена и параметры script-функций соответствуют исходной регистрации.
`stdcall`, скрытый String-result и групповые `var` проверяются независимо
от машинного совпадения. `TGameObjectHandle`, `TGroupHandle`, `TPlayerHandle` —
32-битовые типы для клиентов; исходный script ABI с `Integer` сохранён.
Десять функций именования режимов получили понятные имена, например
`AnimationModeName`, `MovementModeName`, `PlayerControlModeName`.
`Cardinal` ordinal bits используют младший байт и не являются указателем.

## Владение и native-границы

Указатели borrowed. Packed records и классы `TBorrowed_*` описывают только
используемые поля/префиксы, а не размер native allocation. Их нельзя создавать,
освобождать, финализировать или копировать как owning objects. Source-prefix
и исходный VMT slot не устанавливают полный размер/жизненный цикл native класса.
`TVector3`/`TVector4` — локальные значения 12/16 байт; bit views сохраняют
32-битовые представления скалярных копий.

`AnsiString`-результаты и локальные копии имеют обычное Delphi-владение.
Value-параметры, `@LStrAddRef`/`@LStrLAsg`, finally thunk и все продолжения
проверены целиком. Native String-поля принадлежат native владельцам;
partial view не даёт права финализировать объект целиком.

`ValueNative` содержит carrier-декларации вызовов существующих адресов.
Их exception bodies, abstract VMT и marker cells **не устанавливаются и не
дают source credit**. Устанавливаются только тела из `api.json`.
Некоторые `Pointer` в carrier-декларациях обозначают только 32-битовую register
shape. Это не доказательство, что значение является адресом или owning object;
например, смысл ordinal bits задан именованными API, а не видом carrier cast.
Services, conventions, register/stack shapes и installed-target статусы
перечислены в `experiments/script-values-61/proof.json`.
Глобальные slots/tables остаются native; marker initializers нужны только
для строгого связывания адресов.

`PIndex*` описывает stride borrowed таблицы без новых bounds checks.
Native enum-name требует допустимый native ordinal: диапазоны и содержимое
таблиц не восстановлены как owning Pascal arrays. У `GetLightPatternID`
сохранены проверки world, отрицательного индекса и верхней границы.

`Classes.TCollection.GetCount` уже установлен stock RTL/DCU-слоем. Его 7 байт
повторно не устанавливаются и не входят в прирост. Старые frozen proofs,
checkers и знаменатель индекса не менялись.

## Проверки и поддержанная правка

Свежая компиляция **реальных файлов этого каталога**, MAP, полный достижимый
CFG, native index и неизменные strict non-SEH / scalar-SEH1 profiles доказывают
все 816 тел. Повреждённые код, границы, targets, cleanup/SEH и native-tail
отвергаются отрицательными тестами.

Owned Win32 fixture проверяет все field layouts, три script API
(`GetLightPatternID`, `SetLensFlareFileName`, `GameObjectMySwitchToState`) и две
реальные функции enum-name. Проверены обычный выход, missing owner, callback
exception, caller-scope cleanup строк и младшие ordinal bits. Это явные
service-модели, а не запуск VM или естественный кадр игры.

Поддержанная правка: `Input0<0` → `Input0<=0` в `GetLightPatternID`; индекс0
начинает возвращать пустую строку. `edit_demo.py` собирает два полных EXE;
меняется один `JL` на `JLE`. `mapped_edit.py` дополнительно исполняет **байты
этой функции из обоих полных EXE** в двух owned процессах. Строго проверяется
отсутствие абсолютных relocations/операндов выбранного тела; пять относительных
callback-границ заменяются только в owned memory. Остальной образ не объявляется
полностью rebased/executable.
PE entry point игры не вызывается, файлы образов не патчатся.

Другие правки требуют собственных behavior checks. Перемещение/увеличение тел,
реальные native allocation/destruction, natural frames, игровой VM, GUI events,
rendering и installed assets/mods/profile здесь не доказаны.

Из корня checkout, со своим claim и согласованным локальным окружением:

```powershell
python tools/recovery.py run --claim <claim> -- python decomp/experiments/script-values-61/verify.py
python tools/recovery.py run --claim <claim> -- python decomp/experiments/script-values-61/edit_demo.py --cache <local-cache>
python tools/recovery.py run --claim <claim> -- python decomp/experiments/script-values-61/mapped_edit.py --cache <local-cache>
python tools/recovery_fast.py build --cache <local-cache>
```

Для reuse истории используйте свой стабильный локальный launcher/profile.
Environment, locale policy, пути, diagnostic keys, fingerprints и логи должны
оставаться в игнорируемой конфигурации. В Git нет персонального launcher или
снимка окружения.

Следующее продолжение — managed state/collection iteration: цикл жизни строк
и простые ABI выделены, но сложные циклы, multi-phase state logic и native
VM/compiler пока остаются native.
