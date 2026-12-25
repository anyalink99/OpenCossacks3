library Carrier;

uses
  XManager, frmAIRegion;

function Keep(Index: Integer): Pointer; stdcall;
begin
  Result := nil;
  case Index of
    0: Result := TFormAIRegion;
    1: Result := @FormAIRegion;
    100: Result := TXEditManager;
  end;
end;

exports
  Keep;

begin
end.
