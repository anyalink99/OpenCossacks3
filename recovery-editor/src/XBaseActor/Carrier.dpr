library Carrier;

uses
  XBaseActor;

function Keep(Index: Integer): Pointer; stdcall;
begin
  Result := nil;
  case Index of
    0: Result := TXAnimations;
    1: Result := @TXAnimations.SaveToStream;
    2: Result := @TXAnimations.SaveToFile;
  end;
end;

exports
  Keep;

begin
end.
