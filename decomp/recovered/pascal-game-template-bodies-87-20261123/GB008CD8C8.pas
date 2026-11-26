unit GB008CD8C8;
interface
type
TFormDbgCtrl = class(TObject)
  procedure EditFloatKeyPress(Sender: TObject; var Key: Char);
end;
var dep_008FCCD4: ^Char;
implementation
procedure TFormDbgCtrl.EditFloatKeyPress(Sender: TObject; var Key: Char);
begin
  case Key of
    ',', '.': Key := dep_008FCCD4^;
  else
    if (Key <> #8) and ((Key in ['-', '0'..'9']) = False) then Key := #0;
  end;
end;
end.