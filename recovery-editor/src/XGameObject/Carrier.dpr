library Carrier;

uses
  XGameObject;

function Keep(Index: Integer): Pointer; stdcall;
begin
  Result := nil;
  case Index of
    0: Result := TXGameObject;
    1: Result := @TXGameObject.SetMaterialVariationIndex;
  end;
end;

exports
  Keep;

begin
end.
