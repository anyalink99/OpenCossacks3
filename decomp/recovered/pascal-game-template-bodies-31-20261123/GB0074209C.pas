unit GB0074209C;
interface
type
TW0074209C_0 = ^TW0074209C_0R;
TV0074209C = class;
TW0074209C_0R = record
  F0: Single;
  F4: Single;
end;
TV0074209C = class(TObject)
  Pad0: array[0..151] of Byte;
  F9C: Integer;
  FA0: Integer;
  Pad1: array[0..35] of Byte;
  FC8: Integer;
  procedure sub_0074209C(A: TW0074209C_0; B: Integer; S0: Integer);
end;
procedure dep_004A2188(var P0; P1: Single; P2: Single; P3: Single);
implementation
procedure dep_004A2188(var P0; P1: Single; P2: Single; P3: Single);
begin end;
procedure TV0074209C.sub_0074209C(A: TW0074209C_0; B: Integer; S0: Integer);
begin
  dep_004A2188(FC8, A.F0, 0.0, (-A.F4));
  F9C := B;
  FA0 := S0;
end;
end.
