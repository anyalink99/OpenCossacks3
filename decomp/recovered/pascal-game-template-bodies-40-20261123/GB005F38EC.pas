unit GB005F38EC;
interface
type
TW005F38EC_0 = class;
TV005F38EC = class;
TW005F38EC_0 = class(TObject)

end;
TP005F38EC = class(TObject) destructor Destroy; override; end;
TV005F38EC = class(TP005F38EC)
  Pad0: array[0..427] of Byte;
  F1B0: TW005F38EC_0;
  destructor Destroy; override;
end;
implementation
destructor TP005F38EC.Destroy;
begin end;
destructor TV005F38EC.Destroy;
begin
  F1B0.Free;
  inherited Destroy;
end;
end.
