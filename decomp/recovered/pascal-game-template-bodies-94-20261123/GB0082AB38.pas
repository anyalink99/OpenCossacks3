unit GB0082AB38;
interface
type
TK = class(TObject)
end;
TX = class(TObject)
  Pad0: array[0..$120-1] of Byte;
  F124: TK;
  F128: TK;
  destructor Destroy; override;
end;
implementation
destructor TX.Destroy;
begin
  F124.Free;
  F128.Free;
  inherited;
end;
end.
