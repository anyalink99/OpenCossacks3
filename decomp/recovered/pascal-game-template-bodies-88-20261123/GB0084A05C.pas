unit GB0084A05C;
interface
type
TX = class(TObject)
  F4: Integer;
  F8: Integer;
  FC: Integer;
  F10: Byte;
  Pad: array[0..$18-$11-1] of Byte;
  F18: Double;
  function dep_0084A130(I, J: Integer): Integer;
  procedure dep_0084A150(I, J: Integer; V: Integer);
  procedure dep_0084A1C8(A, B: Integer);
  procedure dep_0084A20C(A: Double);
  procedure sub_0084A05C(P: TX);
end;
implementation
function TX.dep_0084A130(I, J: Integer): Integer; begin Result := 0; end;
procedure TX.dep_0084A150(I, J: Integer; V: Integer); begin end;
procedure TX.dep_0084A1C8(A, B: Integer); begin end;
procedure TX.dep_0084A20C(A: Double); begin end;
procedure TX.sub_0084A05C(P: TX);
var I, J: Integer;
begin
  if P <> nil then
  begin
    F10 := P.F10;
    dep_0084A1C8(P.FC, P.F8);
    for I := 0 to FC - 1 do
      for J := 0 to F8 - 1 do
        dep_0084A150(I, J, P.dep_0084A130(I, J));
    dep_0084A20C(P.F18);
  end;
end;
end.
