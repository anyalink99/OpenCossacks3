# ComboBoxEx, WinHelp и события приложения

Восстановлены ComCtrls.TCustomComboBoxEx.CreateWnd,
WinHelpViewer.TWinHelpViewer.Create и AppEvnts.TCustomApplicationEvents.Create.
Стенд VCLProbe142 пересобирается из тех же редактируемых Delphi units.

CreateWnd сохраняет установку оконных процедур, обработку потока элементов и
инициализацию IAutoComplete. Доказательство сверяет IID и CLSID целиком и
подтверждает порядок аргументов CoCreateInstance и привязку VMT перечислителя.

Конструкторы сохраняют типы и передачу ссылки на интерфейс HelpViewer и
существующее владение MultiCaster. Адреса хранилищ подтверждены через
регистрацию HelpViewer и инициализацию AppEvnts. Данные и инициализация
остаются в native-образе.

```powershell
python decomp/experiments/delphi-combo-and-event-lifetimes-20261121/verify.py
```

Редактируемые файлы лежат в decomp/recovered/pascal-vcl-142. Порядок
сборки после правки и оконной проверки описан в [руководстве VCL](../../recovered/pascal-vcl-142/README.md)
и [CONTRIBUTING](../../../CONTRIBUTING.md). Правка с полной сборкой и
выполнение в игре пока не проверялись.
