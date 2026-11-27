unit GB00878740;
interface
type
TVec3 = record X, Y, Z: Single; end;
PVec3 = ^TVec3;
TGL2f = procedure(S, T: Single); stdcall;
PGL2f = ^TGL2f;
TQ = class(TObject) procedure dep_0088F970; end;
TP = class(TObject)
  Pad0: array[0..$64-5] of Byte;
  F64: TQ;
end;
TS = class(TObject)
  Pad0: array[0..$A9-5] of Byte;
  FA9: Boolean;
  Pad1: array[0..$B0-$AA-1] of Byte;
  FB0: Single;
  FB4: Integer;
  FB8: Integer;
  FBC: ShortInt;
  FBD: ShortInt;
  FBE: SmallInt;
  FC0: SmallInt;
  FC2: Byte;
  FC3: Byte;
  procedure sub_00878740(P: TP);
end;
var
  dep_008FBB5C: ^Integer;
  dep_008FC6BC: PVec3;
function dep_004A64E4(A: Single): Extended;
procedure dep_004A6624(const Theta: Extended; var S, C: Extended);
procedure dep_004AFDCC; stdcall;
procedure dep_004AFDEC(X, Y, Z: Single); stdcall;
procedure dep_004AFC6C(M: Cardinal); stdcall;
procedure dep_004AFD8C(X, Y, Z: Single); stdcall;
procedure dep_004AFE94(X, Y, Z: Single); stdcall;
procedure dep_004AFD94(V: Pointer); stdcall;
procedure dep_004AFE9C(V: Pointer); stdcall;
procedure dep_004AFCD4; stdcall;
procedure dep_004AFDBC; stdcall;
function dep_004A39D0(const A, B: TVec3): TVec3;
procedure dep_004A359C(var V: TVec3);
function dep_004A3564(const V: TVec3): TVec3;
function dep_004A22F4(X, Y, Z: Single): TVec3;
function dep_004A2144(X, Y, Z: Single): TVec3;
implementation
procedure TQ.dep_0088F970; begin end;
function dep_004A64E4(A: Single): Extended; begin Result := 0; end;
procedure dep_004A6624(const Theta: Extended; var S, C: Extended); begin end;
procedure dep_004AFDCC; stdcall; begin end;
procedure dep_004AFDEC(X, Y, Z: Single); stdcall; begin end;
procedure dep_004AFC6C(M: Cardinal); stdcall; begin end;
procedure dep_004AFD8C(X, Y, Z: Single); stdcall; begin end;
procedure dep_004AFE94(X, Y, Z: Single); stdcall; begin end;
procedure dep_004AFD94(V: Pointer); stdcall; begin end;
procedure dep_004AFE9C(V: Pointer); stdcall; begin end;
procedure dep_004AFCD4; stdcall; begin end;
procedure dep_004AFDBC; stdcall; begin end;
function dep_004A39D0(const A, B: TVec3): TVec3; begin end;
procedure dep_004A359C(var V: TVec3); begin end;
function dep_004A3564(const V: TVec3): TVec3; begin end;
function dep_004A22F4(X, Y, Z: Single): TVec3; begin end;
function dep_004A2144(X, Y, Z: Single): TVec3; begin end;
procedure TS.sub_00878740(P: TP);
var
  A1, A2, A3, A4, X48, X58, S1, C1, S2, C2, S3, C3, T1, T2, T3: Extended;
  F1, F2, F3, F4, F5: Single;
  J: Integer;
  V1, V2, V3: TVec3;
  Flip: Boolean;
  I, K: Integer;
