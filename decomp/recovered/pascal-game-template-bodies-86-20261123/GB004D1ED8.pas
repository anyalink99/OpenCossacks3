unit GB004D1ED8;
interface
type
TVec4 = record X, Y, Z, W: Single; end;
TMat = array[0..3] of TVec4;
TX = class(TObject)
  Pad0: array[0..$F0-5] of Byte;
  FF0: TMat;
  function dep_004D1B60(P: Pointer): TVec4;
  procedure sub_004D1ED8(P: Pointer; var V: TVec4);
end;
function dep_004A257C(const A: TVec4; const M: TMat): TVec4;
procedure dep_004A229C(var D: TVec4; const S: TVec4);
implementation
function TX.dep_004D1B60(P: Pointer): TVec4; begin end;
function dep_004A257C(const A: TVec4; const M: TMat): TVec4; begin end;
procedure dep_004A229C(var D: TVec4; const S: TVec4); begin end;
procedure TX.sub_004D1ED8(P: Pointer; var V: TVec4);
var R: TVec4;
begin

  R := dep_004A257C(dep_004D1B60(P), FF0);
  dep_004A229C(V, R);
  V.W := 0;
end;
end.
