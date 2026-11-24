unit GB00507868I0;
interface
type
TV00507868 = class;
TW00507868_1 = class;
TW00507868_2 = class;
TW00507868_3 = class;
TV00507868 = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: TW00507868_3;
  Pad1: array[0..15] of Byte;
  F1C: Integer;
  procedure dep_00507300(P0: Integer; P1: Integer; P2: Integer; P3: Integer; P4: Integer; P5: Integer);
  procedure sub_00507868(A: Integer; B: Integer; S0: Integer; S1: Integer);
end;
TW00507868_1 = class(TObject)
  Pad0: array[0..31] of Byte;
  F24: Integer;
end;
TW00507868_2 = class(TObject)
  Pad0: array[0..11] of Byte;
  F10: TW00507868_1;
end;
TW00507868_3 = class(TObject)
  Pad0: array[0..23] of Byte;
  F1C: TW00507868_2;
end;
implementation
procedure TV00507868.dep_00507300(P0: Integer; P1: Integer; P2: Integer; P3: Integer; P4: Integer; P5: Integer);
begin end;
procedure TV00507868.sub_00507868(A: Integer; B: Integer; S0: Integer; S1: Integer);
begin
  dep_00507300(A, F8.F1C.F10.F24, (F1C), B, S0, S1);
end;
end.
