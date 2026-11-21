# Глифы кнопок и прозрачное копирование VCL

Восстановлены `TButtonGlyph.CreateButtonGlyph` из [Buttons.pas](../../recovered/pascal-vcl-142/Buttons.pas) и `TransparentStretchBlt` из [Graphics.pas](../../recovered/pascal-vcl-142/Graphics.pas). Проверены оба пути Delphi finally, две привязки к перегрузке `Classes.Rect`, типы VMT, назначение и освобождение кэша глифов, инициализация платформы Windows и принадлежность системной 16-цветной палитры.

`python decomp/experiments/delphi-glyph-cache-and-mask-blit-20261121/verify.py` заново компилирует стенд и проверяет 2 153 байта. Проверка изменения исходников через полный EXE и работа в игре остаются открытыми стадиями.
