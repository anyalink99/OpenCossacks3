# Конструктор TGLParticleList

Подключено 84 индексированных байта
`GLParticleFX.TGLParticleList.Create` из исходника Delphi. Конструктор вызывает
уже установленный `TPersistentObject.Create`, создаёт принадлежащий ему
список `FItemList`, задаёт шаг роста 64 и обнуляет `FDirectList`.
Освобождение списка выполняет существующий деструктор.

Нативный `TPersistentObjectList.Create` выделяет объект по нативной VMT.
Размер нативного объекта составляет 28 байт. Его конструктор инициализирует
дополнительный Boolean по смещению 24. Новый вызывающий код использует
32-битное поле `GrowthDelta` по смещению 20. Доказательство сверяет исходные
строки MAP, VMT, ABI конструкторов, полный CFG, релокации и побайтовый replay.

Команда `python decomp/experiments/glscene-persistent-constructor-20261122/verify.py`
заново компилирует носитель и воспроизводит проверку. Для правки см.
[GLParticleFX.pas](../../recovered/pascal-glscene-effects-153/GLParticleFX.pas).
После обновления доказательства соберите EXE через
`python decomp/decomp.py mixed build` и проверьте создание списка и добавление
первых частиц. Пробная правка и выполнение в игре ожидаются.
