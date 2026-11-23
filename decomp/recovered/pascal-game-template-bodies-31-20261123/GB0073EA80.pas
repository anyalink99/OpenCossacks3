unit GB0073EA80;
interface
type
TV0073EA80 = class;
TW0073EA80_1 = class;
TV0073EA80 = class(TObject)
  F4: TW0073EA80_1;
  Pad0: array[0..7] of Byte;
  F10: Integer;
  F14: Integer;
  Pad1: array[0..31] of Byte;
  F38: Integer;
  procedure sub_0073EA80;
end;
TW0073EA80_1 = class(TObject)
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
procedure TV0073EA80.sub_0073EA80;
var L0: TW0073EA80_1;
begin
  L0 := F4;
  dep_004A2188(F38, L0.FC4, 0.0, (-L0.FC8));
  F10 := L0.F94;
  F14 := L0.F98;
end;
end.
