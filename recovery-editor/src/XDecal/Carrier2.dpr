library Carrier2;

uses
  XDecal;

function Keep(Index: Integer): Pointer; stdcall;
begin
  Result := nil;
  case Index of
    0: Result := @TXDecalCollection.GetDecal;
    1: TXDecalCollection(nil).GetDecal(0);
  end;
end;

exports
  Keep;

begin
end.
