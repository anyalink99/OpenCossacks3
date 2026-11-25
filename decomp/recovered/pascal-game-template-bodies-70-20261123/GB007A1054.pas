unit GB007A1054;
{$G+}
interface
uses GC007A1054;
type
TP007A1054 = class(TObject)
  constructor Create;
end;
TV007A1054 = class(TP007A1054)
  Pad0: array[0..11] of Byte;
  F10: TVec3;
  Pad1: array[0..43] of Byte;
  F48: Integer;
  Pad2: array[0..11] of Byte;
  F58: Boolean;
  F59: Boolean;
  Pad3: array[0..1] of Byte;
  F5C: Integer;
  F60: TVec3;
  F6C: Integer;
  F70: Integer;
  F74: Boolean;
  F75: Boolean;
  F76: Boolean;
  Pad4: array[0..0] of Byte;
  F78: Integer;
  F7C: Integer;
  F80: Single;
  F84: Integer;
  F88: Single;
  F8C: Boolean;
  F8D: Boolean;
  Pad5: array[0..1] of Byte;
  F90: TVec3;
  F9C: TVec3;
  FA8: TVec3;
  constructor Create;
end;
implementation
constructor TP007A1054.Create;
begin end;
constructor TV007A1054.Create;
begin
  inherited Create;
  F48 := 0;
  F58 := False;
  F59 := True;
  F5C := 0;
  F60 := dep_008F4A68;
  F6C := 0;
  F70 := 0;
  F74 := True;
  F75 := True;
  F76 := True;
  F10 := dep_008F4A98;
  F78 := 0;
  F7C := 0;
  F80 := 1E-6;
  F84 := 0;
  F88 := -1;
  F8C := False;
  F8D := False;
  F90 := dep_008F4A98;
  F9C := dep_008F4A98;
  FA8 := dep_008F4A98;
end;
end.
