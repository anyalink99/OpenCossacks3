library Carrier;

uses
  XDScriptDebug;

function Keep(Index: Integer): Pointer; stdcall;
begin
  Result := nil;
  case Index of
    0: Result := TDebugPoint;
    1: Result := TXDebugLines;
    2: Result := TXDebugLinesManager;
    3: Result := TypeInfo(TXDebugLinesManager);
  end;
end;

exports
  Keep;

begin
end.
