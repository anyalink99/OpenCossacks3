library Carrier;

uses
  OSWSerializer;

function Keep(Index: Integer): Pointer; stdcall;
begin
  Result := nil;
  case Index of
    0: Result := TOSWParserStruct;
    1: Result := @TOSWParserStruct.WriteAsByte;
    2: Result := @TOSWParserStruct.WriteAsVector2f;
  end;
end;

exports
  Keep;

begin
end.
