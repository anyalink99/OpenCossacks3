unit GB00620554;
interface
type
TV00620554 = class;
TV00620554 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: Single;
  F10: Single;
  F14: Single;
  F18: Integer;
  F1C: Single;
  F20: Single;
  F24: Integer;
  F28: Integer;
  F2C: Integer;
  F30: Integer;
  Pad1: array[0..7] of Byte;
  F3C: Single;
  F40: Single;
  F44: Single;
  F48: Boolean;
  F49: Boolean;
  Pad2: array[0..1] of Byte;
  F4C: Integer;
  procedure sub_00620554;
end;
procedure dep_004A2144(var P0; P1: Single; P2: Single; P3: Single);
procedure dep_004A328C(var P0);
implementation
procedure dep_004A2144(var P0; P1: Single; P2: Single; P3: Single);
begin end;
procedure dep_004A328C(var P0);
begin end;
procedure TV00620554.sub_00620554;
var S0: array[0..0] of Integer; S4: array[0..0] of Integer; S8: array[0..0] of Integer;
begin
  F49 := True;
  FC := 0.10000000149011612;
  F10 := 0.05000000074505806;
  F20 := 0.0;
  F14 := 0.0;
  F18 := 1;
  F1C := 0.009999999776482582;
  F24 := 1;
  dep_004A2144(S0[0], 1.0, 0.0, 0.0);
  F28 := S0[0];
  F2C := S4[0];
  F30 := S8[0];
  dep_004A328C(F28);
  F3C := 20.0;
  F40 := 0.949999988079071;
  F44 := 1.0;
  F48 := True;
  F4C := 0;
end;
end.
