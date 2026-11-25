unit GB005848D8;
interface
type
{$A1}
TV005848D8 = class(TObject)
  F4, F8, FC, F10, F14, F18, F1C, F20, F24, F28, F2C, F30, F34: Integer;
  F38: Word;
  F3A: Word;
  F3C: Byte;
  P3D: Byte;
  F3E: Word;
  F40: Byte;
  F41: Integer;
  P45: array[0..2] of Byte;
  F48: Single;
  F4C: Integer;
  F50: Single;
  F54: Single;
  F58: AnsiString;
  procedure sub_005848D8;
end;
{$A8}
function dep_00584850(R, G, B, A: Byte): Integer;
implementation
function dep_00584850(R, G, B, A: Byte): Integer; begin Result := 0; end;
procedure TV005848D8.sub_005848D8;
begin
  F8 := dep_00584850($FF, $FF, $FF, $FF);
  F4 := dep_00584850($31, $7E, $CE, $FF);
  FC := dep_00584850($8C, $A0, $B4, 3);
  F10 := dep_00584850($80, $80, $80, $FF);
  F14 := dep_00584850($FF, $FF, $FF, $FF);
  F18 := dep_00584850($FF, $FF, $FF, $FF);
  F1C := dep_00584850(0, 0, 0, $FF);
  F20 := dep_00584850($FF, $FF, $FF, $FF);
  F24 := dep_00584850(0, 0, 0, $FF);
  F28 := dep_00584850(0, 0, 0, $FF);
  F2C := dep_00584850($FF, $FF, $FF, $FF);
  F30 := dep_00584850(0, 0, 0, $FF);
  F34 := dep_00584850($80, $80, $80, $FF);
  F38 := $14;
  F3A := $32;
  F3C := 0;
  F3E := $14;
  F40 := 0;
  F48 := 0.8;
  F41 := FC;
  F4C := dep_00584850($FF, $FF, $FF, $FF);
  F50 := 1;
  F54 := 1;
  F58 := '';
end;
end.
