unit GB0055DCAC;
interface
type
TVec3 = record X, Y, Z: Single; end;
TVec4 = record X, Y, Z, W: Single; end;
TH = class(TObject)
  Pad: array[0..$18-4-1] of Byte;
  F18: TVec3;
end;
T50 = class(TObject)
  Pad: array[0..$11C-4-1] of Byte;
  F11C: TH;
end;
TO1 = class(TObject)
  Pad: array[0..$C0-4-1] of Byte;
  FC0: TH; FC4: TH;
  procedure dep_004CA428(var M: TVec4);
end;
TP = class(TObject)
  Pad: array[0..$50-4-1] of Byte;
  F50: T50;
  function dep_004D0890: TO1;
end;
PTP = ^TP;
T8 = class(TObject)
  Pad: array[0..$70-4-1] of Byte;
  F70: Byte;
end;
TX = class(TObject)
  F4: Integer; F8: T8;
  Pad: array[0..$30-$C-1] of Byte;
  F30: TVec3;
  Pad1: array[0..$40-$3C-1] of Byte;
  F40: TVec3;
  Pad2: array[0..$5C-$4C-1] of Byte;
  F5C: TVec3;
  Pad3: array[0..$6C-$68-1] of Byte;
  F6C: TVec3;
  function sub_0055DCAC(var P: TP; D1, D2: Single): Boolean;
end;
function dep_004A257C(const A, B: TVec3): TVec4;
function dep_004A2504(const A, B: TVec3): TVec3;
function dep_004A3224(const V: TVec4): Single;
function dep_004A31FC(const V: TVec3): Single;
procedure dep_004A21A0(var D: TVec3; const S: TVec4);
implementation
procedure TO1.dep_004CA428(var M: TVec4); begin end;
function TP.dep_004D0890: TO1; begin Result := nil; end;
function dep_004A257C(const A, B: TVec3): TVec4; begin end;
function dep_004A2504(const A, B: TVec3): TVec3; begin end;
function dep_004A3224(const V: TVec4): Single; begin Result := 0; end;
function dep_004A31FC(const V: TVec3): Single; begin Result := 0; end;
procedure dep_004A21A0(var D: TVec3; const S: TVec4); begin end;
function TX.sub_0055DCAC(var P: TP; D1, D2: Single): Boolean;
var RA: Boolean absolute Result; V: TVec4; W: TVec3; U: TVec3; M: TVec4; O: TO1;
begin
  if (F8.F70 = 2) or (F8.F70 = 0) then
  begin
    Result := True;
    Exit;
  end;
  Result := False;
  V := dep_004A257C(F30, P.F50.F11C.F18);
  if dep_004A3224(V) > D1 then Exit;
  O := P.dep_004D0890;
  if O <> nil then
  begin
    O.dep_004CA428(M);
    dep_004A21A0(U, M);
    W := dep_004A2504(F40, U);
    if dep_004A31FC(W) > D2 then Exit;
    V := dep_004A257C(F5C, O.FC0.F18);
    if dep_004A3224(V) > D1 then Exit;
    V := dep_004A257C(F6C, O.FC4.F18);
    if dep_004A3224(V) > D1 then Exit;
  end;
  Result := True;
end;
end.
