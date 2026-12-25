library Carrier;

uses
  frmBehaviours;

function Keep(Index: Integer): Pointer; stdcall;
begin
  Result := nil;
  case Index of
    0: Result := TFormBehaviours;
    1: Result := @frmBehaviours.FormBehaviours;
    2: Result := @ReleaseFormBehaviours;
  end;
end;

exports
  Keep;

begin
end.
