//@sub_00866C94
unit GB00866C94;
interface
type
TD0089DD0C = class(TObject)
  Pad: array[0..$18-5] of Byte;
  F18: Boolean;
  constructor dep_0089DD0C;
end;
TD0089DD0CC = class of TD0089DD0C;
TP = class(TObject)
  F4: Integer;
  F8: TD0089DD0C;
end;
var dep_0089D1DC: TD0089DD0CC;
function dep_00866C64: TP;
function sub_00866C94: TD0089DD0C;
implementation
constructor TD0089DD0C.dep_0089DD0C; begin end;
function dep_00866C64: TP; begin Result := nil; end;
function sub_00866C94: TD0089DD0C;
var P: TP;
begin
  P := dep_00866C64;
  if P.F8 = nil then begin
    P.F8 := dep_0089D1DC.dep_0089DD0C;
    P.F8.F18 := False;
  end;
  Result := P.F8;
end;
end.
