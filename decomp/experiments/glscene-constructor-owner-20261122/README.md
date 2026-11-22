# Конструктор TGLDamping

Восстановлено 53 байта конструктора `TGLDamping.Create(aOwner: TPersistent)`.
Проверка сопоставляет исходный метод и слот нативной VMT. Повторно собранный
конструктор `TGLUpdateAbleObject.Create` подтверждает точную привязку
унаследованного вызова. Выделение экземпляра, нативная VMT и остальные методы
объекта используют существующие правила Delphi и границы GLScene.

`python decomp/experiments/glscene-constructor-owner-20261122/verify.py`
заново компилирует исходник и проверяет MAP, границы, полную достижимость и
адресные операнды. Правки конструктора начинаются в
[GLBehaviours.pas](../../recovered/pascal-glscene-behaviours-156/GLBehaviours.pas).
После обновления доказательства используйте `python decomp/decomp.py mixed build`.
Пробная правка через полный EXE и проверка поведения GLScene ожидаются.

У конструктора `TGLFlareGradient` остаётся неподтверждённая связь с
`004E9988`. `TVertexList.Create` остаётся в очереди.
