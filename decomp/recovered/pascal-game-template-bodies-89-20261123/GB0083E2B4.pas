unit GB0083E2B4;
interface
type
TBArr = array[0..0] of Byte;
PBArr = ^TBArr;
TX = class(TObject)
  Pad0: array[0..$18-5] of Byte;
  F18: PBArr;
  function dep_0083E2E0: Integer;
  procedure dep_0083E2EC(N: Integer);
  procedure sub_0083E2B4(I: Integer; B: Byte);
end;
implementation
function TX.dep_0083E2E0: Integer; begin Result := 0; end;
procedure TX.dep_0083E2EC(N: Integer); begin end;
procedure TX.sub_0083E2B4(I: Integer; B: Byte);
begin
  if I >= 0 then begin
    if I >= dep_0083E2E0 then dep_0083E2EC(I + 1);
    F18^[I] := B;
  end;
end;
end.
