unit GB00746994;
interface
type
TVec3 = record X, Y, Z: Single; end;
TVec4 = record X, Y, Z, W: Single; end;
TP = class(TObject)
  procedure dep_004CA3B8(var V: TVec4);
  function dep_004CA428: TVec4;
  procedure dep_004CA3D4(var V: TVec4);
end;
TNode = class(TObject)
  Pad0: array[0..$30-5] of Byte;
  F30: Boolean;
  Pad1: array[0..$40-$31-1] of Byte;
  F40: TNode;
  F44: TNode;
  Pad2: array[0..$60-$48-1] of Byte;
  F60: TVec3;
end;
TV00746994 = class(TObject)
  function dep_00745584(N: TNode): TP;
  procedure sub_00746994(N: TNode);
end;
procedure dep_004A35F4(var V: TVec4; S: Single);
procedure dep_004A21A0(var D: TVec3; const S: TVec4);
function dep_004A215C(const V: TVec4): TVec3;
implementation
procedure TP.dep_004CA3B8(var V: TVec4); begin end;
function TP.dep_004CA428: TVec4; begin end;
procedure TP.dep_004CA3D4(var V: TVec4); begin end;
function TV00746994.dep_00745584(N: TNode): TP; begin Result := nil; end;
procedure dep_004A35F4(var V: TVec4; S: Single); begin end;
procedure dep_004A21A0(var D: TVec3; const S: TVec4); begin end;
function dep_004A215C(const V: TVec4): TVec3; begin end;
procedure TV00746994.sub_00746994(N: TNode);
var P: TP; A, B: TNode; V: TVec4; L: TVec3;
begin
  P := dep_00745584(N);
  if P = nil then Exit;
  P.dep_004CA3B8(V);
  dep_004A35F4(V, -1);
  dep_004A21A0(L, P.dep_004CA428);
  if N.F30 then Exit;
  A := N.F40;
  B := N.F44; N := N;
  P.dep_004CA3D4(V);
  N.F60 := dep_004A215C(V);
  while ((A <> nil) and not A.F30) or ((B <> nil) and not B.F30) do
  begin
    if (A <> nil) and not A.F30 then
    begin
      P := dep_00745584(A);
      P.dep_004CA3D4(V);
      A.F60 := dep_004A215C(V);
      A := A.F40;
    end;
    if (B <> nil) and not B.F30 then
    begin
      P := dep_00745584(B);
      P.dep_004CA3D4(V);
      B.F60 := dep_004A215C(V);
      B := B.F44;
    end;
  end;
end;
end.
