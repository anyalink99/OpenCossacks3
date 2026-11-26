unit GB00519638;
interface
type TX = class(TObject)
  function dep_00519BAC(P1, P2: Integer; var A1: Pointer; var A2: Pointer): Boolean;
  function sub_00519638(P1, P2: Integer; var A1: Pointer; var A2: Pointer): Boolean;
end;
procedure dep_0041E204(var A: Pointer; B: Integer);
implementation
function TX.dep_00519BAC(P1, P2: Integer; var A1: Pointer; var A2: Pointer): Boolean; begin Result := False; end;
procedure dep_0041E204(var A: Pointer; B: Integer); begin end;
function TX.sub_00519638(P1, P2: Integer; var A1: Pointer; var A2: Pointer): Boolean;
begin
  Result := False;
  try
    if not dep_00519BAC(P1, P2, A1, A2) then Exit;
    Result := True;
  except
    Result := False;
    A1 := nil;
    dep_0041E204(A2, 0);
  end;
end;
end.
