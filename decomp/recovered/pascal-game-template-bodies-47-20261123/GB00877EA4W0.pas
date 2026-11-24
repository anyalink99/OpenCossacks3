unit GB00877EA4W0;
interface
type
TW00877EA4_0 = class;
TV00877EA4 = class;
TW00877EA4_0 = class(TObject)
  Pad0: array[0..251] of Byte;
  F100: Integer;
  F104: Byte;
  F105: Byte;
end;
TV00877EA4 = class(TObject)
  Pad0: array[0..251] of Byte;
  F100: Integer;
  F104: Byte;
  F105: Byte;
  procedure dep_00877BC8(P0: TObject);
  procedure sub_00877EA4(A: TW00877EA4_0);
end;
TC008749C8 = class(TW00877EA4_0) end;
implementation
procedure TV00877EA4.dep_00877BC8(P0: TObject);
begin end;
procedure TV00877EA4.sub_00877EA4(A: TW00877EA4_0);
begin
  if (A is TC008749C8) then begin
with TW00877EA4_0(A) do begin
Self.F100 := F100;
Self.F104 := F104;
Self.F105 := F105;
end;
end;
  dep_00877BC8(A);
end;
end.
