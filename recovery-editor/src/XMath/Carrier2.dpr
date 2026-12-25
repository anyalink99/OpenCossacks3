library Carrier2;

uses
  XMath;

function Keep(Index: Integer): Pointer; stdcall;
begin
  Result := nil;
  case Index of
    0: Result := @BinToSign;
  end;
end;

exports
  Keep;

begin
end.
