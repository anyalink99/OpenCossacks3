unit GB005066E8;
interface
type
TW005066E8_0 = class;
TW005066E8_1 = class;
TV005066E8 = class;
TW005066E8_0 = class(TObject)
  Pad0: array[0..23] of Byte;
  F1C: TW005066E8_1;
end;
TW005066E8_1 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: Integer;
  F10: Integer;
  Pad1: array[0..31] of Byte;
  F34: Integer;
end;
TV005066E8 = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: TW005066E8_0;
  Pad1: array[0..15] of Byte;
  F1C: Integer;
  procedure dep_00506454(P0: Integer; P1: Integer; P2: Integer);
  procedure sub_005066E8(A: Integer; B: Integer; S0: Integer);
end;
implementation
procedure TV005066E8.dep_00506454(P0: Integer; P1: Integer; P2: Integer);
begin end;
procedure TV005066E8.sub_005066E8(A: Integer; B: Integer; S0: Integer);
var L0: TW005066E8_1;
begin
  L0 := F8.F1C;
  dep_00506454(L0.FC, A, F1C);
  dep_00506454(L0.F34, B, F1C);
  dep_00506454(L0.F10, S0, F1C);
end;
end.
