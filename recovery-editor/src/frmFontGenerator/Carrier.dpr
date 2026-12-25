library Carrier;

uses
  frmFontGenerator;

function Keep(Index: Integer): Pointer; stdcall;
begin
  Result := nil;
  case Index of
    0: Result := TFormFontGenerator;
    1: Result := @TFormFontGenerator.Execute;
  end;
end;

exports
  Keep;

begin
end.
