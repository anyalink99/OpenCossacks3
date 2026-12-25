library Carrier;

uses
  frmProject;

function Keep(Index: Integer): Pointer; stdcall;
begin
  Result := nil;
  case Index of
    0: Result := TFormProject;
    1: Result := @frmProject.FormProject;
    2: Result := @ReleaseFormProject;
  end;
end;

exports
  Keep;

begin
end.
