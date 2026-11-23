unit GB005A7A04;
interface
type
TV005A7A04 = class;
TW005A7A04_1 = class;
TV005A7A04 = class(TObject)
  Pad0: array[0..443] of Byte;
  F1C0: TW005A7A04_1;
  Pad1: array[0..179] of Byte;
  F278: Integer;
  Pad2: array[0..11] of Byte;
  F288: Integer;
  procedure sub_005A7A04(A: Integer);
end;
TW005A7A04_1 = class(TObject)
  function dep_004056C0: Integer;
end;
implementation
function TW005A7A04_1.dep_004056C0: Integer;
begin Result := 0; end;
procedure TV005A7A04.sub_005A7A04(A: Integer);
begin
  F278 := A;
  if F278 > (F1C0.dep_004056C0 + 1) then begin
F278 := (F1C0.dep_004056C0 + 1);
end else begin
if F278 < 0 then begin
F278 := 0;
end;
end;
  if F278 > 1 then Exit;
  F288 := 0;
end;
end.
