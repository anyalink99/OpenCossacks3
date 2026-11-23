unit GB007923C4;
interface
type
TV007923C4 = class;
TV007923C4 = class(TObject)
  F4: Integer;
  F8: Integer;
  FC: Integer;
  F10: Integer;
  Pad0: array[0..7] of Byte;
  F1C: Byte;
  F1D: Byte;
  constructor Create;
end;
procedure dep_004A2188(var P0; P1: Single; P2: Single; P3: Single);
implementation
procedure dep_004A2188(var P0; P1: Single; P2: Single; P3: Single);
begin end;
constructor TV007923C4.Create;
begin
  F4 := 1056964608;
  F8 := 1085276160;
  FC := 1101004800;
  dep_004A2188(F10, 1.0, 0.0, 0.0);
  F1C := 0;
  F1D := 1;
end;
end.
