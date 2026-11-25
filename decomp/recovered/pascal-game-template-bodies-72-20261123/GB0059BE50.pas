unit GB0059BE50;
interface
type
TV0059BE50 = class(TObject)
  F4: Integer;
  F8: Integer;
  function dep_0059B8FC(X, Y: Integer): Single;
  procedure dep_0059B934(X, Y: Integer; V: Single);
  function dep_0059B780(X, Y: Integer): Boolean;
  procedure sub_0059BE50(X, Y: Integer; Flag: Boolean; R: Byte; H: Single);
end;
function dep_004A64B8(const X: Extended): Extended;
function dep_004A6914(const X: Extended): Single;
function dep_0050FBE4(A, B: Integer; S1, S2: Single): Single;
implementation
function TV0059BE50.dep_0059B8FC(X, Y: Integer): Single; begin Result := 0; end;
procedure TV0059BE50.dep_0059B934(X, Y: Integer; V: Single); begin end;
function TV0059BE50.dep_0059B780(X, Y: Integer): Boolean; begin Result := False; end;
function dep_004A64B8(const X: Extended): Extended; begin Result := 0; end;
function dep_004A6914(const X: Extended): Single; begin Result := 0; end;
function dep_0050FBE4(A, B: Integer; S1, S2: Single): Single; begin Result := 0; end;
procedure TV0059BE50.sub_0059BE50(X, Y: Integer; Flag: Boolean; R: Byte; H: Single);
var S1, S2, D: Single; A, B: Integer; K, V: Single; I, J: Integer;
begin
  if R = 0 then
  begin
    V := dep_0059B8FC(F4 div 2 + X, F8 div 2 + Y) + H;
    dep_0059B934(F4 div 2 + X, F8 div 2 + Y, V);
  end
  else
  begin
    S1 := dep_004A6914(dep_004A64B8(25));
    S2 := S1;
    K := H / dep_0050FBE4(R, R, S1, S2);
    for I := X - R to X + R do
      for J := Y - R to Y + R do
        if dep_0059B780(I, J) then
        begin
          A := F4 div 2 + I;
          B := F8 div 2 + J;
          D := dep_0050FBE4(I - X, J - Y, S1, S2) * K;
          V := dep_0059B8FC(A, B) + H - D;
          if Flag or (Sqr(R) + 0.001 >= Sqr(X - I) + Sqr(Y - J)) then
            dep_0059B934(A, B, V);
        end;
  end;
end;
end.
