unit GB00716E2C_P6;
//VA 00716E2C SIZE 280
//SYM TXProject.sub_00716E2C
//NOTE hand-written: OnMouseWheelUp handler (TMouseWheelUpDownEvent) forwarding to the edit/game manager by Mode, exceptions logged (sibling MouseWheel 007170A4 accepted); entry extended over its finally handler tail
interface
uses Classes, Types;
type
TXProjectMode = (pmNone, pmEdit, pmRun);
TVector4f = record X, Y, Z, W: Single; end;
TXEditManager = class(TObject)
public
  procedure dep_0073E7EC(Sender: TObject; Shift: TShiftState; MousePos: TPoint; var Handled: Boolean);
end;
TXGameManager = class(TObject)
public
  procedure dep_00741BE8(Sender: TObject; Shift: TShiftState; MousePos: TPoint; var Handled: Boolean);
end;
TXCursorLayer = class(TObject)
public
  procedure dep_005A6B44(X, Y: Integer);
end;
TXProject = class(TComponent)
private
  FInheritedFields: array[$30..$63] of Byte;
  FEditManager: TXEditManager;
  FGameManager: TXGameManager;
  FFields6C: array[$6C..$73] of Byte;
  FMode: TXProjectMode;
  FFields75: array[$75..$93] of Byte;
  FMouseX: Integer;
  FMouseY: Integer;
  FFields9C: array[$9C..$A3] of Byte;
  FCursorPos: TVector4f;
  FCursorTarget: TVector4f;
public
  procedure dep_00716858(X, Y: Integer);
  procedure dep_0071749C;
  function dep_007174B4: TXCursorLayer;
  procedure sub_00716E2C(Sender: TObject; Shift: TShiftState; MousePos: TPoint; var Handled: Boolean);
end;
procedure dep_004A229C(var A: TVector4f; const B: TVector4f);
function dep_008CECB0(const Msg: AnsiString): AnsiString;
implementation
procedure TXEditManager.dep_0073E7EC(Sender: TObject; Shift: TShiftState; MousePos: TPoint; var Handled: Boolean); begin end;
procedure TXGameManager.dep_00741BE8(Sender: TObject; Shift: TShiftState; MousePos: TPoint; var Handled: Boolean); begin end;
procedure TXCursorLayer.dep_005A6B44(X, Y: Integer); begin end;
procedure TXProject.dep_00716858(X, Y: Integer); begin end;
procedure TXProject.dep_0071749C; begin end;
function TXProject.dep_007174B4: TXCursorLayer; begin Result := nil; end;
procedure dep_004A229C(var A: TVector4f; const B: TVector4f); begin end;
function dep_008CECB0(const Msg: AnsiString): AnsiString; begin Result := Msg; end;
procedure TXProject.sub_00716E2C(Sender: TObject; Shift: TShiftState; MousePos: TPoint; var Handled: Boolean);
begin
  try
    dep_00716858(FMouseX, FMouseY);
    if FMode = pmEdit then
      FEditManager.dep_0073E7EC(Sender, Shift, MousePos, Handled)
    else if FMode = pmRun then
      FGameManager.dep_00741BE8(Sender, Shift, MousePos, Handled);
    dep_004A229C(FCursorPos, FCursorTarget);
    dep_007174B4.dep_005A6B44(FMouseX, FMouseY);
  except
    dep_008CECB0('OnException: MouseWheelUp');
    dep_0071749C;
  end;
end;
end.
