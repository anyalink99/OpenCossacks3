library Carrier;

uses
  FRColorEditor;

function Keep(Index: Integer): Pointer; stdcall;
begin
  Result := nil;
  case Index of
    0: Result := TRColorEditor;
    1: Result := @TRColorEditor.SetColorValueInt;
  end;
end;

exports
  Keep;

begin
end.
