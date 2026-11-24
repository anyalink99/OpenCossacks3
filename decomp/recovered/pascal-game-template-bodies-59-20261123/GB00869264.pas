unit GB00869264;
{$G+}
interface
uses GC00869264;
type
TW00869264_0 = class;
TV00869264 = class;
TW00869264_2 = class;
TW00869264_0 = class(TObject)
  Pad0: array[0..211] of Byte;
  FD8: Single;
  Pad1: array[0..23] of Byte;
  FF4: Single;
  FF8: Single;
end;
TV00869264 = class(TObject)
  Pad0: array[0..75] of Byte;
  F50: TW00869264_2;
  Pad1: array[0..3] of Byte;
  F58: TW00869264_0;
  Pad2: array[0..123] of Byte;
  FD8: Single;
  FDC: Single;
  Pad3: array[0..19] of Byte;
  FF4: Single;
  FF8: Single;
  Pad4: array[0..4] of Byte;
  F101: Boolean;
  procedure sub_00869264;
end;
TW00869264_2 = class(TObject)
  Pad0: array[0..23] of Byte;
  F1C: Single;
  F20: Single;
end;
TC008670D4 = class(TW00869264_0) end;
implementation
procedure TV00869264.sub_00869264;
var L0: TW00869264_0;
begin
  L0 := F58;
  if (L0 is TC008670D4) then begin
FD8 := (FDC * L0.FD8);
if F101 then begin
FF4 := F50.F1C;
FF8 := F50.F20;
end else begin
FF4 := (F50.F1C * F58.FF4);
FF8 := (F50.F20 * F58.FF8);
end;
end else begin
FD8 := FDC;
FF4 := F50.F1C;
FF8 := F50.F20;
end;
  if (1.0 - dep_008F4BD4) >= FD8 then Exit;
  FD8 := 1.0;
end;
end.
