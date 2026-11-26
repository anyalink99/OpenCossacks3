unit GB0079AD10;
interface
type
TVec3 = record X, Y, Z: Single; end;
TD0079ABF4 = class(TObject)
  constructor dep_0079ABF4;
end;
TD0079ABF4C = class of TD0079ABF4;
TV0079AD10 = class(TObject)
  F4: TD0079ABF4;
  F8: Boolean;
  Pad0: array[0..6] of Byte;
  F10: Pointer;
  Pad1: array[0..0] of Byte;
  F15: Boolean;
  Pad2: array[0..1] of Byte;
  F18: TVec3;
  F24: TVec3;
  F30: Boolean;
  Pad3: array[0..2] of Byte;
  F34: TVec3;
  procedure dep_0079AFBC(A: Integer);
  constructor Create(A: Pointer);
end;
var dep_00791248: TD0079ABF4C;
  dep_008FC308: ^TVec3;
implementation
constructor TD0079ABF4.dep_0079ABF4; begin end;
procedure TV0079AD10.dep_0079AFBC(A: Integer); begin end;
constructor TV0079AD10.Create(A: Pointer);
begin
  F10 := A;
  F4 := dep_00791248.dep_0079ABF4;
  F8 := False;
  dep_0079AFBC(1);
  F15 := False;
  F18 := dep_008FC308^;
  F24 := dep_008FC308^;
  F30 := False;
  F34 := dep_008FC308^;
end;
end.
