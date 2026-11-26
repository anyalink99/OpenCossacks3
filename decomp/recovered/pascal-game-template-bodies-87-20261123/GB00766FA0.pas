unit GB00766FA0;
interface
type
TP00766FA0 = class(TObject)
  destructor Destroy; override;
end;
TXAIRegion = class(TP00766FA0)
  Pad0: array[0..$34-5] of Byte;
  F34: TObject;
  F38: TObject;
  F3C: TObject;
  F40: TObject;
  procedure dep_00767EA4(A, B, C, D: Single);
  destructor Destroy; override;
end;
implementation
destructor TP00766FA0.Destroy; begin end;
procedure TXAIRegion.dep_00767EA4(A, B, C, D: Single); begin end;
destructor TXAIRegion.Destroy;
begin
  dep_00767EA4(0, 0, -1, -1);
  inherited Destroy;
  F34.Destroy;
  F38.Destroy;
  F3C.Destroy;
  F40.Destroy;
end;
end.