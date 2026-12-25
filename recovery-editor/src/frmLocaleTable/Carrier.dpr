library Carrier;

uses
  frmLocaleTable;

function Keep(Index: Integer): Pointer; stdcall;
begin
  Result := nil;
  case Index of
    0: Result := TFormLocaleTable;
    1: Result := @FormLocaleTable;
    2: Result := @ReleaseLocaleTable;
  end;
end;

exports
  Keep;

begin
end.
