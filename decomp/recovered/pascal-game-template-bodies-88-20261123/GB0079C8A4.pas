unit GB0079C8A4;
interface
type
TE = class(TObject)
  Pad: array[0..$108-4-1] of Byte;
  F108: Integer;
end;
TL = class(TObject)
  function dep_0079AF38(I: Integer): TE;
  procedure dep_0079AF04(A, B: Integer);
end;
TX = class(TObject)
  Pad: array[0..$34-4-1] of Byte;
  F34: TL;
  procedure sub_0079C8A4(A, B: Integer);
end;
implementation
function TL.dep_0079AF38(I: Integer): TE; begin Result := nil; end;
procedure TL.dep_0079AF04(A, B: Integer); begin end;
procedure TX.sub_0079C8A4(A, B: Integer);
var I, J, N: Integer;
begin
  I := A;
  while I < B do
  begin
    for J := I to B do
      if F34.dep_0079AF38(J).F108 <> F34.dep_0079AF38(I).F108 then Break;
    N := J - I;
    for J := 0 to N div 2 - 1 do
      F34.dep_0079AF04(I + J, N + I - 1 - J);
    I := I + N;
  end;
end;
end.
