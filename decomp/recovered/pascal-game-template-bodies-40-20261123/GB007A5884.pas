unit GB007A5884;
interface
type
TW007A5884_0 = class;
TV007A5884 = class;
TW007A5884_0 = class(TObject)

end;
TP007A5884 = class(TObject) destructor Destroy; override; end;
TV007A5884 = class(TP007A5884)
  Pad0: array[0..815] of Byte;
  F334: TW007A5884_0;
  destructor Destroy; override;
end;
implementation
destructor TP007A5884.Destroy;
begin end;
destructor TV007A5884.Destroy;
begin
  F334.Free;
  inherited Destroy;
end;
end.
