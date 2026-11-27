unit GB007D08E0a;
interface
type
TC007D078C = class(TObject)
  Pad: array[4..$F] of Byte;
  F10: Integer;
  F14: Boolean;
end;
TL = class(TObject)
  Pad: array[4..$B] of Byte;
  FC: Integer;
  function dep_0089E560: TC007D078C;
end;
var dep_009051F4: TL;
function sub_007D08E0: TC007D078C;
implementation
function TL.dep_0089E560: TC007D078C; begin Result := nil; end;
function sub_007D08E0: TC007D078C;
begin
  if dep_009051F4.FC > 0 then Result := dep_009051F4.dep_0089E560
  else Result := TC007D078C.Create;
  Result.F10 := 0;
  Result.F14 := False;
end;
end.
