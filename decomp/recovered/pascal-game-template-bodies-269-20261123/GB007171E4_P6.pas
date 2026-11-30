unit GB007171E4_P6;
//VA 007171E4 SIZE 170
//SYM TXProject.sub_007171E4
//NOTE hand-written: TKeyEvent handler forwarding to the edit/game manager by Mode, exceptions logged (sibling 007170A4 accepted); entry extended over its finally handler tail (jmp @HandleFinally; jmp; pops; ret 4)
interface
uses Classes;
type
TXProjectMode = (pmNone, pmEdit, pmRun);
TXEditManager = class(TObject)
public
  procedure dep_0073E804(Sender: TObject; var Key: Word; Shift: TShiftState);
end;
TXGameManager = class(TObject)
public
  procedure dep_00741C18(Sender: TObject; var Key: Word; Shift: TShiftState);
end;
TXProject = class(TComponent)
private
  FInheritedFields: array[$30..$63] of Byte;
  FEditManager: TXEditManager;
  FGameManager: TXGameManager;
  FFields6C: array[$6C..$73] of Byte;
  FMode: TXProjectMode;
public
  procedure dep_0071749C;
  procedure sub_007171E4(Sender: TObject; var Key: Word; Shift: TShiftState);
end;
function dep_008CECB0(const Msg: AnsiString): AnsiString;
implementation
procedure TXEditManager.dep_0073E804(Sender: TObject; var Key: Word; Shift: TShiftState); begin end;
procedure TXGameManager.dep_00741C18(Sender: TObject; var Key: Word; Shift: TShiftState); begin end;
procedure TXProject.dep_0071749C; begin end;
function dep_008CECB0(const Msg: AnsiString): AnsiString; begin Result := Msg; end;
procedure TXProject.sub_007171E4(Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  try
    if FMode = pmEdit then
      FEditManager.dep_0073E804(Sender, Key, Shift)
    else if FMode = pmRun then
      FGameManager.dep_00741C18(Sender, Key, Shift);
  except
    dep_008CECB0('OnException: KeyDown');
    dep_0071749C;
  end;
end;
end.
