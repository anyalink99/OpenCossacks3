unit GB00744564;
{$G+}
interface
uses GC00744564;
type
TX = class(TObject)
  procedure sub_00744564(V: TVec3; var R: TVec3);
end;
procedure dep_004A2A60(const A, B: TVec3; var R: TVec3);
function dep_004A3264(const V: TVec3): Single;
procedure dep_004A328C(var V: TVec3);
implementation
procedure dep_004A2A60(const A, B: TVec3; var R: TVec3); begin end;
function dep_004A3264(const V: TVec3): Single; begin Result := 0; end;
procedure dep_004A328C(var V: TVec3); begin end;
procedure TX.sub_00744564(V: TVec3; var R: TVec3);
begin
  dep_004A2A60(V, dep_008F4A68, R);
  if dep_004A3264(R) < 0.1 then
    dep_004A2A60(V, dep_008F4A74, R)
  else if dep_004A3264(R) < 0.1 then
    dep_004A2A60(V, dep_008F4A80, R);
  dep_004A328C(R);
end;
end.
