unit GB004A3B68;
interface
type
TMat = array[0..15] of Single;
TX = class(TObject)
  procedure dep_004A4814(const M: TMat; var R: TMat);
  procedure sub_004A3B68(const P1: TMat; var P2: TMat; A: Single);
end;
function dep_004A3F34(const V: TMat; S: Single): TMat;
implementation
function dep_004A3F34(const V: TMat; S: Single): TMat; begin end;
procedure TX.dep_004A4814(const M: TMat; var R: TMat); begin end;
procedure TX.sub_004A3B68(const P1: TMat; var P2: TMat; A: Single);
var L: TMat;
begin
  L := dep_004A3F34(P1, A);
  dep_004A4814(L, P2);
end;
end.
