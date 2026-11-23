unit GB00508F8C;
interface
type
TW00508F8C_0 = class;
TV00508F8C = class;
TW00508F8C_0 = class(TObject)
  Pad0: array[0..31] of Byte;
  F24: Integer;
end;
TV00508F8C = class(TObject)
  Pad0: array[0..31] of Byte;
  F24: TW00508F8C_0;
  procedure dep_00507300(P0: Integer; P1: Integer; P2: Integer; P3: Integer; P4: Integer; P5: Integer);
  procedure sub_00508F8C(A: Integer; B: Integer; S0: Integer; S1: Integer);
end;
implementation
procedure TV00508F8C.dep_00507300(P0: Integer; P1: Integer; P2: Integer; P3: Integer; P4: Integer; P5: Integer);
begin end;
procedure TV00508F8C.sub_00508F8C(A: Integer; B: Integer; S0: Integer; S1: Integer);
begin
  dep_00507300(A, F24.F24, 0, B, S0, S1);
end;
end.
