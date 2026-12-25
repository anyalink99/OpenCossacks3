library Carrier;

uses
  frmEditObject, XGameObject;

function Keep(Index: Integer): Pointer; stdcall;
begin
  Result := nil;
  case Index of
    0: Result := TFormEditObject;
    1: Result := @frmEditObject.FormEditObject;
    2: Result := TXGameObject;
  end;
end;

exports
  Keep;

begin
end.
