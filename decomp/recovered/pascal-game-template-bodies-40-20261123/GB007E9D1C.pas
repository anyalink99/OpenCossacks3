unit GB007E9D1C;
interface
type
TW007E9D1C_0 = class;
TV007E9D1C = class;
TW007E9D1C_2 = class;
TW007E9D1C_0 = class(TObject)

end;
TP007E9D1C = class(TObject) destructor Destroy; override; end;
TV007E9D1C = class(TP007E9D1C)
  Pad0: array[0..311] of Byte;
  F13C: TW007E9D1C_2;
  F140: TW007E9D1C_0;
  destructor Destroy; override;
end;
TW007E9D1C_2 = class(TObject)

end;
implementation
destructor TP007E9D1C.Destroy;
begin end;
destructor TV007E9D1C.Destroy;
begin
  F140.Free;
  F13C.Free;
  inherited Destroy;
end;
end.
