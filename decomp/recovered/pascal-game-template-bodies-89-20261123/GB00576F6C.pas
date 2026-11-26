unit GB00576F6C;
//SYM TX.sub_00576F6C
interface
type
TX = class(TObject)
  F4: Integer;
  F8: Integer;
  FC: Integer;
  F10: Integer;
  procedure sub_00576F6C(P: Integer);
end;
function dep_00576C90(A, B, C: Integer): Boolean;
implementation
function dep_00576C90(A, B, C: Integer): Boolean; begin Result := False; end;
procedure TX.sub_00576F6C(P: Integer);
begin
  F10 := P;
  if not dep_00576C90(P, 0, F8 - 1) then F10 := -1;
end;
end.
