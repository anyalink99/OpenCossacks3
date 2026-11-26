//@TSpriteAnimation.SetLibMaterialName
unit GB007ED714;
interface
type
TSpriteAnimation = class(TObject)
  Pad: array[0..$28-5] of Byte;
  F28: AnsiString;
  F2C: Integer;
  F30: Integer;
  procedure SetLibMaterialName(const Value: AnsiString);
end;
implementation
procedure TSpriteAnimation.SetLibMaterialName(const Value: AnsiString);
begin
  if Value <> F28 then begin
    F28 := Value;
    F2C := -1;
    F30 := 0;
  end;
end;
end.
