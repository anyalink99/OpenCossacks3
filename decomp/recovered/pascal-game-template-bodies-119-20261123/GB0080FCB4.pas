unit GB0080FCB4;
interface
type
TVec3 = record X, Y, Z: Single; end;
TPlane = record A, B, C, D: Single; end;
TT = class(TObject)
  F4: Integer;
  F8: Integer;
  function dep_0059B8FC(A, B: Integer): Single;
end;
TE8 = class(TObject)
  Pad0: array[0..$A8-5] of Byte;
  FA8, FAC, FB0, FB4, FB8, FBC, FC0, FC4: TT;
end;
TX = class(TObject)
  Pad0: array[0..$D4-5] of Byte;
  FD4: Integer;
  FD8: Integer;
  Pad1: array[0..$E8-$DC-1] of Byte;
  FE8: TE8;
  function sub_0080FCB4(X, Z: Single): Single;
end;
function dep_004A6AA0(S: Single): Integer;
function dep_004A2188(X, Y, Z: Single): TVec3;
procedure dep_004A5784(const A, B, C: TVec3; var P: TPlane);
implementation
function TT.dep_0059B8FC(A, B: Integer): Single; begin Result := 0; end;
function dep_004A6AA0(S: Single): Integer; begin Result := 0; end;
function dep_004A2188(X, Y, Z: Single): TVec3; begin end;
procedure dep_004A5784(const A, B, C: TVec3; var P: TPlane); begin end;
function TX.sub_0080FCB4(X, Z: Single): Single;
var IX, GX, GZ, IZ: Integer; P: TPlane; V1, V2, V3: TVec3;
  HW, HH: Integer; T: TT;
begin
  IX := dep_004A6AA0(X);
  IZ := dep_004A6AA0(Z);
  HW := FD4 div 2;
  HH := FD8 div 2;
  if -HW > X then begin
    if -HH > Z then begin
      T := FE8.FA8;
      GX := IX + HW + T.F8;
      GZ := HH + IZ + T.F4;
    end else if HH < Z then begin
      T := FE8.FBC;
      GX := IX + HW + T.F8;
      GZ := IZ - HH;
    end else begin
      T := FE8.FB4;
      GX := IX + HW + T.F8;
      GZ := HH + IZ;
    end;
  end else if HW < X then begin
    if -HH > Z then begin
      T := FE8.FB0;
      GX := IX - HW;
      GZ := HH + IZ + T.F4;
    end else if HH < Z then begin
      T := FE8.FC4;
      GX := IX - HW;
      GZ := IZ - HH;
    end else begin
      T := FE8.FB8;
      GX := IX - HW;
      GZ := HH + IZ;
    end;
  end else begin
    if -HH > Z then begin
      T := FE8.FAC;
      GX := IX + HW;
      GZ := HH + IZ + T.F4;
    end else if HH < Z then begin
      T := FE8.FC0;
      GX := IX + HW;
      GZ := IZ - HH;
    end;
  end;
  if T <> nil then begin
    if GX = -1 then GX := 0;
    if GZ = -1 then GZ := 0;
    V1 := dep_004A2188(IZ + 1, T.dep_0059B8FC(GZ + 1, GX), IX + 1);
    V2 := dep_004A2188(IZ, T.dep_0059B8FC(GZ, GX + 1), IX);
    if FD8 + Z - IZ + 1 - (FD4 + X - IX) > 1 then
      V3 := dep_004A2188(IZ + 1, T.dep_0059B8FC(GZ + 1, GX + 1), IX)
    else
      V3 := dep_004A2188(IZ, T.dep_0059B8FC(GZ, GX), IX + 1);
    dep_004A5784(V1, V2, V3, P);
    Result := -(IZ * P.A + IX * P.C + P.D) / P.B;
  end else
    Result := 0;
end;
end.
