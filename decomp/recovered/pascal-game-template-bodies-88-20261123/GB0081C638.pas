unit GB0081C638;
interface
type
TVec3 = array[0..2] of Single;
TVec4 = array[0..3] of Single;
TMat4 = array[0..3] of TVec4;
TV3A = array[0..3] of TVec3;
TX = class(TObject)
  procedure sub_0081C638(const Src: TV3A; const M: TMat4; var Dst: TV3A);
end;
procedure dep_004A227C(var V: TVec4; const P: TVec3; W: Single);
function dep_004A4814(const V: TVec4; const M: TMat4): TVec4;
procedure dep_004A35F4(var V: TVec4; S: Single);
procedure dep_004A21A0(var D: TVec3; const V: TVec4);
implementation
procedure dep_004A227C(var V: TVec4; const P: TVec3; W: Single); begin end;
function dep_004A4814(const V: TVec4; const M: TMat4): TVec4; begin end;
procedure dep_004A35F4(var V: TVec4; S: Single); begin end;
procedure dep_004A21A0(var D: TVec3; const V: TVec4); begin end;
procedure TX.sub_0081C638(const Src: TV3A; const M: TMat4; var Dst: TV3A);
var
  V: array[0..3] of TVec4;
  I: Integer;
begin
  for I := 0 to 3 do begin
    dep_004A227C(V[I], Src[I], 0);
    V[I][3] := 1;
    V[I] := dep_004A4814(V[I], M);
    dep_004A35F4(V[I], 1 / V[I][3]);
    dep_004A21A0(Dst[I], V[I]);
  end;
end;
end.
