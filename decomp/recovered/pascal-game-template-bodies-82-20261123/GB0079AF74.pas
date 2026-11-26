unit GB0079AF74;
interface
type
TX = class(TObject)
  function dep_0079AF6C: Integer;
  function dep_0079AF38(I: Integer): Pointer;
  function sub_0079AF74(P: Pointer): Integer;
end;
implementation
function TX.dep_0079AF6C: Integer; begin Result := 0; end;
function TX.dep_0079AF38(I: Integer): Pointer; begin Result := nil; end;
function TX.sub_0079AF74(P: Pointer): Integer;
var I: Integer;
begin
  Result := -1;
  for I := dep_0079AF6C - 1 downto 0 do
    if P = dep_0079AF38(I) then begin
      Result := I;
      Break;
    end;
end;
end.
