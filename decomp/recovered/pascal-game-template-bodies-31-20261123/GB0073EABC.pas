unit GB0073EABC;
interface
type
TV0073EABC = class;
TW0073EABC_1 = class;
TV0073EABC = class(TObject)
  F4: TW0073EABC_1;
  Pad0: array[0..15] of Byte;
  F18: Integer;
  F1C: Integer;
  Pad1: array[0..35] of Byte;
  F44: Integer;
  procedure sub_0073EABC;
end;
TW0073EABC_1 = class(TObject)
  Pad0: array[0..143] of Byte;
  F94: Integer;
  F98: Integer;
  Pad1: array[0..39] of Byte;
  FC4: Single;
  FC8: Single;
end;
procedure dep_004A2188(var P0; P1: Single; P2: Single; P3: Single);
implementation
procedure dep_004A2188(var P0; P1: Single; P2: Single; P3: Single);
begin end;
procedure TV0073EABC.sub_0073EABC;
var L0: TW0073EABC_1;
begin
  L0 := F4;
  dep_004A2188(F44, L0.FC4, 0.0, (-L0.FC8));
  F18 := L0.F94;
  F1C := L0.F98;
end;
end.
