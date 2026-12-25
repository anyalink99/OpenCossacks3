library Carrier;

uses
  OSWPersistentClasses;

function Keep(Index: Integer): Pointer; stdcall;
begin
  Result := nil;
  case Index of
    0: Result := TVirtualReader;
    1: Result := TVirtualWriter;
    2: Result := TPersistentObject;
    3: Result := TPersistentObjectList;
    4: Result := TBinaryReader;
    5: Result := TBinaryWriter;
    6: Result := EInvalidFileSignature;
    7: Result := EFilerException;
    8: Result := EFilerException;
  end;
end;

exports
  Keep;

begin
end.
