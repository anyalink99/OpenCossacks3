unit GB0084C254;
interface
type
TVec = record X, Y, Z: Single; end;
TObj = class(TObject) F4, F8: Integer; end;
procedure Outer;
function dep_004A2144(X, Y, Z: Single): TVec;
function dep_004A2504(const A, B: TVec): TVec;
function dep_004A2338(const A, B: TVec): TVec;
function dep_004A31FC(const V: TVec): Extended;
procedure dep_004A328C(var V: TVec);
function dep_004A368C(const V: TVec; S: Single): TVec;
function dep_004A6AD4(S: Single): Integer;
function dep_004A6AF8(S: Single): Integer;
function dep_004A6E64(V, Lo, Hi: Single): Single;
function dep_005103E0(const A, B: TVec): Single;
implementation
function dep_004A2144(X, Y, Z: Single): TVec; begin Result.X := X; end;
function dep_004A2504(const A, B: TVec): TVec; begin Result := A; end;
function dep_004A2338(const A, B: TVec): TVec; begin Result := A; end;
function dep_004A31FC(const V: TVec): Extended; begin Result := 0; end;
procedure dep_004A328C(var V: TVec); begin end;
function dep_004A368C(const V: TVec; S: Single): TVec; begin Result := V; end;
function dep_004A6AD4(S: Single): Integer; begin Result := 0; end;
function dep_004A6AF8(S: Single): Integer; begin Result := 0; end;
function dep_004A6E64(V, Lo, Hi: Single): Single; begin Result := V; end;
function dep_005103E0(const A, B: TVec): Single; begin Result := 0; end;
procedure Outer;
var O: TObj; V1, V2: TVec;

  function sub_0084C254(A, B, C: Single): TVec;
  var X, Y, T, K, FX, FY, S, D2, D1: Single; Dir, P, R: TVec;
  begin
    X := (A - O.F4 / 2) / 2;
    Y := (B - O.F8 / 2) / 2;
    P := dep_004A2144(X, 0, Y);
    Dir := dep_004A2504(P, V1);
    Dir.Y := 0;
    if dep_004A31FC(Dir) > 1E-6 then
    begin
      FX := A - dep_004A6AD4(A);
      FY := B - dep_004A6AD4(B);
      K := 1;
      if FX > 0 then
        if C * Dir.X < 0 then
          K := FX
        else
          K := 1 - FX;
      if FY > 0 then
        if C * Dir.Z < 0 then
          K := FY
        else
          K := 1 - FY;
      S := dep_004A6AF8(C) * K / 4;
      if Abs(C) > K / 2 then
        C := S;
      D1 := dep_005103E0(V1, V2);
      D2 := dep_005103E0(V1, P);
      dep_004A328C(Dir);
      T := C + D2;
      T := dep_004A6E64(T, 0, D1);
      R := dep_004A2338(V1, dep_004A368C(Dir, T));
      if C <> S then
      begin
        X := 2 * R.X;
        Y := 2 * R.Z;
        if ((FX = 0) and (Abs(X - dep_004A6AD4(X)) = 0)) or ((FY = 0) and (Abs(Y - dep_004A6AD4(Y)) = 0)) then
        begin
          T := S + D2;
          T := dep_004A6E64(T, 0, D1);
          R := dep_004A2338(V1, dep_004A368C(Dir, T));
        end;
      end;
      Result := R;
    end
    else
      Result := V1;
  end;

begin
  O := nil;
  V1 := sub_0084C254(0, 0, 0);
  V2 := V1;
end;

end.
