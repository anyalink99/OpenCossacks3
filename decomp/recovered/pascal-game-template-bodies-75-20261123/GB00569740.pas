unit GB00569740;
interface
type
TVec4 = record X, Y, Z, W: Single; end;
PVec4 = ^TVec4;
TMat = array[0..3] of TVec4;
TT = class(TObject)
  function dep_004CA4D8(const V: TVec4): TVec4;
  function dep_004CA518(const V: TVec4): TVec4;
end;
TA0 = class(TT)
  function dep_00565D64(A: Integer; const V3, V4: TVec4; L1, L2: Single; P, Q: PVec4): Boolean;
end;
TV = class(TObject)
  Pad0: array[4..$57] of Byte;
  F58: TT;
  Pad1: array[$5C..$9F] of Byte;
  FA0: TA0;
  FA4: Integer;
  function sub_00569740(M1, M2: TMat; const A, B: TVec4; X, Y: Single; P, Q: PVec4): Boolean;
end;
procedure dep_004A229C(var D: TVec4; const S: TVec4);
function dep_004A4814(const V: TVec4; const M: TMat): TVec4;
function dep_004A3224(const V: TVec4): Single;
procedure dep_004A3418(var V: TVec4);
implementation
function TT.dep_004CA4D8(const V: TVec4): TVec4; begin end;
function TT.dep_004CA518(const V: TVec4): TVec4; begin end;
function TA0.dep_00565D64(A: Integer; const V3, V4: TVec4; L1, L2: Single; P, Q: PVec4): Boolean; begin Result := False; end;
procedure dep_004A229C(var D: TVec4; const S: TVec4); begin end;
function dep_004A4814(const V: TVec4; const M: TMat): TVec4; begin end;
function dep_004A3224(const V: TVec4): Single; begin Result := 0; end;
procedure dep_004A3418(var V: TVec4); begin end;
function TV.sub_00569740(M1, M2: TMat; const A, B: TVec4; X, Y: Single; P, Q: PVec4): Boolean;
var V3, V4, V1, V2: TVec4;
begin
  if FA0 <> nil then begin
    V1.X := X; V1.Y := 0; V1.Z := 0; V1.W := 0;
    dep_004A229C(V1, F58.dep_004CA4D8(V1));
    dep_004A229C(V1, FA0.dep_004CA518(V1));
    V2.X := Y; V2.Y := 0; V2.Z := 0; V2.W := 0;
    dep_004A229C(V2, F58.dep_004CA4D8(V2));
    dep_004A229C(V2, FA0.dep_004CA518(V2));
    dep_004A229C(V3, F58.dep_004CA4D8(A));
    V3 := dep_004A4814(V3, M2);
    dep_004A229C(V3, FA0.dep_004CA518(V3));
    dep_004A229C(V4, F58.dep_004CA4D8(B));
    V4 := dep_004A4814(V4, M2);
    dep_004A229C(V4, FA0.dep_004CA518(V4));
    dep_004A3418(V4);
    Result := FA0.dep_00565D64(FA4, V3, V4, dep_004A3224(V1), dep_004A3224(V2), P, Q);
    if Result then begin
      if P <> nil then begin
        dep_004A229C(P^, FA0.dep_004CA4D8(P^));
        P^ := dep_004A4814(P^, M1);
        dep_004A229C(P^, F58.dep_004CA518(P^));
      end;
      if Q <> nil then begin
        dep_004A229C(Q^, FA0.dep_004CA4D8(Q^));
        Q^ := dep_004A4814(Q^, M1);
        dep_004A229C(Q^, F58.dep_004CA518(Q^));
      end;
    end;
  end else
    Result := False;
end;
end.
