unit GB0082A748;
{$G+}
interface
uses GC0082A748;
type
TPl = record X, Y, Z, D: Single; end;
var dep_008FA714: Single;
procedure dep_004A21A0(var A: TVec4; const B: TVec4);
procedure sub_0082A748(const P: TPl; var V: TVec4);
implementation
procedure dep_004A21A0(var A: TVec4; const B: TVec4); begin end;
procedure sub_0082A748(const P: TPl; var V: TVec4);
begin
  dep_004A21A0(V, dep_008F4B04);
  if Abs(P.X) > dep_008FA714 then begin
    V.X := -P.D / P.X;
    Exit;
  end;
  if Abs(P.Y) > dep_008FA714 then V.Y := -P.D / P.Y
  else if Abs(P.Z) > dep_008FA714 then V.Z := -P.D / P.Z;
end;
end.
