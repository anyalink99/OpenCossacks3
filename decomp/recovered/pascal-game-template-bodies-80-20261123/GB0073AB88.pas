unit GB0073AB88;
interface
type
TP0073AB88 = class(TObject)
  constructor Create(AOwner: TObject);
end;
TXWaterField = class(TP0073AB88)
  Pad0: array[0..$A0-5] of Byte;
  FA0: AnsiString;
  FA4: Single;
  FA8: Single;
  function dep_004CB730: Integer;
  constructor Create(AOwner: TObject);
end;
function dep_0040DDF8(const Fmt: AnsiString; const Args: array of const): AnsiString;
implementation
constructor TP0073AB88.Create(AOwner: TObject); begin end;
function TXWaterField.dep_004CB730: Integer; begin Result := 0; end;
function dep_0040DDF8(const Fmt: AnsiString; const Args: array of const): AnsiString; begin end;
constructor TXWaterField.Create(AOwner: TObject);
begin
  inherited Create(AOwner);
  FA0 := dep_0040DDF8('WaterField%d', [dep_004CB730]);
  FA8 := 1;
  FA4 := 1;
end;
end.
