library Carrier;

uses
  dbgctrl;

function Keep(Index: Integer): Pointer; stdcall;
begin
  Result := nil;
  case Index of
    0: Result := TFormDbgCtrl;
    1: Result := TypeInfo(TFormDbgCtrl);
  end;
end;

exports
  Keep;

begin
end.
