unit GB00866D04a;
interface
type
TI = class(TObject)
  Pad: array[0..7] of Byte;
  FC: Boolean;
end;
PIArr = ^TIArr;
TIArr = array[0..$FFFFF] of TI;
TL = class(TObject)
  F4: Integer;
  F8: PIArr;
  FC: Integer;
end;
TP = class(TObject)
  F4: Integer;
  F8: TL;
end;
TX = class(TObject)
  function dep_00866C64: TP;
  function sub_00866D04: Integer;
end;
implementation
function TX.dep_00866C64: TP; begin Result := nil; end;
function TX.sub_00866D04: Integer;
var I: Integer; P: TP;
begin
  Result := 0; P := dep_00866C64; if P.F8 <> nil then for I := 0 to P.F8.FC - 1 do if P.F8.F8^[I].FC then Inc(Result);
end;
end.
