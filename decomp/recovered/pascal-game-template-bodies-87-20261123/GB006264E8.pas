unit GB006264E8;
interface
type
TX = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: Single;
  Pad1: array[0..$38-$10-1] of Byte;
  F38: Single;
  function sub_006264E8(const S: AnsiString): Single;
end;
function dep_0040BE30(const A, B: AnsiString): Boolean;
implementation
function dep_0040BE30(const A, B: AnsiString): Boolean; begin Result := False; end;
function TX.sub_006264E8(const S: AnsiString): Single;
begin
  if dep_0040BE30('Radius', S) then Result := FC
  else if dep_0040BE30('angle', S) then Result := F38
  else Result := 0;
end;
end.
