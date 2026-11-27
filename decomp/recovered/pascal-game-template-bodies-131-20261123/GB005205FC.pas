unit GB005205FC;
interface
uses Variants;
type
TSet = set of 0..31;
TF18 = class(TObject) Pad: array[4..$2B] of Byte; F2C: Byte; end;
TP = class(TObject)
  Pad: array[4..$17] of Byte;
  F18: TF18;
  F1C: string;
  F20: Integer;
  F24: Boolean;
  F28: Single;
  F2C: Integer;
  F30: Variant;
  constructor Create(AOwner: TObject; S: TSet; A, B: Integer);
end;
TX = class(TP)
  constructor Create(AOwner: TObject; S: TSet; A, B: Integer; const V: Variant);
end;
implementation
constructor TP.Create(AOwner: TObject; S: TSet; A, B: Integer); begin end;
constructor TX.Create(AOwner: TObject; S: TSet; A, B: Integer; const V: Variant);
var R: Integer;
begin
  inherited Create(AOwner, S + [3], A, B);
  F20 := 0;
  F28 := 0;
  F24 := False;
  F1C := V;
  F30 := V;
  if F18.F2C = 2 then begin
    F20 := V;
    F28 := F20;
    F24 := F20 <> 0;
  end else if F18.F2C = 3 then begin
    F28 := V;
    F20 := Round(F28);
    F24 := F20 <> 0;
  end else if F18.F2C = 5 then
    F24 := V = True;
end;
end.
