library StockProbe;
uses
  Windows,
  dialogs in '..\pascal-vcl-142\Dialogs.pas',
  forms in '..\pascal-vcl-142\Forms.pas',
  graphics in '..\pascal-vcl-142\Graphics.pas';

var
  Arg0: string;
  Arg1: TMsgDlgType;
  Arg2: TMsgDlgButtons;
  Arg3: HWnd;
  Arg4: Pointer;
  Arg5: HDC;
  Arg6: Integer;

procedure Keep;
begin
  dialogs.CreateMessageDialog(Arg0, Arg1, Arg2);
  dialogs.InputQuery(Arg0, Arg0, Arg0);
  forms.SaveFocusState;
  forms.DisableTaskWindows(Arg3);
  forms.EnableTaskWindows(Arg4);
  graphics.TransparentStretchBlt(Arg5, Arg6, Arg6, Arg6, Arg6, Arg5, Arg6, Arg6, Arg6, Arg6, Arg5, Arg6, Arg6);
end;
exports Keep;
begin
end.
