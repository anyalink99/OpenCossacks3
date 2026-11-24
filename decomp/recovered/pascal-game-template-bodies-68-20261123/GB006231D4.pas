unit GB006231D4;
interface
type
TV006231D4 = class;
TV006231D4 = class(TObject)
  Pad0: array[0..75] of Byte;
  F50: Single;
  F54: Single;
  F58: Boolean;
  F59: Boolean;
  F5A: Boolean;
  Pad1: array[0..0] of Byte;
  F5C: Integer;
  F60: Integer;
  F64: Integer;
  procedure dep_00620554;
  procedure sub_006231D4;
end;
procedure dep_004A2144(var P0; P1: Single; P2: Single; P3: Single);
implementation
procedure TV006231D4.dep_00620554;
begin end;
procedure dep_004A2144(var P0; P1: Single; P2: Single; P3: Single);
begin end;
procedure TV006231D4.sub_006231D4;
var S0: array[0..0] of Integer; S4: array[0..0] of Integer; S8: array[0..0] of Integer;
begin
  dep_00620554;
  F50 := 0.0;
  F54 := 0.0;
  F58 := True;
  F59 := False;
  F5A := False;
  dep_004A2144(S0[0], 0.0, 0.0, 0.0);
  F5C := S0[0];
  F60 := S4[0];
  F64 := S8[0];
end;
end.
