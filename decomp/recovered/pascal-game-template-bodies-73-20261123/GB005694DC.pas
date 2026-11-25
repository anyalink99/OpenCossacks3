unit GB005694DC;
interface
type
TVec4 = record X, Y, Z, W: Single; end;
PVec4 = ^TVec4;
TMatrix = array[0..3] of TVec4;
TOb = class(TObject)
  function dep_004CA4D8(const V: TVec4): TVec4;
  function dep_004CA518(const V: TVec4): TVec4;
end;
TO2 = class(TOb)
  function dep_00565D14(F: TObject; const X1, X2: TVec4; C, D: PVec4): Boolean;
end;
TV = class(TObject)
  Pad0: array[0..$58-5] of Byte;
  F58: TOb;
  Pad1: array[0..$A0-$5C-1] of Byte;
  FA0: TO2;
  FA4: TObject;
  function sub_005694DC(M1, M2: TMatrix; const A, B: TVec4; C, D: PVec4): Boolean;
end;
procedure dep_004A229C(var D: TVec4; const S: TVec4);
function dep_004A4814(const V: TVec4; const M: TMatrix): TVec4;
procedure dep_004A3418(var V: TVec4);
implementation
function TOb.dep_004CA4D8(const V: TVec4): TVec4; begin end;
function TOb.dep_004CA518(const V: TVec4): TVec4; begin end;
function TO2.dep_00565D14(F: TObject; const X1, X2: TVec4; C, D: PVec4): Boolean; begin Result := False; end;
procedure dep_004A229C(var D: TVec4; const S: TVec4); begin end;
function dep_004A4814(const V: TVec4; const M: TMatrix): TVec4; begin end;
procedure dep_004A3418(var V: TVec4); begin end;
function TV.sub_005694DC(M1, M2: TMatrix; const A, B: TVec4; C, D: PVec4): Boolean;
var X1, X2: TVec4;
begin
  if FA0 <> nil then begin
    dep_004A229C(X1, F58.dep_004CA4D8(A));
    X1 := dep_004A4814(X1, M2);
    dep_004A229C(X1, FA0.dep_004CA518(X1));
    dep_004A229C(X2, F58.dep_004CA4D8(B));
    X2 := dep_004A4814(X2, M2);
    dep_004A229C(X2, FA0.dep_004CA518(X2));
    dep_004A3418(X2);
    Result := FA0.dep_00565D14(FA4, X1, X2, C, D);
    if Result then begin
      if C <> nil then begin
        dep_004A229C(C^, FA0.dep_004CA4D8(C^));
        C^ := dep_004A4814(C^, M1);
        dep_004A229C(C^, F58.dep_004CA518(C^));
      end;
      if D <> nil then begin
        dep_004A229C(D^, FA0.dep_004CA4D8(D^));
        D^ := dep_004A4814(D^, M1);
        dep_004A229C(D^, F58.dep_004CA518(D^));
      end;
    end;
  end else
    Result := False;
end;

end.
