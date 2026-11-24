unit GB007414D4;
interface
type
TW007414D4_0 = ^TW007414D4_0R;
TV007414D4 = class;
TW007414D4_0R = record
  F0: Single;
  F4: Single;
end;
TV007414D4 = class(TObject)
  Pad0: array[0..127] of Byte;
  F84: Integer;
  procedure sub_007414D4(A: TW007414D4_0);
end;
procedure dep_004A2188(var P0; P1: Single; P2: Single; P3: Single);
implementation
procedure dep_004A2188(var P0; P1: Single; P2: Single; P3: Single);
begin end;
procedure TV007414D4.sub_007414D4(A: TW007414D4_0);
begin
  dep_004A2188(F84, A.F0, 0.0, (-A.F4));
end;
end.
