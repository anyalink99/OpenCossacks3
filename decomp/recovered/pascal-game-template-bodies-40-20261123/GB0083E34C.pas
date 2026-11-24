unit GB0083E34C;
interface
type
TV0083E34C = class;
TP0083E34C = class(TObject) destructor Destroy; override; end;
TV0083E34C = class(TP0083E34C)
  procedure dep_0083E2EC(P0: Integer);
  destructor Destroy; override;
end;
implementation
procedure TV0083E34C.dep_0083E2EC(P0: Integer);
begin end;
destructor TP0083E34C.Destroy;
begin end;
destructor TV0083E34C.Destroy;
begin
  dep_0083E2EC(0);
  inherited Destroy;
end;
end.
