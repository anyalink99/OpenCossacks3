unit GB004CF15C;
interface
type
TV004CF15C = class;
TP004CF15C = class(TObject) destructor Destroy; override; end;
TV004CF15C = class(TP004CF15C)
  procedure dep_004CF338(P0: Integer);
  destructor Destroy; override;
end;
implementation
procedure TV004CF15C.dep_004CF338(P0: Integer);
begin end;
destructor TP004CF15C.Destroy;
begin end;
destructor TV004CF15C.Destroy;
begin
  dep_004CF338(0);
  inherited Destroy;
end;
end.
