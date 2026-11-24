unit GB00614B0C;
interface
type
TW00614B0C_0 = class;
TV00614B0C = class;
TW00614B0C_0 = class(TObject)
  function dep_0040BE30(const P0: AnsiString): Boolean;
end;
TV00614B0C = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: Byte;
  function sub_00614B0C(A: TW00614B0C_0): Byte;
end;
implementation
function TW00614B0C_0.dep_0040BE30(const P0: AnsiString): Boolean;
begin Result := False; end;
function TV00614B0C.sub_00614B0C(A: TW00614B0C_0): Byte;
begin
  if A.dep_0040BE30('FullProgress') then begin
Result := FC;
Exit;
end;
  Result := 0;
end;
end.
