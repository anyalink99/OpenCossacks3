# Обновление меток SynEdit и списки сокетов Indy

Пакет восстанавливает прокрутку к курсору, коррекцию меток при удалении строк и два виртуальных метода списка сокетов. Владение SynEdit подтверждают прямые вызовы из уже установленных Pascal-тел. Методы Indy закреплены за слотами VMT, а граница исключения использует однотипный объект `EIdStackSetSizeExceeded` и ранее доказанный ABI загрузчика строковых ресурсов.

`python decomp/experiments/delphi-editor-marks-and-socket-lists-20261121/verify.py` компилирует стенды из [SynEdit](../../recovered/pascal-synedit79/upstream/SynEdit.pas) и [Indy](../../recovered/pascal-network-indy-20261115/IdStackWindows.pas), сверяет полные CFG и воспроизводит 790 байт. Проверка изменений этих процедур через полный EXE и проверка работы в игре остаются открытыми стадиями.
