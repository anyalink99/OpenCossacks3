unit GB00573E0C;
//sym TX.Create
//keep ["TC00573488"]
//binds {"GB00573E0C.TP.Create": 4348884}
interface
type
TC00573488 = class(TObject) end;
TL = class(TObject)
  Pad0: array[0..$1D-5] of Byte;
  F1D: Boolean;
  procedure dep_00427C4C(B: Boolean);
  procedure dep_00427B9C(B: Boolean);
end;
TD00404544 = class(TL) constructor dep_00404544; end;
TD00404544C = class of TD00404544;
TP = class(TObject)
  constructor Create(C: TClass);
end;
TX = class(TP)
  Pad0: array[0..$1C-5] of Byte;
  F1C: TObject;
  F20: Integer;
  F24: TL;
  F28: Boolean;
  constructor Create(A: TObject);
end;
var dep_004229D8: TD00404544C;
implementation
procedure TL.dep_00427C4C(B: Boolean); begin end;
procedure TL.dep_00427B9C(B: Boolean); begin end;
constructor TD00404544.dep_00404544; begin end;
constructor TP.Create(C: TClass); begin end;
constructor TX.Create(A: TObject);
begin
  inherited Create(TC00573488);
  F1C := A;
  F24 := dep_004229D8.dep_00404544;
  F24.dep_00427C4C(False);
  F24.dep_00427B9C(True);
  F24.F1D := True;
  F28 := True;
end;
end.
