unit GB0061EF80;
interface
type
TX = class(TObject)
  Pad0: array[0..$30-5] of Byte;
  F30: Byte;
  Pad1: array[0..$50-$31-1] of Byte;
  F50: AnsiString;
  function M(const S: AnsiString): AnsiString;
end;
function dep_0040BE30(const A, B: AnsiString): Boolean;
var dep_008FA310: array[0..255] of AnsiString;
implementation
function dep_0040BE30(const A, B: AnsiString): Boolean; begin Result := False; end;
function TX.M(const S: AnsiString): AnsiString;
begin
  if dep_0040BE30('Mode', S) then Result := dep_008FA310[F30]
  else if dep_0040BE30('ReachedEvent', S) then Result := F50
  else Result := '';
end;
end.
