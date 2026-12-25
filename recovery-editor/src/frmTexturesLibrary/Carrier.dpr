library Carrier;

uses
  frmTexturesLibrary;

function Keep(Index: Integer): Pointer; stdcall;
begin
  Result := nil;
  case Index of
    0: Result := TFormTexturesLibrary;
    1: Result := @TFormTexturesLibrary.Execute;
  end;
end;

exports
  Keep;

begin
end.
