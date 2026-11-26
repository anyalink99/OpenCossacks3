unit GB005E1CA8;
interface
type
TK = class(TObject)
end;
TX = class(TObject)
  Pad0: array[0..$4-1] of Byte;
  F8: TK;
  Pad1: array[0..$38-1] of Byte;
  F44: TK;
  destructor Destroy; override;
end;
implementation
destructor TX.Destroy;
begin
  F44.Free;
  F8.Free;
  inherited;
end;
end.
