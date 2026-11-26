unit GB0055D85C;
interface
type
TVec3 = array[0..2] of Single;
TVec4 = array[0..3] of Single;
PVec3 = ^TVec3;
TMatrix = array[0..3] of TVec4;
TV3Arr = array[0..100000] of TVec3;
PV3Arr = ^TV3Arr;
TBuf = class(TObject)
  Pad0: array[0..$24-4-1] of Byte;
  F24: PV3Arr;
end;
TOwn = class(TObject)
  Pad0: array[0..$70-4-1] of Byte;
  F70: Byte;
end;
TX = class(TObject)
  F4: Integer;
  F8: TOwn;
  Pad0: array[0..$7C-$C-1] of Byte;
  F7C: TBuf;
  F80: TBuf;
  F84: TBuf;
  Pad1: array[0..$C0-$88-1] of Byte;
  FC0: TVec4;
  FD0: TVec4;
  FE0: TVec4;
  FF0: TVec4;
  F100: TVec3;
  procedure sub_0055D85C(P: TObject; const M: TMatrix; I: Integer);
end;
var dep_008F6308: Single;
var dep_008F630C: Single;
var dep_008F6310: Single;
var dep_008F6314: Single;
function dep_004A3224(const V: TVec4): Single;
function dep_004A6C5C(A, B, C: Single): Single;
function dep_004A2968(const V: TVec4; const M: TVec4; S: Single): TVec4;
implementation
function dep_004A3224(const V: TVec4): Single; begin Result := 0; end;
function dep_004A6C5C(A, B, C: Single): Single; begin Result := 0; end;
function dep_004A2968(const V: TVec4; const M: TVec4; S: Single): TVec4; begin end;
procedure TX.sub_0055D85C(P: TObject; const M: TMatrix; I: Integer);
var S: Single; T: TVec3; R: TVec4; V: TVec4; J: Integer;
begin
  V := M[3];
  S := dep_004A6C5C(dep_004A3224(M[0]), dep_004A3224(M[1]), dep_004A3224(M[2]));
  J := I * 4;
  T[0] := dep_008F6310; T[1] := dep_008F6314; T[2] := 0;
  F80.F24^[J] := T;
  R := dep_004A2968(V, FC0, S);
  F7C.F24^[J] := PVec3(@R)^;
  T[0] := dep_008F6308; T[1] := dep_008F6314; T[2] := 0;
  F80.F24^[J + 1] := T;
  R := dep_004A2968(V, FD0, S);
  F7C.F24^[J + 1] := PVec3(@R)^;
  T[0] := dep_008F6308; T[1] := dep_008F630C; T[2] := 0;
  F80.F24^[J + 2] := T;
  R := dep_004A2968(V, FE0, S);
  F7C.F24^[J + 2] := PVec3(@R)^;
  T[0] := dep_008F6310; T[1] := dep_008F630C; T[2] := 0;
  F80.F24^[J + 3] := T;
  R := dep_004A2968(V, FF0, S);
  F7C.F24^[J + 3] := PVec3(@R)^;
  if F8.F70 = 2 then begin
    F84.F24^[J] := F100;
    F84.F24^[J + 1] := F100;
    F84.F24^[J + 2] := F100;
    F84.F24^[J + 3] := F100;
  end;
end;
end.
