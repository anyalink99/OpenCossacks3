unit GB0062504C;
interface
type
TMat = array[0..15] of Single;
TP = class(TObject)
  function dep_004CC268: TMat;
end;
TC = class(TObject)
  procedure dep_0089DD90(P: TP);
end;
T10 = class(TObject)
  procedure dep_004AA38C(const M: TMat);
end;
TX = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: TC;
  F10: T10;
  F14: Integer;
  F18: Integer;
  procedure sub_0062504C(P: TP);
end;
implementation
function TP.dep_004CC268: TMat; begin end;
procedure TC.dep_0089DD90(P: TP); begin end;
procedure T10.dep_004AA38C(const M: TMat); begin end;
procedure TX.sub_0062504C(P: TP);
var M: TMat;
begin
  FC.dep_0089DD90(P);
  M := P.dep_004CC268;
  F10.dep_004AA38C(M);
  F18 := -1;
end;
end.
