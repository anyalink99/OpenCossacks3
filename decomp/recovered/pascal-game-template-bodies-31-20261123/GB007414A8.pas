unit GB007414A8;
interface
type
TW007414A8_0 = ^TW007414A8_0R;
TV007414A8 = class;
TW007414A8_2 = class;
TW007414A8_0R = record
  F0: Single;
  F4: Single;
end;
TV007414A8 = class(TObject)
  Pad0: array[0..115] of Byte;
  F78: Integer;
  Pad1: array[0..131] of Byte;
  F100: TW007414A8_2;
  procedure sub_007414A8(A: TW007414A8_0);
end;
TW007414A8_2 = class(TObject)
  procedure dep_00890D00(var P0);
end;
procedure dep_004A2188(var P0; P1: Single; P2: Single; P3: Single);
implementation
procedure TW007414A8_2.dep_00890D00(var P0);
begin end;
procedure dep_004A2188(var P0; P1: Single; P2: Single; P3: Single);
begin end;
procedure TV007414A8.sub_007414A8(A: TW007414A8_0);
begin
  dep_004A2188(F78, A.F0, 0.0, (-A.F4));
  F100.dep_00890D00(F78);
end;
end.
