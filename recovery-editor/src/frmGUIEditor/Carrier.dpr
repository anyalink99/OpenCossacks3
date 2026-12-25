library Carrier;

uses
  frmGUIEditor;

function Keep(Index: Integer): Pointer; stdcall;
begin
  Result := nil;
  case Index of
    0: Result := TGUIEditor;
    1: Result := @FormGUIEditor;
  end;
end;

exports
  Keep;

begin
end.
