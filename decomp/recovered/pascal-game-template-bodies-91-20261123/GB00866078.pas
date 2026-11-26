unit GB00866078;
interface
type
TR = record A, B, C: Integer; end;
PRA = ^TRA;
TRA = array[0..0] of TR;
TY = class(TObject)
  procedure dep_008971C4(A, B: Integer);
end;
TX = class(TObject)
  F4: PRA;
  function dep_00865328: Integer;
  procedure sub_00866078(L: TY);
end;
implementation
procedure TY.dep_008971C4(A, B: Integer); begin end;
function TX.dep_00865328: Integer; begin Result := 0; end;
procedure TX.sub_00866078(L: TY);
var I: Integer;
begin
  if L <> nil then
    for I := 0 to dep_00865328 - 1 do
      L.dep_008971C4(F4^[I].A, F4^[I].B);
end;
end.
