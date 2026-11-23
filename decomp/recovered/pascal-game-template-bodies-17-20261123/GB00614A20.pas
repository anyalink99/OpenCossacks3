unit GB00614A20;
interface
type
TW00614A20_0 = class;
TV00614A20 = class;
TW00614A20_0 = class(TObject)
  function dep_0040BE30(const P0: AnsiString): Boolean;
end;
TV00614A20 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: Byte;
  procedure sub_00614A20(A: TW00614A20_0; B: Byte);
end;
implementation
function TW00614A20_0.dep_0040BE30(const P0: AnsiString): Boolean;
begin Result := False; end;
procedure TV00614A20.sub_00614A20(A: TW00614A20_0; B: Byte);
begin
  if not A.dep_0040BE30('FullProgress') then Exit;
  FC := B;
end;
end.
