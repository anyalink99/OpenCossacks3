library Carrier;

uses
  frmGroupsEditor, XGameObject;

function Keep(Index: Integer): Pointer; stdcall;
begin
  Result := nil;
  case Index of
    0: Result := TFormGroups;
    1: Result := @FormGroups;
    2: Result := TXGameObject;
  end;
end;

exports
  Keep;

begin
end.
