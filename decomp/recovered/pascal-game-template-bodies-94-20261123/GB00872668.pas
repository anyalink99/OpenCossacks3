unit GB00872668;
interface
type
TP = class(TObject)
  destructor Destroy; override;
end;
TX = class(TP)
  F4: TObject;
  procedure dep_008726C0;
  destructor Destroy; override;
end;
implementation
destructor TP.Destroy; begin end;
procedure TX.dep_008726C0; begin end;
destructor TX.Destroy;
begin
  dep_008726C0;
  F4.Free;
  inherited Destroy;
end;
end.
