unit GB005E0B74;
interface
type
TP = class(TObject)
  destructor Destroy; override;
end;
TX = class(TP)
  Pad0: array[0..$6C-$4-1] of Byte;
  F6C: TObject;
  destructor Destroy; override;
end;
implementation
destructor TP.Destroy; begin end;
destructor TX.Destroy;
begin
  F6C.Free;
  inherited Destroy;
end;
end.
