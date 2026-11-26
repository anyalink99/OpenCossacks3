unit GB007763F8;
interface
type
TXPrimitive = class(TObject) public
  F4: Boolean; F8: Integer; FC, F10, F14, F18, F1C, F20, F24, F28, F2C: Single; F30, F34, F38, F3C, F40, F44: Integer;
  constructor Create;
end;
implementation
constructor TXPrimitive.Create;
begin
  F2C := 1;
  F38 := -1;
  F4 := True;
  FC := 1;
  F10 := 1;
  F14 := 1;
  F18 := 1;
  F1C := 0;
  F20 := 0;
  F24 := 1;
  F28 := 0;
  F44 := -1;
end;
end.
