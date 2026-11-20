# Методы TThread из Delphi 7

Подключены `TThread.GetPriority` и экземплярная перегрузка
`TThread.Synchronize(Method: TThreadMethod)`, в сумме 95 уникальных байт.
Исходник — [Classes.pas](../../recovered/pascal-fast-rtl-123/Classes.pas).
Носитель содержит две экспортируемые ссылки для компилятора. Тела этих
точек входа в основной EXE не устанавливаются.

`GetPriority` читает приоритет Win32, вызывает булеву перегрузку проверки
ошибок и сопоставляет полученное значение с семью элементами `Priorities`.
Связь таблицы подтверждает уже принятый `SetPriority`. `Synchronize` заполняет
запись потока и передаёт её классовой перегрузке. Различие перегрузок
подтверждают строки MAP и вызов из принятого `DoTerminate`. Классовая
перегрузка, таблица, Win32 и обработка ошибок остаются у прежних владельцев.

```powershell
python tools/recovery.py run --claim CLAIM -- PATH_TO_CORE_PYTHON decomp/experiments/rtl-thread-methods-20261120/verify.py
```

`--work NEW_DIRECTORY` сохраняет DLL, MAP и лог. После правки исходника
соберите [полный EXE](../../recovered/README.md) и отдельно проверьте
нормальный и ошибочный ответ Win32, передачу записи синхронизации и вызов
в оконном потоке. Правки, общий checkpoint и выполнение в игре ожидаются.
