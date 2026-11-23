unit GB00628A84;
interface
type
TW00628A84_0 = class;
TV00628A84 = class;
TW00628A84_0 = class(TObject)
  function dep_0040BE30(const P0: AnsiString): Boolean;
end;
TV00628A84 = class(TObject)
  Pad0: array[0..11] of Byte;
  F10: Byte;
  procedure sub_00628A84(A: TW00628A84_0; B: Byte);
end;
implementation
function TW00628A84_0.dep_0040BE30(const P0: AnsiString): Boolean;
begin Result := False; end;
procedure TV00628A84.sub_00628A84(A: TW00628A84_0; B: Byte);
begin
  if not A.dep_0040BE30('DoCleanOnDestroy') then Exit;
  F10 := B;
end;
end.
