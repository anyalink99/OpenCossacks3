unit GB005A2438h;
interface
type
TX = class(TObject)
  procedure dep_005A24D8;
  procedure sub_005A2438;
end;
var dep_009038CC: array[0..19] of Byte;
  dep_009038E0: array[0..234] of Byte;
  dep_009039CB: Byte;
  G: array[0..255] of Byte absolute dep_009038CC;
function dep_00408A3C(K: Integer): SmallInt; stdcall;
implementation
function dep_00408A3C(K: Integer): SmallInt; stdcall; begin Result := 0; end;
procedure TX.dep_005A24D8; begin end;
procedure TX.sub_005A2438;
var I: Integer;
begin
  for I := 255 downto 0 do G[I] := 0;
  G[20] := Byte(dep_00408A3C(20)) and 1;
  dep_005A24D8;
end;
initialization
  dep_009038CC[0] := 0;
  dep_009038E0[0] := 0;
  dep_009039CB := 0;
end.
