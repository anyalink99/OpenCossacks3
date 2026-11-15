library ScriptProbe98ab;

uses
  IdStack,
  IdStackWindows,
  IdSocketHandle,
  IdUDPServer,
  IdUDPClient;

function KeepServer: TIdUDPServer;
begin
  Result := TIdUDPServer.Create(nil);
end;

function KeepClient: TIdUDPClient;
begin
  Result := TIdUDPClient.Create(nil);
end;

function KeepSocket(Collection: TIdSocketHandles): TIdSocketHandle;
begin
  Result := Collection.Add;
  Result.Bind;
end;

exports KeepServer, KeepClient, KeepSocket;
begin
end.
