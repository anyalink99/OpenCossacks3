library Carrier;

uses
  frmCursorCollection;

function Keep(Index: Integer): Pointer; stdcall;
begin
  Result := nil;
  case Index of
    0: Result := TFormCursorCollection;
    1: Result := @frmCursorCollection.FormCursorCollection;
  end;
end;

exports
  Keep;

begin
end.
