unit GB004A18A0;
interface
type
TV = class(TObject)
  procedure V00; virtual;
  procedure V01; virtual;
  procedure V02; virtual;
  procedure V03; virtual;
  function Read(var Buffer; Count: Integer): Integer; virtual;
end;
TNE = procedure(Sender: TObject) of object;
TOSWProgressStream = class(TObject)
  F4: TV;
  F8: TNE;
  function Read(var Buffer; Count: Integer): Integer;
end;
implementation
procedure TV.V00; begin end;
procedure TV.V01; begin end;
procedure TV.V02; begin end;
procedure TV.V03; begin end;
function TV.Read(var Buffer; Count: Integer): Integer; begin Result := 0; end;
function TOSWProgressStream.Read(var Buffer; Count: Integer): Integer;
begin
  Result := F4.Read(Buffer, Count);
  if Assigned(F8) then F8(Self);
end;
end.
