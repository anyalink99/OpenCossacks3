unit GB00871AEC;
//sym TX.Create
interface
type
TX = class(TObject)
  F4: TObject;
  F8: Integer;
  FC, F10, F14, F18, F1C, F20, F24: Single;
  F28, F2C, F30, F34, F38, F3C, F40, F44, F48, F4C, F50, F54, F58, F5C, F60: Integer;
  constructor Create(A: TObject);
end;
implementation
constructor TX.Create(A: TObject);
begin
  F4 := A;
  F8 := -1;
  FC := 0;
  F10 := 0;
  F14 := 0.5;
  F18 := 1.5;
  F1C := 0;
  F20 := 0;
  F24 := 70;
  F30 := -1;
  F38 := -1;
  F40 := -1;
  F48 := -1;
  F50 := -1;
  F58 := -1;
  F60 := -1;
end;
end.
