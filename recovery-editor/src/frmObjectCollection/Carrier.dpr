library Carrier;

uses
  frmObjectCollection;

function Keep(Index: Integer): Pointer; stdcall;
begin
  Result := nil;
  case Index of
    0: Result := TFormObjectCollection;
    1: Result := @frmObjectCollection.FormObjectCollection;
    2: Result := @ReleaseFormObjectCollection;
  end;
end;

exports
  Keep;

begin
end.
