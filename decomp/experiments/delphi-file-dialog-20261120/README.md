# Файловые потоки RTL и стандартные диалоги VCL

Два небольших носителя сохраняют достижимость методов исходных Delphi 7
`Classes` и `Dialogs` в отдельной DLL. Они участвуют в штатной смешанной
сборке через два слоя манифеста. Экспортированные точки входа нужны компилятору
носителя. Код этих точек и его запуск не устанавливаются в игровой EXE.

| Слой | Тел | Байтов | Вне фиксированного индекса |
| --- | ---: | ---: | ---: |
| [RTL, файловые методы потоков](rtl-file-proof.json) | 2 | 169 | 0 |
| [VCL, стандартные диалоги](vcl-dialog-proof.json) | 8 | 851 | 32 |

## Classes

Исходник [Classes.pas](../../recovered/pascal-fast-rtl-123/Classes.pas)
устанавливает `TCustomMemoryStream.SaveToFile` и `TMemoryStream.LoadFromFile`.
Оба метода держат временный `TFileStream` до выхода из `finally`. Ссылка на
класс подтверждена через VMT и релокированный `vmtSelfPtr`, двухаргументный
конструктор подтверждён полным сравнением тела и строками MAP. Перегрузка с
`Rights: Cardinal`, конструктор файла, файловые API и виртуальные методы
потока используются по прежним адресам.

## Dialogs

Из [Dialogs.pas](../../recovered/pascal-vcl-142/Dialogs.pas) установлены
`GetAveCharSize`, `TMessageForm.GetFormText`, `MessageDlg`,
`MessageDlgPos`, `MessageDlgPosHelp`, `ShowMessage`, `ShowMessagePos`
и `InputBox`. Тела `GetFormText` и `MessageDlgPosHelp` включают 14 и 18
байтов продолжений `finally`, которых нет в фиксированном индексе. Владение
хвостами подтверждено полным CFG, ссылками на обработчик и отсутствием
конфликта со следующим именованным входом. Проверены тип `TButton` и его
релокированный VMT-указатель. `CreateMessageDialog`, `InputQuery`, ресурсы,
RTTI и виртуальные методы формы сохраняют существующие границы.

## Сборка и проверка

В настроенном checkout запустите каждый verifier под его claim:

```powershell
$exp = 'decomp/experiments/delphi-file-dialog-20261120'
python tools/recovery.py run --claim RTL_CLAIM -- PATH_TO_CORE_PYTHON "$exp/verify_rtl.py"
python tools/recovery.py run --claim VCL_CLAIM -- PATH_TO_CORE_PYTHON "$exp/verify_vcl.py"
```

`--work NEW_DIRECTORY` сохраняет свежие DLL, MAP и лог компилятора. После
правки Pascal используйте [штатный путь полного EXE](../../recovered/README.md).
Для потоков проверяйте сохранение и загрузку одинаковых данных и освобождение
файла после ошибки. Для диалогов проверяйте выбор кнопки, координаты,
сбор текста и отмену ввода. Пробные правки, общий checkpoint и выполнение
в игре ещё не проверены.
