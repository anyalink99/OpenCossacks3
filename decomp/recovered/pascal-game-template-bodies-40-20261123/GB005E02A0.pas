unit GB005E02A0;
interface
type
TW005E02A0_0 = class;
TV005E02A0 = class;
TW005E02A0_0 = class(TObject)

end;
TP005E02A0 = class(TObject) destructor Destroy; override; end;
TV005E02A0 = class(TP005E02A0)
  Pad0: array[0..11] of Byte;
  F10: TW005E02A0_0;
  destructor Destroy; override;
end;
implementation
destructor TP005E02A0.Destroy;
begin end;
destructor TV005E02A0.Destroy;
begin
  F10.Destroy;
  inherited Destroy;
end;
end.
