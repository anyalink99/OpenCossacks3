unit GB007CF588;
interface
type
TV4 = record X, Y, Z, W: Single; end;
TMatrix = record M: array[0..15] of Single; end;
PMatrix = ^TMatrix;
TA0 = class(TObject)
  Pad0: array[0..$13F] of Byte;
  F144: TObject;
  function dep_00553138(I: Integer): TMatrix;
  function dep_00553104(I: Integer): TV4;
end;
TA4 = class(TObject)
  Pad0: array[0..$9B] of Byte;
  FA0: TA0;
  Pad1: array[0..$F] of Byte;
  FB4: Integer;
  FB8: Single;
  FBC: Integer;
  Pad2: array[0..7] of Byte;
  FC8: Integer;
  FCC: Integer;
end;
T44 = class(TObject)
  Pad0: array[0..$17] of Byte;
  F1C: TV4;
  procedure dep_00890CD0(const V: TV4);
end;
TV007CF588 = class(TObject)
  Pad0: array[0..$3F] of Byte;
  F44: T44;
  Pad1: array[0..$5B] of Byte;
  FA4: TA4;
  function dep_007C774C: Integer;
  function dep_004CC288: PMatrix;
  procedure dep_004CC298(const M: TMatrix);
  procedure sub_007CF588;
end;
function dep_004F8010(O: TObject): Integer;
function dep_004A6E64(X, A, B: Single): Single;
function dep_004A2C34(const A, B: TMatrix; T: Single): TMatrix;
function dep_004A2DB0(const A, B: TV4; T: Single): TV4;
function dep_004A4814(const V: TV4; M: PMatrix): TV4;
function dep_004A238C(const A, B: TV4): TV4;
function dep_004A405C(const A: TMatrix; M: PMatrix): TMatrix;
implementation
function dep_004F8010(O: TObject): Integer; begin Result := 0; end;
function dep_004A6E64(X, A, B: Single): Single; begin Result := 0; end;
function dep_004A2C34(const A, B: TMatrix; T: Single): TMatrix; begin end;
function dep_004A2DB0(const A, B: TV4; T: Single): TV4; begin end;
function dep_004A4814(const V: TV4; M: PMatrix): TV4; begin end;
function dep_004A238C(const A, B: TV4): TV4; begin end;
function dep_004A405C(const A: TMatrix; M: PMatrix): TMatrix; begin end;
function TA0.dep_00553138(I: Integer): TMatrix; begin end;
function TA0.dep_00553104(I: Integer): TV4; begin end;
procedure T44.dep_00890CD0(const V: TV4); begin end;
function TV007CF588.dep_007C774C: Integer; begin Result := 0; end;
function TV007CF588.dep_004CC288: PMatrix; begin Result := nil; end;
procedure TV007CF588.dep_004CC298(const M: TMatrix); begin end;
procedure TV007CF588.sub_007CF588;
var S0, S4: Single; I8: Integer; VC, V1C: TV4; M2C: TMatrix; V6C: TV4; M7C, MBC, MFC: TMatrix;
  I0, I1, K: Integer; O: T44;
begin
  if dep_004F8010(FA4.FA0.F144) <= 0 then Exit;
  if dep_007C774C <> -1 then
  begin
    I0 := FA4.FB4;
    S4 := FA4.FB8;
    I8 := FA4.FC8;
    K := FA4.FCC;
    I1 := FA4.FBC;
    S0 := dep_004A6E64((K - (I1 + S4)) / (K - I8), 0, 1);
    MBC := FA4.FA0.dep_00553138(I0);
    MFC := FA4.FA0.dep_00553138(I1);
    M2C := dep_004A2C34(MBC, MFC, S0);
    VC := FA4.FA0.dep_00553104(I0);
    V1C := FA4.FA0.dep_00553104(I1);
    V6C := dep_004A2DB0(VC, V1C, S0);
    M7C := M2C;
    V6C := dep_004A4814(V6C, dep_004CC288);
    F44.dep_00890CD0(dep_004A238C(F44.F1C, V6C));
    dep_004CC298(dep_004A405C(M7C, dep_004CC288));
  end
  else
  begin
    V6C := FA4.FA0.dep_00553104(FA4.FB4);
    M7C := FA4.FA0.dep_00553138(FA4.FB4);
    V6C := dep_004A4814(V6C, dep_004CC288);
    F44.dep_00890CD0(dep_004A238C(F44.F1C, V6C));
    dep_004CC298(dep_004A405C(M7C, dep_004CC288));
  end;
end;
end.
