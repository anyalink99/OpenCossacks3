unit GB00628EB4;
interface
type
TW00628EB4_0 = class;
TV00628EB4 = class;
TW00628EB4_0 = class(TObject)
  function dep_0040BE30(const P0: AnsiString): Boolean;
end;
TV00628EB4 = class(TObject)
  Pad0: array[0..11] of Byte;
  F10: Byte;
  function sub_00628EB4(A: TW00628EB4_0): Byte;
end;
implementation
function TW00628EB4_0.dep_0040BE30(const P0: AnsiString): Boolean;
begin Result := False; end;
function TV00628EB4.sub_00628EB4(A: TW00628EB4_0): Byte;
begin
  if A.dep_0040BE30('DoCleanOnDestroy') then begin
Result := F10;
Exit;
end;
  Result := 0;
end;
end.
