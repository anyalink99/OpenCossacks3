unit GB00585940;
interface
type
TP = class(TObject)
  destructor Destroy; override;
end;
TX = class(TP)
  F4: TObject;
  procedure dep_005859E4;
  destructor Destroy; override;
end;
implementation
destructor TP.Destroy; begin end;
procedure TX.dep_005859E4; begin end;
destructor TX.Destroy;
begin
  dep_005859E4;
  F4.Free;
  inherited Destroy;
end;
end.
