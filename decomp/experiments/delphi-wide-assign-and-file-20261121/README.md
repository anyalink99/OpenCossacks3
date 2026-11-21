# Копирование широких строк TNT и файловый помощник Indy

Восстановлены TWideStrings.Assign, TWideStrings.AssignTo и
IdStackWindows.ServeFile. Все три тела собраны из закреплённых
редактируемых Pascal-исходников. В Assign проверены два отдельных
пути выхода через finally. В AssignTo отдельно проверены внутренний и
внешний кадры освобождения ресурсов. Сопоставлены ячейка VMT TStrings,
обработчики, места восстановления стека и полный граф переходов.

Файловый помощник использует прежний 112-элементный Winsock resolver.
Привязка TransmitFile проверяется по имени слота, указателям и таблице
инициализации. Таблица Winsock и нативная инициализация сохраняются
по существующим адресам. При проверке используется компиляция пробной DLL.

```powershell
python decomp/experiments/delphi-wide-assign-and-file-20261121/verify.py
```

Исходники находятся в decomp/recovered/pascal-fast-tnt-112 и
decomp/recovered/pascal-network-indy-20261115. Проверка правки с полной
сборкой и поведение во время выполнения ожидаются. Общие команды
описаны в [CONTRIBUTING](../../../CONTRIBUTING.md).
