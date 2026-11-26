unit GB0084A448;
interface
type
TP = class(TObject)
  destructor Destroy; override;
end;
TX = class(TP)
  Pad0: array[0..$C-$4-1] of Byte;
  FC: TObject;
  procedure dep_0084D080;
  destructor Destroy; override;
end;
implementation
destructor TP.Destroy; begin end;
procedure TX.dep_0084D080; begin end;
destructor TX.Destroy;
begin
  FC.Destroy;
  dep_0084D080;
  inherited Destroy;
end;
end.
