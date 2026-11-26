unit GB0058B7F0;
interface
type
TX = class(TObject)
  function dep_00425DDC: Integer;
  procedure dep_004260DC(I: Integer);
  procedure dep_00425D38;
  procedure sub_0058B7F0(N: Integer);
end;
implementation
function TX.dep_00425DDC: Integer; begin Result := 0; end;
procedure TX.dep_004260DC(I: Integer); begin end;
procedure TX.dep_00425D38; begin end;
procedure TX.sub_0058B7F0(N: Integer);
var I: Integer;
begin
  if N <= dep_00425DDC then begin
    for I := 0 to N - 1 do dep_004260DC(0);
  end else dep_00425D38;
end;
end.