begin
  Flip := FA9 = False;
  if Flip then P.F64.dep_0088F970;
  A1 := dep_004A64E4(FBC);
  A2 := dep_004A64E4(FBD);
  A3 := dep_004A64E4(FBE);
  A4 := dep_004A64E4(FC0);
  X58 := (A4 - A3) / FB4;
  X48 := (A1 - A2) / FB8;
  dep_004AFDCC;
  dep_004AFDEC(FB0, FB0, FB0);
  if (FBC < 90) and (FC2 in [1, 2]) then
  begin
    dep_004AFC6C(6);
    dep_004A6624(A1, S1, C1);
    TGL2f(dep_008FBB5C^ + 0)(0.5, 0.5);
    if Flip then dep_004AFD8C(0, -1, 0) else dep_004AFD8C(0, 1, 0);
    if FC2 = 1 then dep_004AFE94(0, 0, 0)
    else
    begin
      dep_004AFE94(0, S1, 0);
      V3 := dep_008FC6BC^;
      if Flip then V3.Y := -V3.Y;
    end;
    V1.Y := S1;
    T3 := A3;
    for K := 0 to FB4 do
    begin
      dep_004A6624(T3, S3, C3);
      V1.X := C1 * S3;
      V1.Z := C1 * C3;
      if FC2 = 1 then
      begin
        V3 := dep_004A39D0(dep_008FC6BC^, V1);
        if Flip then dep_004A359C(V3);
      end;
      TGL2f(dep_008FBB5C^ + 0)(S3 * 0.5 + 0.5, C3 * 0.5 + 0.5);
      dep_004AFD94(@V3);
      dep_004AFE9C(@V1);
      T3 := T3 + X58;
    end;
    dep_004AFCD4;
  end;
  T1 := A1;
  T2 := T1 - X48;
  F2 := 1 / FB4;
  F3 := 1 / FB8;
  for J := 0 to FB8 - 1 do
  begin
    T3 := A3;
    dep_004A6624(T1, S1, C1);
    dep_004A6624(T2, S2, C2);
    V1.Y := S1;
    V2.Y := S2;
    F4 := 1 - J * F3;
    F5 := 1 - (J + 1) * F3;
    dep_004AFC6C(5);
    for I := 0 to FB4 do
    begin
      dep_004A6624(T3, S3, C3);
      V1.X := C1 * S3;
      V2.X := C2 * S3;
      V1.Z := C1 * C3;
      V2.Z := C2 * C3;
      F1 := I * F2;
      TGL2f(dep_008FBB5C^ + 0)(F1, F4);
      if Flip then
      begin
        V3 := dep_004A3564(V1);
        dep_004AFD94(@V3);
      end
      else dep_004AFD94(@V1);
      dep_004AFE9C(@V1);
      TGL2f(dep_008FBB5C^ + 0)(F1, F5);
      if Flip then
      begin
        V3 := dep_004A3564(V2);
        dep_004AFD94(@V3);
      end
      else dep_004AFD94(@V2);
      dep_004AFE9C(@V2);
      T3 := T3 + X58;
    end;
    dep_004AFCD4;
    T1 := T2;
    T2 := T2 - X48;
  end;
  if (FBD > -90) and (FC3 in [1, 2]) then
  begin
    dep_004AFC6C(6);
    dep_004A6624(A2, S1, C1);
    TGL2f(dep_008FBB5C^ + 0)(0.5, 0.5);
    if Flip then dep_004AFD8C(0, 1, 0) else dep_004AFD8C(0, -1, 0);
    if FC3 = 1 then dep_004AFE94(0, 0, 0)
    else
    begin
      dep_004AFE94(0, S1, 0);
      if Flip then V3 := dep_004A22F4(0, -1, 0)
      else V3 := dep_008FC6BC^;
    end;
    V1.Y := S1;
    T3 := A4;
    for K := 0 to FB4 do
    begin
      dep_004A6624(T3, S3, C3);
      V1.X := C1 * S3;
      V1.Z := C1 * C3;
      if FC2 = 1 then
      begin
        V3 := dep_004A39D0(dep_004A2144(0, -1, 0), V1);
        if Flip then dep_004A359C(V3);
      end;
      TGL2f(dep_008FBB5C^ + 0)(S3 * 0.5 + 0.5, C3 * 0.5 + 0.5);
      dep_004AFD94(@V3);
      dep_004AFE9C(@V1);
      T3 := T3 - X58;
    end;
    dep_004AFCD4;
  end;
  if Flip then P.F64.dep_0088F970;
  dep_004AFDBC;
end;
end.
