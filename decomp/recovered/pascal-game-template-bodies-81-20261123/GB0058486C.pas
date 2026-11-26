unit GB0058486C;
interface
type
TRGBA = record R, G, B, A: Byte; end;
TVec4 = record X, Y, Z, W: Single; end;
procedure sub_0058486C(C: TRGBA; var V: TVec4);
implementation
procedure sub_0058486C(C: TRGBA; var V: TVec4);
begin
  V.X := C.R / 255;
  V.Y := C.G / 255;
  V.Z := C.B / 255;
  V.W := C.A / 255;
end;
end.
