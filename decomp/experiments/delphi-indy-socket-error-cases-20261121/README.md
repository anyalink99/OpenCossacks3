# Перевод кодов ошибок сокетов Indy

Восстановлен `TIdStack.WSTranslateSocketErrorMsg(const AErr: Integer): string` из [IdStack.pas](../../recovered/pascal-network-indy-20261115/IdStack.pas). Слот VMT 104 подтверждает назначение тела. Доказательство охватывает защищённую таблицу переходов, ветку по умолчанию, полный CFG, восстановление finally и все 39 ячеек строковых ресурсов. Сохранены исходные имена, тип и точное соответствие строк ресурсам EXE.

`python decomp/experiments/delphi-indy-socket-error-cases-20261121/verify.py` заново компилирует DLL и воспроизводит 1 031 байт исходного образа. Проверка изменений через полный EXE и выполнение в игре остаются открытыми стадиями.
