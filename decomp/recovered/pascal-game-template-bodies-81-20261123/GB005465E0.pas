unit GB005465E0;
//sym TX.Create
interface
type
TX = class(TObject)
  F4: Integer;
  F8: Integer;
  FC: Integer;
  F10: Boolean;
  F11: Boolean;
  Pad: Word;
  F14, F18, F1C, F20, F24, F28, F2C, F30: Single;
  constructor Create;
end;
implementation
constructor TX.Create;
begin
  F4 := -1;
  F8 := -1;
  FC := -2;
  F10 := False;
  F11 := False;
  F14 := 0; F18 := 0; F1C := 0; F20 := 0; F24 := 0; F28 := 0; F2C := 0; F30 := 0;
end;
end.
