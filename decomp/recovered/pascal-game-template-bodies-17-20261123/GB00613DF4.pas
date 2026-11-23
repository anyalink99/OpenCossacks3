unit GB00613DF4;
interface
type
TW00613DF4_0 = class;
TV00613DF4 = class;
TW00613DF4_0 = class(TObject)
  function dep_0040BE30(const P0: AnsiString): Boolean;
end;
TV00613DF4 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: Integer;
  procedure sub_00613DF4(A: TW00613DF4_0; B: Integer; S0: Integer);
end;
implementation
function TW00613DF4_0.dep_0040BE30(const P0: AnsiString): Boolean;
begin Result := False; end;
procedure TV00613DF4.sub_00613DF4(A: TW00613DF4_0; B: Integer; S0: Integer);
begin
  if not A.dep_0040BE30('TimeOut') then Exit;
  FC := S0;
end;
end.
