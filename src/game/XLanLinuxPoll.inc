function TXLan.SetSockOptNoDelay(Option: Boolean): Integer;
var
  Value: Integer;
begin
  try
    if Assigned(FPublicServerSocket) and Assigned(FPublicServerSocket.Iterator) and
       FPublicServerSocket.Connected then
    begin
      FPublicServerSocket.Iterator.SetState(ssNoDelay, Option);
      Result := 0;
    end
    else Result := -1;
  except
    on E: Exception do
    begin
      eLog('OnException: SetSockOptNoDelay ' + E.Message);
      Result := -1;
    end;
  end;
end;

function TXLan.SetSockOptNoDelay(Option: Boolean; Socket: TLSocket): Integer;
begin
  try
    if Assigned(Socket) and Socket.Connected then
    begin
      Socket.SetState(ssNoDelay, Option);
      Result := 0;
    end
    else Result := -1;
  except
    on E: Exception do
    begin
      eLog('OnException: SetSockOptNoDelay ' + E.Message);
      Result := -1;
    end;
  end;
end;
