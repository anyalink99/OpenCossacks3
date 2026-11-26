unit GB00605164;
interface
type
TV4 = record X, Y, Z, W: Single; end;
TA = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: TV4;
end;
TX = class(TObject)
  function sub_00605164(A, B: TA): Double;
end;
function dep_004A257C(const A, B: TV4): TV4;
function dep_004A3224(const V: TV4): Double;
implementation
function dep_004A257C(const A, B: TV4): TV4; begin end;
function dep_004A3224(const V: TV4): Double; begin Result := 0; end;
function TX.sub_00605164(A, B: TA): Double;
var L: TV4;
begin
  L := dep_004A257C(A.FC, B.FC);
  Result := dep_004A3224(L);
end;
end.
