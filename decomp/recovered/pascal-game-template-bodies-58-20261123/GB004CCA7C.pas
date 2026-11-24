unit GB004CCA7C;
interface
type
TW004CCA7C_0 = class;
TV004CCA7C = class;
TW004CCA7C_0 = class(TObject)
  function dep_0040BE30(const P0: AnsiString): Boolean;
end;
TV004CCA7C = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: Byte;
  function sub_004CCA7C(A: TW004CCA7C_0): Byte;
end;
implementation
function TW004CCA7C_0.dep_0040BE30(const P0: AnsiString): Boolean;
begin Result := False; end;
function TV004CCA7C.sub_004CCA7C(A: TW004CCA7C_0): Byte;
begin
  if A.dep_0040BE30('Deferred') then begin
Result := FC;
Exit;
end;
  Result := 0;
end;
end.
