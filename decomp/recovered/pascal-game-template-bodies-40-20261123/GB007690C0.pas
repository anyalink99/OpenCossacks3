unit GB007690C0;
interface
type
TW007690C0_0 = class;
TV007690C0 = class;
TW007690C0_0 = class(TObject)

end;
TP007690C0 = class(TObject) destructor Destroy; override; end;
TV007690C0 = class(TP007690C0)
  Pad0: array[0..47] of Byte;
  F34: TW007690C0_0;
  destructor Destroy; override;
end;
implementation
destructor TP007690C0.Destroy;
begin end;
destructor TV007690C0.Destroy;
begin
  F34.Destroy;
  inherited Destroy;
end;
end.
