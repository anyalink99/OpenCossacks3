library Carrier;

uses
  XRecordManager;

function Keep(Index: Integer): Pointer; stdcall;
begin
  Result := nil;
  case Index of
    0: Result := TXRecordManager;
    1: Result := @TXRecordManager.EndFrame;
    2: Result := @TXRecordManager.ActionExecuteCustomPackage;
  end;
end;

exports
  Keep;

begin
end.
