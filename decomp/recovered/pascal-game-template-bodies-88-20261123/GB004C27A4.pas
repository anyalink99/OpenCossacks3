unit GB004C27A4;
interface
type
TRGB = packed record R, G, B: Byte; end;
TPix = packed record R, G, B, A: Byte; end;
TPixArr = array[0..0] of TPix;
PPixArr = ^TPixArr;
TX = class(TObject)
  procedure dep_004C2818(C: TRGB);
  procedure sub_004C27A4(C: Integer);
end;
function dep_00891324(C: Integer): Byte;
function dep_00891328(C: Integer): Byte;
function dep_0089132C(C: Integer): Byte;
implementation
procedure TX.dep_004C2818(C: TRGB); begin end;
function dep_00891324(C: Integer): Byte; begin Result := 0; end;
function dep_00891328(C: Integer): Byte; begin Result := 0; end;
function dep_0089132C(C: Integer): Byte; begin Result := 0; end;
procedure TX.sub_004C27A4(C: Integer);
var R: TRGB;
begin
  R.R := dep_00891324(C);
  R.G := dep_00891328(C);
  R.B := dep_0089132C(C);
  dep_004C2818(R);
end;
end.
