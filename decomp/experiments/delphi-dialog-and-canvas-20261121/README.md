# Диалоги Delphi, кисть и курсоры

Партия подключает семь тел на 3 166 байтов из Delphi 7. Стенд
VCLWindowGraphicsProbe использует исходники прежнего VCLProbe142 и добавляет
явные ссылки, чтобы линкер сохранил методы и диалоговые функции в DLL и MAP.

- Dialogs. CreateMessageDialog, InputQuery, TMessageForm.CustomKeyDown и
  TMessageForm.HelpButtonClick. Исходники сохраняют типы TMsgDlgType и
  TMsgDlgBtn, границы очистки управляемых строк и существующее владение
  дочерними компонентами формы.
- Graphics. TCanvas.BrushCopy и TCanvas.FloodFill. Исходники сохраняют
  время жизни маски, выбор GDI-объектов и порядок блокировок TCanvas.
- Forms. TScreen.SetCursors. Исходник устанавливает курсор через имеющееся
  хранилище TScreen и сохраняет существующий порядок удаления записи.

Проверка восстанавливает привязки к ячейкам Application и Screen через
Controls.InitControls. Таблицы диалога, строки, VMT, ресурсы и ABI RTL
проверяются отдельно. Инициализация и хранилище этих данных остаются в
native-образе. Их байты не входят в прирост партии.

Локальный точный прогон из корня репозитория

```powershell
python decomp/experiments/delphi-dialog-and-canvas-20261121/verify.py
```

Для редактирования используйте Dialogs.pas, Graphics.pas и Forms.pas в
decomp/recovered/pascal-vcl-142. После обновления доказательств сборка и
оконная проверка выполняются по [руководству VCL](../../recovered/pascal-vcl-142/README.md)
и [CONTRIBUTING](../../../CONTRIBUTING.md). Правка и выполнение в игре
для этих семи тел пока не проверялись.
