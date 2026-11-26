unit GB00616188;
interface
type
TD00617344 = class(TObject) constructor dep_00617344(A: TObject); end;
TD00617344C = class of TD00617344;
TOw = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: TObject;
end;
TP = class(TObject)
end;
TXCondBehavNode = class(TP)
  F4, F5, F6, F7, F8, F9: Boolean;
  Pad0: array[0..1] of Byte;
  FC: AnsiString;
  F10, F14, F18: Integer;
  F1C: Boolean;
  Pad1: array[0..2] of Byte;
  F20: AnsiString;
  F24: TOw;
  F28: TD00617344;
  constructor Create(AOwner: TOw);
end;
var dep_0061204C: TD00617344C;
implementation
constructor TD00617344.dep_00617344(A: TObject); begin end;
constructor TXCondBehavNode.Create(AOwner: TOw);
begin
  F4 := False;
  F5 := False;
  F6 := False;
  F7 := False;
  F8 := False;
  F9 := False;
  FC := '';
  F10 := -1;
  F14 := 0;
  F18 := 0;
  F1C := True;
  F20 := '';
  F24 := AOwner;
  if F24 <> nil then
    F28 := dep_0061204C.dep_00617344(F24.F8)
  else
    F28 := dep_0061204C.dep_00617344(nil);
end;
end.
