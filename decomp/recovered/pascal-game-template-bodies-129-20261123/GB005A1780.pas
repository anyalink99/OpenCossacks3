unit GB005A1780;
interface
type
  TVec4 = record X, Y, Z, W: Single; end;
procedure Outer(S20, S1C, S18, S14, S10, SC, S8: Single);
function dep_004A2B6C(A, B, C: Single): Single;
function dep_004A64E4(A: Single): Single;
implementation
function dep_004A2B6C(A, B, C: Single): Single; begin Result := 0; end;
function dep_004A64E4(A: Single): Single; begin Result := 0; end;
procedure Outer(S20, S1C, S18, S14, S10, SC, S8: Single);
var
  W2, W4: Word;
  W20: Word absolute S20;
  W1C: Word absolute S1C;
  W18: Word absolute S18;
  W14: Word absolute S14;
  function sub_005A1780(H, M, S: Word): TVec4;
  var
    T0, T1, T2, T, Off: Single;
  begin
    T1 := W2 * 3600 + W4 * 60 + W20;
    T2 := W1C * 3600 + W18 * 60 + W14;
    T0 := H * 3600 + M * 60 + S;
    Off := 0;
    if T1 > T2 then
    begin
      T := T1;
      T1 := T2;
      T2 := T;
      Off := Pi;
    end;
    if T0 > T1 then
      T := (T0 - T1) / (T2 - T1)
    else
    begin
      T2 := T2 - T1;
      T0 := 86400 - (T1 - T0);
      T := (T0 - T2) / (86400 - T2) + 1 - 1 / 24;
    end;
    T := dep_004A2B6C(0, Pi, T);
    Result.X := Cos(dep_004A64E4(SC)) * Cos(T + Off);
    Result.Y := Cos(dep_004A64E4(SC)) * Sin(T + Off);
    Result.Z := Sin(dep_004A64E4(SC)) * Sin(T) + S10;
    Result.W := 1;
  end;
begin
  W2 := 0; W4 := 0;
  sub_005A1780(0, 0, 0);
end;
end.
