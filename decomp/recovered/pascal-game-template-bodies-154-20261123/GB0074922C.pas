unit GB0074922C;
interface
type
TK = class(TObject)
  destructor Destroy; override;
end;
TP = class(TObject)
  destructor Destroy; override;
end;
TX = class(TP)
  Pad0: array[0..$C-5] of Byte;
  FC: TK;
  destructor Destroy; override;
end;
implementation
destructor TK.Destroy; begin end;
destructor TP.Destroy; begin end;
destructor TX.Destroy;
begin
  if FC <> nil then FC.Destroy;
  inherited;
end;
end.
