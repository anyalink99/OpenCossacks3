unit GB005F0C10;
interface
type
TX = class(TObject)
  Pad0: array[0..8-5] of Byte;
  F8: Int64;
  Pad1: array[0..$18-$10-1] of Byte;
  F18: TObject;
  constructor Create;
end;
var
  dep_00422354: TClass;
function dep_00891638(var V: Int64): Boolean;
implementation
function dep_00891638(var V: Int64): Boolean; begin Result := False; end;
constructor TX.Create;
begin
  F18 := dep_00422354.Create;
  if not dep_00891638(F8) then
    F8 := 0;
end;
end.
