unit GB00730468;
interface
type
TP = class(TObject)
  destructor Destroy; override;
end;
TX = class(TP)
  Pad0: array[0..$5C-$4-1] of Byte;
  F5C: TObject;
  destructor Destroy; override;
end;
implementation
destructor TP.Destroy; begin end;
destructor TX.Destroy;
begin
  F5C.Destroy;
  inherited Destroy;
end;
end.
