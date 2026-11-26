unit GB00580228;
//SYM TX.sub_00580228
interface
type
TVec4 = record X, Y, Z, W: Single; end;
TOb = class(TObject) Pad0: array[0..$18-5] of Byte; F18: TVec4; end;
TA = class(TObject) Pad0: array[0..$18-5] of Byte; F18: TOb; F1C: TOb; end;
TT = class(TObject) procedure dep_004E9A90(const V: TVec4); end;
TX = class(TObject)
  Pad0: array[0..$18-5] of Byte;
  F18: TT;
  F1C: TT;
  procedure sub_00580228(A, B: TA; T: Single);
end;
function dep_004A2DB0(const A, B: TVec4; T: Single): TVec4;
implementation
function dep_004A2DB0(const A, B: TVec4; T: Single): TVec4; begin end;
procedure TT.dep_004E9A90(const V: TVec4); begin end;
procedure TX.sub_00580228(A, B: TA; T: Single);
var L: TVec4;
begin
  L := dep_004A2DB0(A.F18.F18, B.F18.F18, T);
  F18.dep_004E9A90(L);
  L := dep_004A2DB0(A.F1C.F18, B.F1C.F18, T);
  F1C.dep_004E9A90(L);
end;
end.
