library Carrier;

uses
  frmColorTableInterface;

function Keep(Index: Integer): Pointer; stdcall;
begin
  Result := nil;
  case Index of
    0: Result := TColorTableInterfaceForm;
    1: Result := @ReleaseColorTableIterfaceForm;
    2: Result := @ColorTableInterfaceForm;
  end;
end;

exports
  Keep;

begin
end.
