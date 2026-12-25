library Carrier;

uses
  frmColorTableViewer;

function Keep(Index: Integer): Pointer; stdcall;
begin
  Result := nil;
  case Index of
    0: Result := TFormColorTableViewer;
    1: Result := @FormColorTableViewer;
  end;
end;

exports
  Keep;

begin
end.
