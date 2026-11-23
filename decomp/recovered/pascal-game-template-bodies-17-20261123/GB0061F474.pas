unit GB0061F474;
interface
type
TW0061F474_0 = class;
TV0061F474 = class;
TW0061F474_0 = class(TObject)
  function dep_0040BE30(const P0: AnsiString): Boolean;
end;
TV0061F474 = class(TObject)
  Pad0: array[0..35] of Byte;
  F28: Byte;
  Pad1: array[0..34] of Byte;
  F4C: Byte;
  procedure sub_0061F474(A: TW0061F474_0; B: Byte);
end;
implementation
function TW0061F474_0.dep_0040BE30(const P0: AnsiString): Boolean;
begin Result := False; end;
procedure TV0061F474.sub_0061F474(A: TW0061F474_0; B: Byte);
begin
  if A.dep_0040BE30('ReachHeight') then begin
F28 := B;
end else begin
if not A.dep_0040BE30('CalculatedBorders') then Exit;
F4C := B;
end;
end;
end.
