unit GB005BB6D4;
interface
type
PSArr = ^TSArr;
TSArr = array[0..0] of Single;
TX = class(TObject)
  Pad0: array[0..$A8-5] of Byte;
  FA8: Integer;
  Pad1: array[0..$210-$AC-1] of Byte;
  F210: Byte;
  Pad2: array[0..6] of Byte;
  F218: PSArr;
  F21C: Integer;
  F220: Double;
  function sub_005BB6D4: Double;
end;
var dep_00904368: Int64;
procedure dep_00891630(var C: Int64);
implementation
procedure dep_00891630(var C: Int64); begin end;
function TX.sub_005BB6D4: Double;
var L: Int64;
begin
  if F210 = 1 then begin
    dep_00891630(L);
    Result := L / dep_00904368 - F220;
    F218^[F21C] := Result;
    Inc(F21C);
    if F21C >= FA8 then
      F21C := 0;
  end else
    Result := 0;
end;
end.
