unit GB004C27E4;
interface
type
TRGB = packed record R, G, B: Byte; end;
TPix = packed record R, G, B, A: Byte; end;
TPixArr = array[0..0] of TPix;
PPixArr = ^TPixArr;
TX = class(TObject)
  procedure dep_004C2818(C: TRGB);
  procedure sub_004C27E4(C: TPix);
end;
implementation
procedure TX.dep_004C2818(C: TRGB); begin end;
procedure TX.sub_004C27E4(C: TPix);
var R: TRGB;
begin
  R.R := C.R;
  R.G := C.G;
  R.B := C.B;
  dep_004C2818(R);
end;
end.
