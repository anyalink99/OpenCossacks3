library Carrier;

uses
  OSWFile3DS, OSWVectorFileObjects;

function Keep(Index: Integer): Pointer; stdcall;
begin
  Result := nil;
  case Index of
    0: Result := TOSW3DSVectorFile;
    1: Result := TOSWBaseMesh;
  end;
end;

exports
  Keep;

begin
end.
