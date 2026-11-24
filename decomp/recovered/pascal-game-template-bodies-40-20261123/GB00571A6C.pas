unit GB00571A6C;
interface
type
TV00571A6C = class;
TP00571A6C = class(TObject) destructor Destroy; override; end;
TV00571A6C = class(TP00571A6C)
  procedure dep_00571AE0;
  destructor Destroy; override;
end;
implementation
procedure TV00571A6C.dep_00571AE0;
begin end;
destructor TP00571A6C.Destroy;
begin end;
destructor TV00571A6C.Destroy;
begin
  dep_00571AE0;
  inherited Destroy;
end;
end.
