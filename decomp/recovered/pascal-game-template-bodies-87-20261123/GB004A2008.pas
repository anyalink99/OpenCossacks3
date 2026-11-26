unit GB004A2008;
interface
type
TY = class(TObject)
  procedure V0; virtual; procedure V1; virtual; procedure V2; virtual;
  function Read(var Buffer; Count: Longint): Longint; virtual;
end;
TX = class(TObject)
  F4: TY;
  function dep_00422B84(var Buffer; Count: Longint): Longint;
  function M(var Buffer; Count: Longint): Longint;
end;
implementation
procedure TY.V0; begin end; procedure TY.V1; begin end; procedure TY.V2; begin end;
function TY.Read(var Buffer; Count: Longint): Longint; begin Result := 0; end;
function TX.dep_00422B84(var Buffer; Count: Longint): Longint; begin Result := 0; end;
function TX.M(var Buffer; Count: Longint): Longint;
begin
  if F4 <> nil then Result := F4.Read(Buffer, Count)
  else Result := dep_00422B84(Buffer, Count);
end;
end.
