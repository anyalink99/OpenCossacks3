unit GB0056E114;
interface
type
TV0056E114 = class;
TP0056E114 = class(TObject) destructor Destroy; override; end;
TV0056E114 = class(TP0056E114)
  procedure dep_0056E140;
  destructor Destroy; override;
end;
implementation
procedure TV0056E114.dep_0056E140;
begin end;
destructor TP0056E114.Destroy;
begin end;
destructor TV0056E114.Destroy;
begin
  dep_0056E140;
  inherited Destroy;
end;
end.
