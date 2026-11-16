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

function KeepNetwork(S: TIdStack; H: TIdSocketHandle; U: TIdUDPClient; var B: Integer): string;
begin
  Result := S.ResolveHost('localhost'); B := Ord(S.IsIP(Result));
  H.SendTo(Result, 1, B, 4); U.SendBuffer(B, 4);
end;
exports KeepNetwork;
begin
end.
