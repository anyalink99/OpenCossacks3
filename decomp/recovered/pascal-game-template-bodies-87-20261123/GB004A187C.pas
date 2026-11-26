unit GB004A187C;
interface
type
TNE = procedure(Sender: TObject) of object;
TY = class(TObject)
  procedure V0; virtual; procedure V1; virtual; procedure V2; virtual;
  function Read(var Buffer; Count: Longint): Longint; virtual;
end;
TX = class(TObject)
  F4: TY;
  F8: TNE;
  function M(var Buffer; Count: Longint): Longint;
end;
implementation
procedure TY.V0; begin end; procedure TY.V1; begin end; procedure TY.V2; begin end;
function TY.Read(var Buffer; Count: Longint): Longint; begin Result := 0; end;
function TX.M(var Buffer; Count: Longint): Longint;
begin
  Result := F4.Read(Buffer, Count);
  if Assigned(F8) then F8(Self);
end;
end.
