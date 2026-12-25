library Carrier;

uses
  frmMapInfo;

function Keep(Index: Integer): Pointer; stdcall;
begin
  Result := nil;
  case Index of
    0: Result := TFormMapInfo;
    1: Result := @FormMapInfo;
    2: Result := @TFormMapInfo.SetProject;
  end;
end;

exports
  Keep;

begin
end.
