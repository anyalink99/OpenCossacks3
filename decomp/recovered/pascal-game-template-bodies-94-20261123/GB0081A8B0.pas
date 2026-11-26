unit GB0081A8B0;
interface
type
TP = class(TObject)
  destructor Destroy; override;
end;
TX = class(TP)
  Pad0: array[0..$8-$4-1] of Byte;
  F8: TObject;
  destructor Destroy; override;
end;
implementation
destructor TP.Destroy; begin end;
destructor TX.Destroy;
begin
  if F8 <> nil then F8.Free;
  inherited Destroy;
end;
end.
