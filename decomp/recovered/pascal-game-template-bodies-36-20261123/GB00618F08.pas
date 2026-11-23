unit GB00618F08;
interface
type
TW00618F08_0 = class;
TV00618F08 = class;
TW00618F08_0 = class(TObject)
  function dep_0040BE30(const P0: AnsiString): Boolean;
end;
TV00618F08 = class(TObject)
  Pad0: array[0..11] of Byte;
  F10: Integer;
  F14: Integer;
  procedure sub_00618F08(A: TW00618F08_0; B: Integer);
end;
implementation
function TW00618F08_0.dep_0040BE30(const P0: AnsiString): Boolean;
begin Result := False; end;
procedure TV00618F08.sub_00618F08(A: TW00618F08_0; B: Integer);
begin
  if A.dep_0040BE30('StateIndex') then begin
F10 := B;
end else begin
if not A.dep_0040BE30('Interval') then Exit;
F14 := B;
end;
end;
end.
