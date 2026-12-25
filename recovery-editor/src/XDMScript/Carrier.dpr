library Carrier;

uses
  XDMScript;

function Keep(Index: Integer): Pointer; stdcall;
begin
  Result := nil;
  case Index of
    0: Result := TXDMScript;
    1: Result := TXSerialPostInfo;
    2: Result := TXSerialProcInfo;
    3: Result := TXSerialProcList;
    4: Result := TScriptThread;
    5: Result := @TXDMScript.LoadStreamTypeBase;
  end;
end;

exports
  Keep;

begin
end.
