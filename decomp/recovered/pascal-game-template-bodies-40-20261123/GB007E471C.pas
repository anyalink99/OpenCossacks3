unit GB007E471C;
interface
type
TW007E471C_0 = class;
TV007E471C = class;
TW007E471C_2 = class;
TW007E471C_0 = class(TObject)

end;
TV007E471C = class(TObject)
  Pad0: array[0..31] of Byte;
  F24: TW007E471C_0;
  F28: TW007E471C_2;
  destructor Destroy; override;
end;
TW007E471C_2 = class(TObject)

end;
implementation
destructor TV007E471C.Destroy;
begin
  F24.Destroy;
  F28.Destroy;
  inherited Destroy;
end;
end.
