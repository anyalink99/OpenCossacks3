unit GB007E8D5C;
interface
type
TW007E8D5C_0 = class;
TV007E8D5C = class;
TW007E8D5C_0 = class(TObject)

end;
TP007E8D5C = class(TObject) destructor Destroy; override; end;
TV007E8D5C = class(TP007E8D5C)
  Pad0: array[0..27] of Byte;
  F20: TW007E8D5C_0;
  destructor Destroy; override;
end;
implementation
destructor TP007E8D5C.Destroy;
begin end;
destructor TV007E8D5C.Destroy;
begin
  F20.Free;
  inherited Destroy;
end;
end.
