unit GB0073015C;
interface
type
TP = class(TObject)
  destructor Destroy; override;
end;
TX = class(TP)
  Pad0: array[0..$8-$4-1] of Byte;
  F8: Pointer;
  destructor Destroy; override;
end;
implementation
destructor TP.Destroy; begin end;
destructor TX.Destroy;
begin
  F8 := nil;
  inherited Destroy;
end;
end.
