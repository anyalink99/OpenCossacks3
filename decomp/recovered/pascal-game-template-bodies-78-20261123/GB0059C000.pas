unit GB0059C000;
interface
type
TX = class(TObject)
  F4: Integer;
  F8: Integer;
  function dep_0059B780(A, B: Integer): Boolean;
  procedure dep_0059B934(A, B: Integer; S: Single);
  procedure dep_0059BD88(A, B: Integer; F: Boolean; R: Byte);
  procedure sub_0059C000(X, Y: Integer; F: Boolean; R: Byte; S: Single);
end;
function dep_004A698C(S: Single): Integer;
implementation
function TX.dep_0059B780(A, B: Integer): Boolean; begin end;
procedure TX.dep_0059B934(A, B: Integer; S: Single); begin end;
procedure TX.dep_0059BD88(A, B: Integer; F: Boolean; R: Byte); begin end;
function dep_004A698C(S: Single): Integer; begin end;
procedure TX.sub_0059C000(X, Y: Integer; F: Boolean; R: Byte; S: Single);
var
  I, PX, PY, J, K: Integer;
begin
  Randomize;
  for I := X - R to X + R do
    for J := Y - R to Y + R do
      if dep_0059B780(I, J) then
      begin
        PX := F4 div 2 + I;
        PY := F8 div 2 + J;
        if not F then
          dep_0059B934(PX, PY, (Random - 0.5) * S)
        else if Sqr(R) + 0.001 >= Sqr(X - I) + Sqr(Y - J) then
          dep_0059B934(PX, PY, (Random - 0.5) * S);
      end;
  for K := 0 to dep_004A698C(S * 0.25) do
  begin
    dep_0059BD88(X, Y, F, R);
    dep_0059BD88(X, Y, F, R);
  end;
end;
end.
