unit GB007F1A00;
interface
type
TP007F1A00 = class(TObject)
  constructor Create(AOwner: TObject);
end;
TD007ED8B8 = class(TObject)
  Pad0: array[0..$98-$4-1] of Byte;
  F98: TObject;
  constructor dep_007ED8B8(AOwner: TObject);
end; TD007ED8B8C = class of TD007ED8B8;
TV007F1A00 = class(TP007F1A00)
  Pad0: array[0..$10-$4-1] of Byte;
  F10: Integer;
  F14: TD007ED8B8;
  F18, F19, F1A, F1B, F1C, F1D, F1E, F1F: Boolean;
  F20, F24, F28, F2C: AnsiString;
  F30, F31, F32, F33, F34, F35: Boolean;
  F38: AnsiString;
  F3C, F40, F44: Integer;
  F48: Single;
  F4C: Integer;
  constructor Create(AOwner: TObject);
end;
var dep_007EBF04: TD007ED8B8C;
implementation
constructor TP007F1A00.Create(AOwner: TObject); begin end;
constructor TD007ED8B8.dep_007ED8B8(AOwner: TObject); begin end;
constructor TV007F1A00.Create(AOwner: TObject);
begin
  inherited Create(AOwner);
  F10 := 0;
  F14 := dep_007EBF04.dep_007ED8B8(nil);
  F14.F98 := Self;
  F18 := False; F19 := False; F1A := False; F1B := False;
  F1C := False; F1D := False; F1E := False; F1F := False;
  F20 := ''; F24 := ''; F28 := ''; F2C := '';
  F30 := True; F31 := False; F32 := False; F33 := False; F34 := False; F35 := True;
  F38 := '';
  F3C := -1; F40 := -1; F44 := -1;
  F48 := 0.5;
  F4C := 0;
end;
end.
