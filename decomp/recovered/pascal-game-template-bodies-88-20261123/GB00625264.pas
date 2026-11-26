unit GB00625264;
interface
type
TP = class(TObject)
  destructor Destroy; override;
end;
TXTLFAnimationChildrenBehaviour = class(TP)
  Pad0: array[0..$C-5] of Byte;
  FC: TObject;
  F10: TObject;
  destructor Destroy; override;
end;
implementation
destructor TP.Destroy; begin end;
destructor TXTLFAnimationChildrenBehaviour.Destroy;
begin
  inherited Destroy;
  FC.Free;
  F10.Free;
end;
end.
