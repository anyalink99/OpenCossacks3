unit GB005760C0;
interface
type
TP = class(TObject)
  destructor Destroy; override;
end;
TX = class(TP)
  F4: TObject;
  procedure dep_00576124;
  destructor Destroy; override;
end;
implementation
destructor TP.Destroy; begin end;
procedure TX.dep_00576124; begin end;
destructor TX.Destroy;
begin
  dep_00576124;
  F4.Destroy;
  inherited Destroy;
end;
end.
