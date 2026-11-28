unit GB00844C7C;
interface
uses Classes;
type TXDecalProperty = class(TObject)
  F4, F8, FC, F10, F14: Integer;
  FDecalLibraryNames: TStrings;
  procedure SetDecalLibraryNames(const Value: TStrings);
end;
implementation
procedure TXDecalProperty.SetDecalLibraryNames(const Value: TStrings);
begin
  FDecalLibraryNames.Assign(Value);
end;
end.
