unit GB0059BD88;
interface
type
TX = class(TObject)
  function dep_0059B780(X, Y: Integer): Boolean;
  procedure sub_0059BD88(X, Y: Integer; B: Boolean; R: Byte);
end;
implementation
function TX.dep_0059B780(X, Y: Integer): Boolean; begin Result := False; end;
procedure TX.sub_0059BD88(X, Y: Integer; B: Boolean; R: Byte);
var SA: Pointer absolute Self; I, J: Integer;
  procedure dep_0059BC90(I, J: Integer);
  begin
    X := I;
  end;
begin
  for I := X - R to X + R do
    for J := Y - R to Y + R do
      if dep_0059B780(I, J) then
        if not B then
          dep_0059BC90(I, J)
        else if Sqr(R) + 0.001 >= Sqr(X - I) + Sqr(Y - J) then
          dep_0059BC90(I, J);
end;
end.
