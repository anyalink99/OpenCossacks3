unit GB004CC9E0;
interface
type
TV004CC9E0 = class;
TP004CC9E0 = class(TObject) destructor Destroy; override; end;
TV004CC9E0 = class(TP004CC9E0)
  procedure dep_004CC92C(P0: Integer);
  destructor Destroy; override;
end;
implementation
procedure TV004CC9E0.dep_004CC92C(P0: Integer);
begin end;
destructor TP004CC9E0.Destroy;
begin end;
destructor TV004CC9E0.Destroy;
begin
  dep_004CC92C(0);
  inherited Destroy;
end;
end.
