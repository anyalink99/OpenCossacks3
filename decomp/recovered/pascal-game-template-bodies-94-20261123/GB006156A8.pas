unit GB006156A8;
interface
type
TX = class(TObject)
  procedure dep_00615270(const V: AnsiString);
  procedure dep_006152A4;
  procedure dep_0061535C;
  procedure dep_006152D8(const V: AnsiString);
  procedure sub_006156A8(const Name: AnsiString; V: AnsiString);
end;
function dep_0040BE30(const A, B: AnsiString): Boolean;
implementation
function dep_0040BE30(const A, B: AnsiString): Boolean; begin Result := False; end;
procedure TX.dep_00615270(const V: AnsiString); begin end;
procedure TX.dep_006152A4; begin end;
procedure TX.dep_0061535C; begin end;
procedure TX.dep_006152D8(const V: AnsiString); begin end;
procedure TX.sub_006156A8(const Name: AnsiString; V: AnsiString);
begin
  if dep_0040BE30(Name, 'MMPrimitiveItemName') or dep_0040BE30(Name, 'Name') then dep_00615270(V)
  else if dep_0040BE30(Name, 'ReleasePrimitive') or dep_0040BE30(Name, 'Release') then dep_006152A4
  else if dep_0040BE30(Name, 'GetOrCreatePrimitive') or dep_0040BE30(Name, 'GetOrCreate') then
    if V = '' then dep_0061535C else dep_006152D8(V);
end;
end.
