unit GB005A5048;
interface
type
TE = (e0, e1, e2, e3);
TES = set of TE;
TD0053EC54 = class(TObject)
  F4: Integer;
  F8: Double;
  constructor dep_0053EC54;
end;
TD0053EC54C = class of TD0053EC54;
TP005A5048 = class(TObject)
  constructor Create(AOwner: TObject);
end;
TV005A5048 = class(TP005A5048)
  F4: Integer;
  F8: Integer;
  FC: Boolean;
  F10: AnsiString;
  F14: TES;
  F18: Integer;
  F1C: Single;
  F20: Byte;
  F24: Integer;
  F28: Integer;
  F2C: TD0053EC54;
  F30: Integer;
  F34: Integer;
  F38: Single;
  F3C: Integer;
  F40: Single;
  F44: Integer;
  F48: Integer;
  F4C: AnsiString;
  F50: AnsiString;
  F54: Integer;
  F58: Boolean;
  constructor Create(AOwner: TObject);
end;
var
  dep_0053E7FC: TD0053EC54C;
implementation
constructor TD0053EC54.dep_0053EC54; begin end;
constructor TP005A5048.Create(AOwner: TObject); begin end;
constructor TV005A5048.Create(AOwner: TObject);
begin
  inherited Create(AOwner);
  FC := True;
  F10 := 'Arial';
  F14 := [];
  F18 := 0;
  F1C := 5;
  F20 := 2;
  F24 := 0;
  F28 := 255;
  F2C := dep_0053E7FC.dep_0053EC54;
  F2C.F8 := 0;

  F30 := 0;
  F34 := 0;
  F38 := 1;
  F40 := 1;
  F3C := 0;
  F44 := 0;
  F48 := 0;
  F4C := '';
  F50 := '';
  F58 := True;
end;
end.
