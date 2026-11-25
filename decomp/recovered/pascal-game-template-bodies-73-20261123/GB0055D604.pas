unit GB0055D604;
interface
type
TVec3 = record X, Y, Z: Single; end;
TVec4 = record X, Y, Z, W: Single; end;
PVec3 = ^TVec3;
TMat = record M: array[0..15] of Single; end;
TArr = array[0..$FFFFFF] of TVec3;
PArr = ^TArr;
TBuf = class(TObject)
  Pad0: array[0..$24-5] of Byte;
  F24: PArr;
end;
TOwn = class(TObject)
  Pad0: array[0..$70-5] of Byte;
  F70: Byte;
end;
TV = class(TObject)
  F4: Integer;
  F8: TOwn;
  Pad0: array[0..$7C-$C-1] of Byte;
  F7C, F80, F84: TBuf;
  Pad1: array[0..$C0-$88-1] of Byte;
  FC0, FD0, FE0, FF0: TVec4;
  F100: TVec3;
  procedure sub_0055D604(const A: TMat; U: Integer; S: Single; I: Integer);
end;
var
  dep_008F62F8, dep_008F62FC, dep_008F6300, dep_008F6304: Single;
function dep_004A2968(const A: TMat; const V: TVec4; S: Single): TVec4;
implementation
function dep_004A2968(const A: TMat; const V: TVec4; S: Single): TVec4; begin end;
procedure TV.sub_0055D604(const A: TMat; U: Integer; S: Single; I: Integer);
var K: Integer; T: TVec4; V: TVec3;
begin
  K := I * 4;
  V.X := dep_008F6300; V.Y := dep_008F6304; V.Z := 0;
  F80.F24^[K] := V;
  T := dep_004A2968(A, FC0, S);
  F7C.F24^[K] := PVec3(@T)^;
  V.X := dep_008F62F8; V.Y := dep_008F6304; V.Z := 0;
  F80.F24^[K + 1] := V;
  T := dep_004A2968(A, FD0, S);
  F7C.F24^[K + 1] := PVec3(@T)^;
  V.X := dep_008F62F8; V.Y := dep_008F62FC; V.Z := 0;
  F80.F24^[K + 2] := V;
  T := dep_004A2968(A, FE0, S);
  F7C.F24^[K + 2] := PVec3(@T)^;
  V.X := dep_008F6300; V.Y := dep_008F62FC; V.Z := 0;
  F80.F24^[K + 3] := V;
  T := dep_004A2968(A, FF0, S);
  F7C.F24^[K + 3] := PVec3(@T)^;
  if F8.F70 = 2 then begin
    F84.F24^[K] := F100;
    F84.F24^[K + 1] := F100;
    F84.F24^[K + 2] := F100;
    F84.F24^[K + 3] := F100;
  end;
end;
end.
