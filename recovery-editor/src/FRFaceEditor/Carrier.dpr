library Carrier;

uses
  FRFaceEditor;

function Keep(Index: Integer): Pointer; stdcall;
begin
  Result := nil;
  case Index of
    0: Result := TRFaceEditor;
    1: Result := @TRFaceEditor.SetOSWFaceProperties;
  end;
end;

exports
  Keep;

begin
end.
