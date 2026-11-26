unit GB0053C2D8;
interface
type
TP = class(TObject)
  destructor Destroy; override;
end;
TX = class(TP)
  Pad0: array[0..$30-$4-1] of Byte;
  F30: TObject;
  Pad1: array[0..$3C-$34-1] of Byte;
  F3C: TObject;
  Pad2: array[0..$4C-$40-1] of Byte;
  F4C: TObject;
  destructor Destroy; override;
end;
implementation
destructor TP.Destroy; begin end;
destructor TX.Destroy;
begin
  inherited Destroy;
  F30.Free;
  F3C.Free;
  F4C.Free;
end;
end.
