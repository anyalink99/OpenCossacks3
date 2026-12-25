library Carrier3;

uses
  XMath;

function Keep(Index: Integer): Pointer; stdcall;
begin
  Result := nil;
  case Index of
    0: Result := @BinToBool;
  end;
end;

exports
  Keep;

begin
end.
