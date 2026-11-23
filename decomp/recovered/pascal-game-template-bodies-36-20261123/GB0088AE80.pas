unit GB0088AE80;
interface
type
TW0088AE80_0 = class;
TV0088AE80 = class;
TW0088AE80_0 = class(TObject)
  function dep_0040BE30(const P0: AnsiString): Boolean;
end;
TV0088AE80 = class(TObject)
  Pad0: array[0..79] of Byte;
  F54: Integer;
  function sub_0088AE80(A: TW0088AE80_0): Integer;
end;
implementation
function TW0088AE80_0.dep_0040BE30(const P0: AnsiString): Boolean;
begin Result := False; end;
function TV0088AE80.sub_0088AE80(A: TW0088AE80_0): Integer;
begin
  if A.dep_0040BE30('ExpNumbParticles') then begin
Result := F54;
Exit;
end;
  Result := 1;
end;
end.
