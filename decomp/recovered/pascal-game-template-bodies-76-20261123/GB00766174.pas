unit GB00766174;
interface
type
TVec3 = record X, Y, Z: Single; end;
TVec4 = record X, Y, Z, W: Single; end;
T2x2 = array[0..7] of array[0..1] of ShortInt;
TT = class(TObject)
  function dep_0082EDCC(I, J: Integer): Single;
  function dep_0082ED00(I, J: Integer): T2x2;
end;
TM = class(TObject)
  Pad0: array[0..$C3] of Byte;
  FC8: TT;
  Pad1: array[0..7] of Byte;
  FD4: Integer;
  FD8: Integer;
end;
TV = class(TObject)
  Pad0: array[0..$9B] of Byte;
  FA0: TM;
  function sub_00766174(X, Z: Single): Single;
end;
function dep_004A6AA0(S: Single): Integer;
function dep_004A698C(S: Single): Integer;
function dep_004A2188(X, Y, Z: Single): TVec3;
function dep_004A5784(const A, B, C: TVec3): TVec4;
implementation
function TT.dep_0082EDCC(I, J: Integer): Single; begin Result := 0; end;
function TT.dep_0082ED00(I, J: Integer): T2x2; begin end;
function dep_004A6AA0(S: Single): Integer; begin Result := 0; end;
function dep_004A698C(S: Single): Integer; begin Result := 0; end;
function dep_004A2188(X, Y, Z: Single): TVec3; begin end;
function dep_004A5784(const A, B, C: TVec3): TVec4; begin end;
function TV.sub_00766174(X, Z: Single): Single;
var DX, DZ: Integer; FX, FZ: Single; IX, IZ: Integer; A, B, C: TVec3; Pl: TVec4; I, J: Integer;
begin
  if FA0 <> nil then begin
    IX := dep_004A6AA0(X);
    IZ := dep_004A6AA0(Z);
    I := FA0.FD4 div 2 + IX;
    J := dep_004A6AA0(-Z) + FA0.FD8 div 2;
    if IZ = Z then
      Dec(J);
    A := dep_004A2188(IX, FA0.FC8.dep_0082EDCC(I, J), IZ + 1);
    B := dep_004A2188(IX + 1, FA0.FC8.dep_0082EDCC(I + 1, J + 1), IZ);
    if X - IX + Z - IZ > 1 then
      C := dep_004A2188(IX + 1, FA0.FC8.dep_0082EDCC(I + 1, J), IZ + 1)
    else
      C := dep_004A2188(IX, FA0.FC8.dep_0082EDCC(I, J + 1), IZ);
    Pl := dep_004A5784(A, B, C);
    Result := -(Pl.X * X + Pl.Z * Z + Pl.W) / Pl.Y;
    FX := FA0.FD4 div 2 + X;
    FZ := FA0.FD8 div 2 + Z;
    I := dep_004A698C(FX);
    J := dep_004A698C(FZ);
    if FZ - J > 0.5 then
      DZ := 1
    else
      DZ := 0;
    if FX - I > 0.5 then
      DX := 1
    else
      DX := 0;
    Result := Result + FA0.FC8.dep_0082ED00(I, J)[DX][DZ];
  end else
    Result := 0;
end;
end.
