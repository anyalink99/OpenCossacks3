unit GB0061665C;
interface
type
T28 = class(TObject)
  function dep_006179F4(const S: AnsiString): Single;
end;
TX = class(TObject)
  Pad0: array[0..$18-5] of Byte;
  F18: Single;
  Pad1: array[0..$28-$1C-1] of Byte;
  F28: T28;
  function sub_0061665C(const S: AnsiString): Single;
end;
function dep_0040BE30(const A, B: AnsiString): Boolean;
implementation
function T28.dep_006179F4(const S: AnsiString): Single; begin Result := 0; end;
function dep_0040BE30(const A, B: AnsiString): Boolean; begin Result := False; end;
function TX.sub_0061665C(const S: AnsiString): Single;
begin
  if dep_0040BE30(S, 'ValFloat') then Result := F18
  else Result := F28.dep_006179F4(S);
end;
end.
