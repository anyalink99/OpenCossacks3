# Конструктор TGLFlareGradient

В основной проект подключено 87 байт за пределами замороженного индекса
`GLLensFlare.TGLFlareGradient.Create(AOwner: TPersistent)`. Конструктор передаёт
базовому объекту ссылку на `AOwner` и создаёт два принадлежащих градиенту
экземпляра `TGLColor`. Освобождение цветов остаётся в существующем деструкторе.

Свежий DLL-носитель подтвердил оба вызова `TGLColor.Create` и вызов
`TGLUpdateAbleObject.Create` по уже принятым телам. Для `TGLColor.Create`
проверка использует объявленный 16-байтный `GLTexture.clrBlack` и принятое
соответствие `TGLColor.Initialize` из того же профиля компиляции. Привязки
используют существующие адреса GLScene. Доказательство фиксирует привязку
к исходным строкам в MAP, слот VMT, полный CFG, ABI и точный replay конструктора.

`python decomp/experiments/glscene-flaregradient-constructor-20261122/verify.py`
воспроизводит проверку. Правка начинается в
[GLLensFlare.pas](../../recovered/pascal-fast-lens-137/GLLensFlare.pas).
После обновления доказательства используйте `python decomp/decomp.py mixed build`.
Затем проверьте создание, начальные цвета и освобождение градиента.
Пробная правка через полный EXE и проверка поведения ожидаются.
