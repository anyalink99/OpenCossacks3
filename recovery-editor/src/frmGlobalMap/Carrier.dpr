library Carrier;

uses
  frmGlobalMap;

function Keep(Index: Integer): Pointer; stdcall;
begin
  Result := nil;
  case Index of
    0: Result := TGlobalMapForm;
    1: GlobalMapForm.Project := nil;
  end;
end;

exports
  Keep;

begin
end.
