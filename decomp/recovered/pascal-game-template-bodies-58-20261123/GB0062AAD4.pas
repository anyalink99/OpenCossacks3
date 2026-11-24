unit GB0062AAD4;
interface
type
TW0062AAD4_0 = class;
TV0062AAD4 = class;
TW0062AAD4_0 = class(TObject)
  function dep_0040BE30(const P0: AnsiString): Boolean;
end;
TV0062AAD4 = class(TObject)
  Pad0: array[0..11] of Byte;
  F10: Byte;
  function sub_0062AAD4(A: TW0062AAD4_0): Byte;
end;
implementation
function TW0062AAD4_0.dep_0040BE30(const P0: AnsiString): Boolean;
begin Result := False; end;
function TV0062AAD4.sub_0062AAD4(A: TW0062AAD4_0): Byte;
begin
  if A.dep_0040BE30('CleanOnDestroy') then begin
Result := F10;
Exit;
end;
  Result := 0;
end;
end.
