library VCLDialogProbe;

uses
  Graphics in '..\pascal-vcl-142\Graphics.pas',
  Controls in '..\pascal-vcl-142\Controls.pas',
  Forms in '..\pascal-vcl-142\Forms.pas',
  Dialogs in '..\pascal-vcl-142\Dialogs.pas';

procedure KeepDialogMethods(const Prompt: string);
begin
  Dialogs.MessageDlg(Prompt, mtInformation, [mbOK], 0);
  Dialogs.MessageDlgPos(Prompt, mtInformation, [mbOK], 0, -1, -1);
  Dialogs.ShowMessage(Prompt);
  Dialogs.ShowMessagePos(Prompt, -1, -1);
  Dialogs.InputBox(Prompt, Prompt, '');
end;

exports KeepDialogMethods;

begin
end.
