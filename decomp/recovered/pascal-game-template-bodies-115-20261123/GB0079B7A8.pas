unit GB0079B7A8;
{$G+}
interface
uses GC0079B7A8;
type
TItem = class(TObject)
  Pad0: array[0..$64-5] of Byte;
  F64, F70: TVec3;
  Pad1: array[0..$DC-$7C-1] of Byte;
  FDC: Single;
  Pad2: array[0..$108-$E0-1] of Byte;
  F108: Integer;
end;
TL = class(TObject)
  function dep_0079AF38(I: Integer): TItem;
  procedure dep_0079AF04(I, J: Integer);
end;
TV = class(TObject)
  Pad0: array[0..$28-5] of Byte;
  F28: TVec3;
  F34: TL;
  procedure sub_0079B7A8(A, B: Integer; const P: TVec3);
end;
procedure dep_004A23F8(var N: TVec3; const V: TVec3);
function dep_004A31FC(const V: TVec3): Extended;
procedure dep_004A328C(var V: TVec3);
function dep_004A3C30(const V: TVec3; A: Single): TVec3;
function dep_0050E688(const A, B, C: TVec3): TVec3;
function dep_004A2504(const A, B: TVec3): TVec3;
function dep_004A29D0(const A, B: TVec3): Single;
function dep_004A64E4(S: Single): Extended;
function dep_004A3528(const A, B: TVec3): Single;
implementation
function TL.dep_0079AF38(I: Integer): TItem; begin Result := nil; end;
procedure TL.dep_0079AF04(I, J: Integer); begin end;
procedure dep_004A23F8(var N: TVec3; const V: TVec3); begin end;
function dep_004A31FC(const V: TVec3): Extended; begin Result := 0; end;
procedure dep_004A328C(var V: TVec3); begin end;
function dep_004A3C30(const V: TVec3; A: Single): TVec3; begin end;
function dep_0050E688(const A, B, C: TVec3): TVec3; begin end;
function dep_004A2504(const A, B: TVec3): TVec3; begin end;
function dep_004A29D0(const A, B: TVec3): Single; begin Result := 0; end;
function dep_004A64E4(S: Single): Extended; begin Result := 0; end;
function dep_004A3528(const A, B: TVec3): Single; begin Result := 0; end;
procedure TV.sub_0079B7A8(A, B: Integer; const P: TVec3);
var Mid: Integer; V20, V2C, N, Q, V50: TVec3; X: TItem; I, J: Integer; AA: Integer absolute A; BA: Integer absolute B; SA: Pointer absolute Self; H: Integer;
begin
  if A < B then
  begin
    N := dep_008F4A98;
    for I := A to B do
    begin
      dep_004A23F8(N, F34.dep_0079AF38(I).F70);
      F34.dep_0079AF38(I).F108 := -1;
    end;
    if dep_004A31FC(N) > 1E-6 then dep_004A328C(N)
    else N := dep_008F4A68;
    Q := dep_004A3C30(N, -Pi / 2);
    for I := A to B do
    begin
      X := F34.dep_0079AF38(I);
      V20 := dep_0050E688(X.F64, F28, Q);
      X.FDC := dep_004A29D0(dep_004A2504(V20, F28), Q);
    end;
    for I := A to B - 1 do
      for J := I + 1 to B do
        if F34.dep_0079AF38(I).FDC < F34.dep_0079AF38(J).FDC then F34.dep_0079AF04(I, J);
    Mid := (B + A) div 2;
    for I := A to B do
    begin
      X := F34.dep_0079AF38(I);
      V20 := dep_0050E688(X.F64, F28, N);
      X.FDC := dep_004A29D0(dep_004A2504(V20, F28), N);
    end;
    for I := A to B - 1 do
      for J := I + 1 to B do
        if (F34.dep_0079AF38(I).FDC < F34.dep_0079AF38(J).FDC) and (((I - Mid) * (J - Mid) > 0) or (J = Mid)) then
          F34.dep_0079AF04(I, J);
    F34.dep_0079AF38(A).F108 := 0;
    for I := A + 1 to Mid do
    begin
      V2C := dep_004A2504(F34.dep_0079AF38(I).F64, F34.dep_0079AF38(I - 1).F64);
      if Cos(dep_004A64E4(85)) > Abs(dep_004A3528(V2C, F34.dep_0079AF38(I).F70)) then
        F34.dep_0079AF38(I).F108 := F34.dep_0079AF38(I - 1).F108
      else
        F34.dep_0079AF38(I).F108 := F34.dep_0079AF38(I - 1).F108 + 1;
    end;
    F34.dep_0079AF38(Mid + 1).F108 := 0;
    for I := Mid + 2 to B do
    begin
      V2C := dep_004A2504(F34.dep_0079AF38(I).F64, F34.dep_0079AF38(I - 1).F64);
      if Cos(dep_004A64E4(85)) > Abs(dep_004A3528(V2C, F34.dep_0079AF38(I).F70)) then
        F34.dep_0079AF38(I).F108 := F34.dep_0079AF38(I - 1).F108
      else
        F34.dep_0079AF38(I).F108 := F34.dep_0079AF38(I - 1).F108 + 1;
    end;
    for I := A to B do
    begin
      X := F34.dep_0079AF38(I);
      V20 := dep_0050E688(X.F64, F28, P);
      X.FDC := dep_004A29D0(dep_004A2504(V20, F28), P);
    end;
    for I := A to B - 1 do
      for J := I + 1 to B do
        if (((I - Mid) * (J - Mid) > 0) or (J = Mid)) and (F34.dep_0079AF38(I).F108 = F34.dep_0079AF38(J).F108)
          and (F34.dep_0079AF38(I).FDC > F34.dep_0079AF38(J).FDC) then
          F34.dep_0079AF04(I, J);
    if dep_004A29D0(Q, P) > 0 then
    begin
      H := (B - A) div 2;
      for I := A to H + A do F34.dep_0079AF04(I, B + A - I);
      H := (B - Mid - 1) div 2;
      for I := Mid + 1 to H + (Mid + 1) do F34.dep_0079AF04(I, B + Mid + 1 - I);
      H := (Mid - A) div 2;
      for I := A to H + A do F34.dep_0079AF04(I, A + Mid - I);
    end;
  end;
end;
end.
