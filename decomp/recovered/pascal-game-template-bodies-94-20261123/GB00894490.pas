unit GB00894490;
interface
type
TK = class(TObject)
end;
TX = class(TObject)
  Pad0: array[0..$44-5] of Byte;
  F44: TK;
  destructor Destroy; override;
end;
implementation
destructor TX.Destroy;
begin
  F44.Free;
  inherited;
end;
end.
