unit GB004CA804;
interface
type
TVec4 = record X, Y, Z, W: Single; end;
TX = class;
TXArr = array[0..1023] of TX;
TL = class(TObject)
  Pad0: array[0..8-5] of Byte;
  F8: ^TXArr;
  FC: Integer;
end;
TX = class(TObject)
  Pad0: array[0..$60-5] of Byte;
  F60: TL;
  procedure dep_004CA664(var V: TVec4);
  function sub_004CA804: Single;
end;
function dep_004A3224(const V: TVec4): Single;
implementation
procedure TX.dep_004CA664(var V: TVec4); begin end;
function dep_004A3224(const V: TVec4): Single; begin Result := 0; end;
function TX.sub_004CA804: Single;
var V: TVec4; I: Integer;
begin
  dep_004CA664(V);
  Result := dep_004A3224(V);
  if F60 <> nil then
    for I := 0 to F60.FC - 1 do
      Result := F60.F8^[I].sub_004CA804 + Result;
end;
end.
