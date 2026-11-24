unit GB005077C8I0;
interface
type
TV005077C8 = class;
TW005077C8_1 = class;
TW005077C8_2 = class;
TW005077C8_3 = class;
TV005077C8 = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: TW005077C8_3;
  Pad1: array[0..15] of Byte;
  F1C: Integer;
  procedure dep_00506E60(P0: Integer; P1: Integer; P2: Integer; P3: Integer; P4: Integer; P5: Integer);
  procedure sub_005077C8(A: Integer; B: Integer; S0: Integer; S1: Integer);
end;
TW005077C8_1 = class(TObject)
  Pad0: array[0..31] of Byte;
  F24: Integer;
end;
TW005077C8_2 = class(TObject)
  Pad0: array[0..47] of Byte;
  F34: TW005077C8_1;
end;
TW005077C8_3 = class(TObject)
  Pad0: array[0..23] of Byte;
  F1C: TW005077C8_2;
end;
implementation
procedure TV005077C8.dep_00506E60(P0: Integer; P1: Integer; P2: Integer; P3: Integer; P4: Integer; P5: Integer);
begin end;
procedure TV005077C8.sub_005077C8(A: Integer; B: Integer; S0: Integer; S1: Integer);
begin
  dep_00506E60(A, F8.F1C.F34.F24, (F1C), B, S0, S1);
end;
end.
