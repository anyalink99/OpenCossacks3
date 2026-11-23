unit GB00508F6C;
interface
type
TW00508F6C_0 = class;
TV00508F6C = class;
TW00508F6C_0 = class(TObject)
  Pad0: array[0..31] of Byte;
  F24: Integer;
end;
TV00508F6C = class(TObject)
  Pad0: array[0..31] of Byte;
  F24: TW00508F6C_0;
  procedure dep_00506E60(P0: Integer; P1: Integer; P2: Integer; P3: Integer; P4: Integer; P5: Integer);
  procedure sub_00508F6C(A: Integer; B: Integer; S0: Integer; S1: Integer);
end;
implementation
procedure TV00508F6C.dep_00506E60(P0: Integer; P1: Integer; P2: Integer; P3: Integer; P4: Integer; P5: Integer);
begin end;
procedure TV00508F6C.sub_00508F6C(A: Integer; B: Integer; S0: Integer; S1: Integer);
begin
  dep_00506E60(A, F24.F24, 0, B, S0, S1);
end;
end.
