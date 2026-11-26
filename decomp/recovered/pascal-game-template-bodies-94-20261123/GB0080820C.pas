unit GB0080820C;
interface
type
TK = class(TObject)
end;
TX = class(TObject)
  Pad0: array[0..$C-1] of Byte;
  F10: TK;
  F14: TK;
  F18: TK;
  F1C: TK;
  F20: TK;
  F24: TK;
  destructor Destroy; override;
end;
implementation
destructor TX.Destroy;
begin
  F10.Free;
  F14.Free;
  F18.Free;
  F1C.Free;
  F20.Free;
  F24.Free;
  inherited;
end;
end.
