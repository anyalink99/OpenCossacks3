unit GB007A9F88;
interface
type
TV007A9F88 = class;
TW007A9F88_1 = class;
TW007A9F88_2 = class;
TW007A9F88_3 = class;
TV007A9F88 = class(TObject)
  Pad0: array[0..11] of Byte;
  F10: TW007A9F88_3;
  F14: Integer;
  Pad1: array[0..115] of Byte;
  F8C: Integer;
  Pad2: array[0..115] of Byte;
  F104: Integer;
  F108: Integer;
  Pad3: array[0..15] of Byte;
  F11C: TW007A9F88_1;
  procedure dep_007AA008;
  procedure dep_007A9ED8(var P0);
  procedure sub_007A9F88;
end;
TW007A9F88_1 = class(TObject)
  procedure dep_007A5728;
end;
TW007A9F88_2 = class(TObject)
  procedure dep_00890CA4(P0: Single; P1: Single; P2: Single);
end;
TW007A9F88_3 = class(TObject)
  Pad0: array[0..63] of Byte;
  F44: TW007A9F88_2;
end;
implementation
procedure TV007A9F88.dep_007AA008;
begin end;
procedure TV007A9F88.dep_007A9ED8(var P0);
begin end;
procedure TW007A9F88_1.dep_007A5728;
begin end;
procedure TW007A9F88_2.dep_00890CA4(P0: Single; P1: Single; P2: Single);
begin end;
procedure TV007A9F88.sub_007A9F88;
begin
  dep_007AA008;
  F11C.dep_007A5728;
  F104 := 1;
  F108 := 1;
  F10.F44.dep_00890CA4(0.0, 0.0, 0.0);
  dep_007A9ED8(F14);
  dep_007A9ED8(F8C);
end;
end.
