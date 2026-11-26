unit GB0085FEA4;
interface
type
TK = class(TObject)
end;
TX = class(TObject)
  Pad0: array[0..$10-1] of Byte;
  F14: TK;
  F18: TK;
  destructor Destroy; override;
end;
implementation
destructor TX.Destroy;
begin
  F14.Free;
  F18.Free;
  inherited;
end;
end.
