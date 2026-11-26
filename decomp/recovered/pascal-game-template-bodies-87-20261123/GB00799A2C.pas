unit GB00799A2C;
interface
type
TQ = class(TObject)
  procedure dep_0089E1B4;
end;
TXStretchLogicLinesCollection = class(TObject)
  Pad0: array[0..$38-5] of Byte;
  F38: TObject;
  Pad1: array[0..$44-$3C-1] of Byte;
  F44: TQ;
  destructor Destroy; override;
end;
implementation
procedure TQ.dep_0089E1B4; begin end;
destructor TXStretchLogicLinesCollection.Destroy;
begin
  inherited Destroy;
  F38.Free;
  F44.dep_0089E1B4;
end;
end.