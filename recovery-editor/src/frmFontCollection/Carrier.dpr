library Carrier;

uses
  frmFontCollection;

function Keep(Index: Integer): Pointer; stdcall;
begin
  Result := nil;
  case Index of
    0: Result := TFormFontCollection;
    1: Result := @frmFontCollection.FormFontCollection;
  end;
end;

exports
  Keep;

begin
end.
