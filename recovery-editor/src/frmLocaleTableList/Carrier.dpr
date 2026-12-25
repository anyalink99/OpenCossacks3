library Carrier;

uses
  frmLocaleTableList;

function Keep(Index: Integer): Pointer; stdcall;
begin
  Result := nil;
  case Index of
    0: Result := TFormLocaleTableList;
    1: Result := @FormLocaleTableList;
    2: Result := @ReleaseLocaleTableList;
  end;
end;

exports
  Keep;

begin
end.
