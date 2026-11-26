unit GB0082E244;
interface
type
TP = class(TObject)
  destructor Destroy; override;
end;
TX = class(TP)
  Pad0: array[0..$10-$4-1] of Byte;
  F10: TObject;
  F14: TObject;
  destructor Destroy; override;
end;
implementation
destructor TP.Destroy; begin end;
destructor TX.Destroy;
begin
  F10.Free;
  F10 := nil;
  F14.Free;
  F14 := nil;
  inherited Destroy;
end;
end.
