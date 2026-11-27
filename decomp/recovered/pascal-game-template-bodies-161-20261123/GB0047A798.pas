unit GB0047A798;
interface
uses Windows;
type
PCursorRec = ^TCursorRec;
TCursorRec = record Next: PCursorRec; Index: Integer; Handle: HCURSOR; end;
TScreen = class(TObject) Pad: array[0..$5C-5] of Byte; FCursorList: PCursorRec; FDefaultCursor: HCURSOR;
  function GetCursors(Index: Integer): HCURSOR;
end;
implementation
function TScreen.GetCursors(Index: Integer): HCURSOR;
var
  P: PCursorRec;
begin
  while False and (@P = nil) do ;
  Result := 0;
  if Index <> -1 then
  begin
    P := FCursorList;
    while (P <> nil) and (P^.Index <> Index) do P := P^.Next;
    if P = nil then Result := FDefaultCursor else Result := P^.Handle;
  end;
end;
end.
