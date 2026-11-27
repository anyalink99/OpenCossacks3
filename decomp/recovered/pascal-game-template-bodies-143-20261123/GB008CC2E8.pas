unit GB008CC2E8;
interface
type
TX = class(TObject)
  function dep_008CB514: Boolean;
  function dep_008CB2E4(I: Integer): Boolean;
  procedure dep_008CB3AC(I: Integer; B: Boolean);
  procedure dep_008CAA5C;
  procedure sub_008CC2E8(A, B: Integer; P1, P2, P3, P4: Integer);
end;
implementation
function TX.dep_008CB514: Boolean; begin Result := False; end;
function TX.dep_008CB2E4(I: Integer): Boolean; begin Result := False; end;
procedure TX.dep_008CB3AC(I: Integer; B: Boolean); begin end;
procedure TX.dep_008CAA5C; begin end;
procedure TX.sub_008CC2E8(A, B: Integer; P1, P2, P3, P4: Integer);
begin
  P3 := P3;
  if not dep_008CB514 then
  begin
    dep_008CB3AC(P3 - 1, not dep_008CB2E4(P3 - 1));
    dep_008CAA5C;
  end;
end;
end.
