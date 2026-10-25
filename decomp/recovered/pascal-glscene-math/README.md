# GLScene math: 40 установленных Pascal-тел

Два source-pinned исторических carrier-модуля служат входом настоящего Delphi 7:
`2003/Geometry.pas` из GLScene 0.9.1 и `2006/VectorGeometry.pas` из 1.0.0.0714.
Исходные notices сохранены в самих файлах. Это частичное сопоставление с игровым
форком: принадлежность всего движка конкретной версии GLScene не установлена.

**Устанавливается только whitelist из `recovered/project.json`: 40 полных
Pascal-тел / 2 923 новых байта.** Другие функции carrier, его inline ASM,
инициализация CPU и созданные DLL не устанавливаются в игру и не засчитываются
как восстановленные исходники. Три тела предыдущего этапа остаются в отдельном
`pascal-math-transform`; повторного зачёта нет.

## Поддерживаемый API

Полный список адресов, перегрузок, прототипов и source lines:
[API.md](API.md). Имена из старых GLScene — смысловые соответствия; детальный
MAP связывает каждое установленное тело с конкретной исходной перегрузкой.

- точки, копирование XYZ/W и прибавление скаляра;
- скалярная/векторная интерполяция, положительные массивы vector3/vector4,
  angular equality path; squared norm и покомпонентный scale/abs;
- scale/translation/комбинированные и осевые rotation matrices;
- перпендикулярная составляющая, нормаль треугольника, plane и площадь;
- quaternion angle-axis, Extended degrees/radians и asin/acos, нормализация углов,
  Single sign, max of three и minimum clamp;
- sphere visible radius, box clipping wrapper, отражение вектора и матрица отражения;
- homogeneous-axis rotation wrapper и приближённый FastArcTan2.

## Типы, единицы и владение

32-битный Delphi ABI. `TAffineVector` — 12 байт, `TVector`/quaternion — 16,
`TMatrix` — 64. Матрицы — четыре столбца; homogeneous W не следует считать XYZ.
`TQuaternion` хранит XYZ в ImagPart и затем scalar RealPart.
`QuaternionFromAngleAxis` принимает **градусы**, rotation matrices — sine/cosine
либо радианы согласно конкретному прототипу. Extended asin/acos/degrees имеют
10-байтное scalar ABI; нельзя заменять их на Single. `VectorNorm(x,y)` возвращает
квадрат длины. `FastArcTan2(y,x)` — приближение, не точный Math.ArcTan2.

Память входов/выходов принадлежит вызывающей стороне; эти routines не выделяют
и не освобождают engine objects или managed strings. Для массивов требуется
положительный n и достаточно непрерывной памяти. Отдельное перекрытие массивов,
нулевые длины, NaN/Inf и вырожденные геометрические случаи не проверены.
Нормали для reflection/perpendicular — единичные, axis quaternion — ненулевой;
SphereVisibleRadius проверен при distance>radius>0.

Native helpers сохраняют исходные адреса. Их именованные ABI bindings, конкретные
перегрузки и typed global spans перечислены в proof reports. Mutable globals
(например vSIMD и angular constants) принадлежат engine; изменение initial values
в compiler carrier не меняет эти native storage slots. Историческая математика
в dependencies используется в CPU-фикстурах, но не доказывается ими как native код.
Legacy SIMD branches намеренно не включались специальными переключениями.

## Воспроизводимость и правки

Одна документированная адаптация carrier — `{$C-}` на строке unit declaration.
Она убирает абсолютные пути из assertion metadata **только неустанавливаемых
helper bodies**. Все выбранные source routines проверены на отсутствие Assert;
строки алгоритмов и line numbers сохранены. Игровые native assertions остаются
исходными. Адресные ссылки и каждый байт установленных тел доказываются полностью.

```powershell
python decomp/decomp.py mixed build --project recovered
python decomp/experiments/glscene-math-batch-20261025/verify.py
```

Для собственных правок: `python decomp/decomp.py batch init --source recovered --project .local/my-glscene`.
Меняйте только реально установленную перегрузку из API.md; затем
`python decomp/decomp.py mixed build --project .local/my-glscene --allow-changes`.
Это fixed-slot путь: публичный ABI, расположение compiler roots, длины и
проверяемые инструкции/ссылки ограничены linker. Добавление неподтверждённого
метода в carrier или правка неустановленного helper не меняет игру. Рост/перенос
тел требует отдельного backend; общая редактируемость всей GLScene не заявляется.
Новые правки поведения в игре в этом шаге не проверялись; baseline определяется
byte matching полной сборки без запуска игры.
