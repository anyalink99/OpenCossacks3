unit GB00573E80;
interface
type
TP00573E80 = class(TObject)
  destructor Destroy; override;
end;
TXObjectCollection = class(TP00573E80)
  Pad0: array[0..$24-5] of Byte;
  F24: TObject;
  destructor Destroy; override;
end;
implementation
destructor TP00573E80.Destroy; begin end;
destructor TXObjectCollection.Destroy;
begin
  inherited Destroy;
  F24.Free;
end;
end.