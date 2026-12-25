library Carrier;

uses
  frmChildEditor, XGameObject;

function Keep(Index: Integer): Pointer; stdcall;
begin
  Result := nil;
  case Index of
    0: Result := TfrmChildrenEditor;
    1: Result := TXGameObject;
  end;
end;

exports
  Keep;

begin
end.
