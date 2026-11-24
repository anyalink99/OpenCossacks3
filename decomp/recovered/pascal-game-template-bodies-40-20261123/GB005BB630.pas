unit GB005BB630;
interface
type
TW005BB630_0 = class;
TV005BB630 = class;
TW005BB630_0 = class(TObject)

end;
TP005BB630 = class(TObject) destructor Destroy; override; end;
TV005BB630 = class(TP005BB630)
  Pad0: array[0..527] of Byte;
  F214: TW005BB630_0;
  destructor Destroy; override;
end;
implementation
destructor TP005BB630.Destroy;
begin end;
destructor TV005BB630.Destroy;
begin
  F214.Free;
  inherited Destroy;
end;
end.
