unit GB00569340;
interface
type
TVec = record X, Y, Z, W: Single; end;
TV3 = record X, Y, Z: Single; end;
PVec = ^TVec;
TTri = record H: Integer; P: array[0..2] of TV3; end;
PTri = ^TTri;
TXf = class(TObject)
  function dep_004CA4D8(const V: TVec): TVec;
  function dep_004CA518(const V: TVec): TVec;
  function dep_004CA4F8(const V: TV3): TV3;
  function dep_004CA538(const V: TV3): TV3;
  function dep_00565CC0(X: TObject; const V1, V2: TVec; P1, P2: PVec; P3: PTri): Boolean;
end;
TV00569340 = class(TObject)
  Pad0: array[0..$58-5] of Byte;
  F58: TXf;
  Pad1: array[0..$A0-$5C-1] of Byte;
  FA0: TXf;
  FA4: TObject;
  function Pick(const A, B: TVec; P1, P2: PVec; P3: PTri): Boolean;
end;
procedure dep_004A229C(var D: TVec; const S: TVec);
procedure dep_004A21B4(var D: TV3; const S: TV3);
procedure dep_004A3418(var V: TVec);
implementation
function TXf.dep_004CA4D8(const V: TVec): TVec; begin end;
function TXf.dep_004CA518(const V: TVec): TVec; begin end;
function TXf.dep_004CA4F8(const V: TV3): TV3; begin end;
function TXf.dep_004CA538(const V: TV3): TV3; begin end;
function TXf.dep_00565CC0(X: TObject; const V1, V2: TVec; P1, P2: PVec; P3: PTri): Boolean; begin Result := False; end;
procedure dep_004A229C(var D: TVec; const S: TVec); begin end;
procedure dep_004A21B4(var D: TV3; const S: TV3); begin end;
procedure dep_004A3418(var V: TVec); begin end;
function TV00569340.Pick(const A, B: TVec; P1, P2: PVec; P3: PTri): Boolean;
var V1, V2: TVec; I: Integer;
begin
  if FA0 <> nil then begin
    dep_004A229C(V1, F58.dep_004CA4D8(A));
    dep_004A229C(V1, FA0.dep_004CA518(V1));
    dep_004A229C(V2, F58.dep_004CA4D8(B));
    dep_004A229C(V2, FA0.dep_004CA518(V2));
    dep_004A3418(V2);
    Result := FA0.dep_00565CC0(FA4, V1, V2, P1, P2, P3);
    if Result then begin
      if P1 <> nil then begin
        dep_004A229C(P1^, FA0.dep_004CA4D8(P1^));
        dep_004A229C(P1^, F58.dep_004CA518(P1^));
      end;
      if P2 <> nil then begin
        dep_004A229C(P2^, FA0.dep_004CA4D8(P2^));
        dep_004A229C(P2^, F58.dep_004CA518(P2^));
      end;
      if P3 <> nil then
        for I := 0 to 2 do begin
          dep_004A21B4(P3^.P[I], FA0.dep_004CA4F8(P3^.P[I]));
          dep_004A21B4(P3^.P[I], F58.dep_004CA538(P3^.P[I]));
        end;
    end;
  end else
    Result := False;
end;
end.
