unit GB0086D4D4;
// sym: TOSWGuiHitMask.Create
interface
type
TOSWGuiHitMask = class(TObject)
  F4, F8: Integer;
  FC: array of array of Boolean;
  constructor Create;
end;
implementation
constructor TOSWGuiHitMask.Create;
begin
  FC := nil;
end;
end.
