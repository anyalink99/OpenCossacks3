# Конструкторы изображений GLScene

Пакет включает `TGLBlankImage.Create` и `TGLFloatDataImage.Create`.
Оба передают ссылку `AOwner` уже установленному `TGLTextureImage.Create`
и задают ширину и высоту 256. Порядок выделения и освобождения ресурсов
определяют существующие методы GLScene.

Проверка заново компилирует оба исходных носителя. Для каждого она сверяет
строки MAP, VMT класса, ABI, полный CFG и точный побайтовый replay. Уже
доказанный базовый конструктор повторно проверяется в каждом носителе
как зависимость. Пакет добавляет 134 байта за пределами замороженного индекса.

Команда `python decomp/experiments/glscene-texture-image-subclasses-20261122/verify.py`
воспроизводит проверку. Исходники находятся в
[GLTexture.pas для TGLBlankImage](../../recovered/pascal-glscene-scene/091-GLScene/GLTexture.pas)
и [GLTexture.pas для TGLFloatDataImage](../../recovered/pascal-glscene-scene/1000714-GLScene/GLTexture.pas).
После правки и обновления доказательства соберите EXE через
`python decomp/decomp.py mixed build` и проверьте начальный размер обоих типов.
Пробная правка через полный EXE и выполнение в игре ожидаются.
