library Carrier;

uses
  frmImageSize;

function Keep(Index: Integer): Pointer; stdcall;
begin
  Result := nil;
  case Index of
    0: Result := TFormImageSize;
    1: Result := @TFormImageSize.Execute;
  end;
end;

exports
  Keep;

begin
end.
