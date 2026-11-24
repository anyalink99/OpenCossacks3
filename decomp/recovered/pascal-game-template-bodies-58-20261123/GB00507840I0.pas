unit GB00507840I0;
interface
type
TV00507840 = class;
TW00507840_1 = class;
TW00507840_2 = class;
TW00507840_3 = class;
TV00507840 = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: TW00507840_3;
  Pad1: array[0..15] of Byte;
  F1C: Integer;
  procedure dep_00507300(P0: Integer; P1: Integer; P2: Integer; P3: Integer; P4: Integer; P5: Integer);
  procedure sub_00507840(A: Integer; B: Integer; S0: Integer; S1: Integer);
end;
TW00507840_1 = class(TObject)
  Pad0: array[0..31] of Byte;
  F24: Integer;
end;
TW00507840_2 = class(TObject)
  Pad0: array[0..47] of Byte;
  F34: TW00507840_1;
end;
TW00507840_3 = class(TObject)
  Pad0: array[0..23] of Byte;
  F1C: TW00507840_2;
end;
implementation
procedure TV00507840.dep_00507300(P0: Integer; P1: Integer; P2: Integer; P3: Integer; P4: Integer; P5: Integer);
begin end;
procedure TV00507840.sub_00507840(A: Integer; B: Integer; S0: Integer; S1: Integer);
begin
  dep_00507300(A, F8.F1C.F34.F24, (F1C), B, S0, S1);
end;
end.
