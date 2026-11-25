unit GB0082F8D0;
interface
type
TX = class(TObject)
  F4: Integer;
  F8: Integer;
  function dep_0082EDCC(X, Y: Integer): Single;
  function dep_0082EB00(X, Y: Integer): Boolean;
  procedure dep_0082EE04(X, Y: Integer; V: Single);
  procedure dep_008308E8(X, Y: Integer);
  procedure sub_0082F8D0(X, Y: Integer; A: Boolean; R: Byte; Brush: Boolean);
end;
var dep_008FCCD0: ^Single;
implementation
function TX.dep_0082EDCC(X, Y: Integer): Single; begin end;
function TX.dep_0082EB00(X, Y: Integer): Boolean; begin end;
procedure TX.dep_0082EE04(X, Y: Integer; V: Single); begin end;
procedure TX.dep_008308E8(X, Y: Integer); begin end;
procedure TX.sub_0082F8D0(X, Y: Integer; A: Boolean; R: Byte; Brush: Boolean);
var
  I, PX, PY: Integer;
  J: Integer;
begin
  if not Brush then
  begin
    if (F4 div 2 + X > -1) and (F4 div 2 + X < F4 + 1) and
       (F8 div 2 + Y > -1) and (F8 div 2 + Y < F8 + 1) then
      dep_008FCCD0^ := dep_0082EDCC(X + F4 div 2, Y + F8 div 2);
  end
  else
  begin
    for I := X - R to X + R do
      for J := Y - R to Y + R do
        if dep_0082EB00(I, J) then
        begin
          PX := F4 div 2 + I;
          PY := F8 div 2 + J;
          if not A then
            dep_0082EE04(PX, PY, dep_008FCCD0^)
          else if Sqr(R) + 0.001 >= Sqr(X - I) + Sqr(Y - J) then
            dep_0082EE04(PX, PY, dep_008FCCD0^);
        end;
    Inc(R);
    for I := X - R to X + R do
      for J := Y - R to Y + R do
        dep_008308E8(F4 div 2 + I, -J + F8 div 2);
  end;
end;
end.
