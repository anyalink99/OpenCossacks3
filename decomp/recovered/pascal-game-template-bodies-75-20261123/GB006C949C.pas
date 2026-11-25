//sym TV006C949C.Create
//binds {"GB006C949C.TP006C949C.Create": 5032356}
//extra u/gc6c949c.pas
unit GB006C949C;
{$G+}
interface
uses GC006C949C;
type
TP006C949C = class(TObject)
  constructor Create;
end;
TV006C949C = class(TP006C949C)
  Pad0: array[0..11] of Byte;
  F10, F14, F18, F1C: AnsiString;
  F20, F21, F22, F23, F24, F25, F26, F27, F28, F29: Boolean;
  Pad1: array[0..1] of Byte;
  F2C, F30, F34, F38, F3C, F40, F44, F48: Single;
  F4C: Boolean;
  Pad2: array[0..2] of Byte;
  F50: AnsiString;
  F54, F58, F5C: Integer;
  F60, F61, F62, F63, F64, F65: Boolean;
  Pad3: array[0..1] of Byte;
  F68: TVec4;
  F78, F79, F7A, F7B, F7C, F7D, F7E: Boolean;
  Pad4: Byte;
  F80: Integer;
  F84: Boolean;
  Pad5: array[0..2] of Byte;
  F88, F8C: Integer;
  F90: TVec4;
  FA0, FA4: Integer;
  FA8, FA9, FAA, FAB, FAC: Boolean;
  constructor Create;
end;
implementation
constructor TP006C949C.Create; begin end;
constructor TV006C949C.Create;
begin
  inherited Create;
  F10 := ''; F14 := ''; F18 := ''; F1C := '';
  F20 := False; F21 := False; F22 := False; F23 := False;
  F24 := False; F25 := False; F26 := False; F27 := False;
  F28 := True; F29 := True;
  F2C := 0; F30 := 0.5; F34 := 0; F38 := 1; F3C := 0.8; F40 := 1; F44 := 1; F48 := 0;
  F4C := False;
  F50 := '';
  F54 := -1; F58 := -1; F5C := -1;
  FA8 := False; FA9 := False; FAA := False; FAB := False; FAC := False;
  F60 := False; F61 := False; F62 := False; F63 := True; F64 := False; F65 := True;
  F68 := dep_008F590C;
  F78 := False; F79 := False; F7A := False; F7B := False; F7C := True; F7D := False; F7E := True;
  F80 := 0;
  F84 := False;
  F88 := 0; F8C := 0;
  F90 := dep_008F590C;
  FA0 := 0; FA4 := 0;
end;
end.
