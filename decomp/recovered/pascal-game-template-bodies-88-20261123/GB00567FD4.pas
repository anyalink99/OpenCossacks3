unit GB00567FD4;
interface
type
TP = class(TObject)
  destructor Destroy; override;
end;
TXLODActorLibrary = class(TP)
  Pad0: array[0..$20-5] of Byte;
  F20: TObject;
  F24: TObject;
  Pad1: array[0..3] of Byte;
  F2C: TObject;
  destructor Destroy; override;
end;
implementation
destructor TP.Destroy; begin end;
destructor TXLODActorLibrary.Destroy;
begin
  inherited Destroy;
  F20.Destroy;
  F24.Free;
  F2C.Free;
end;
end.
