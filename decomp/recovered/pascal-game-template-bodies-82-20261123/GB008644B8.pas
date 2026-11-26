unit GB008644B8;
interface
type
TL = class(TObject)
  function dep_00865328: Integer;
  procedure dep_0086581C(I: Integer);
  procedure dep_00865534(A, B: Integer);
end;
TX = class(TObject)
  Pad0: array[0..$18-5] of Byte;
  F18: TL;
  procedure sub_008644B8(N: Integer);
end;
implementation
function TL.dep_00865328: Integer; begin Result := 0; end;
procedure TL.dep_0086581C(I: Integer); begin end;
procedure TL.dep_00865534(A, B: Integer); begin end;
procedure TX.sub_008644B8(N: Integer);
begin
  N := N; N := N;
  if N < F18.dep_00865328 then
    while N < F18.dep_00865328 do
      with F18 do dep_0086581C(dep_00865328 - 1)
  else
    while N > F18.dep_00865328 do
      F18.dep_00865534(0, 0);
end;
end.
