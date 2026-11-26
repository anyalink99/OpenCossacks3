unit GB005B77E4;
interface
type
{$A1}
TX = class(TObject)
  Pad: array[0..$1C-4-1] of Byte;
  F1C: Byte;
  function dep_005B72C0: Boolean;
  procedure dep_005B7F58(B, A: Integer);
  procedure dep_005B784C(B, A: Integer);
  procedure dep_005B7BE0(B, A: Integer);
  procedure sub_005B77E4(A, B: Integer);
end;
{$A8}
function dep_005B3DE8(B: Integer): Integer;
implementation
function TX.dep_005B72C0: Boolean; begin Result := False; end;
procedure TX.dep_005B7F58(B, A: Integer); begin end;
procedure TX.dep_005B784C(B, A: Integer); begin end;
procedure TX.dep_005B7BE0(B, A: Integer); begin end;
function dep_005B3DE8(B: Integer): Integer; begin Result := 0; end;
procedure TX.sub_005B77E4(A, B: Integer);
begin
  if dep_005B72C0 and (dep_005B3DE8(B) >= 400) and (dep_005B3DE8(B) <= 487) then
    dep_005B7F58(B, A);
  if F1C in [2..3] then
    dep_005B784C(B, A)
  else if F1C = 1 then
    dep_005B7BE0(B, A);
end;
end.
