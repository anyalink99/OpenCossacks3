unit GB007C3498;
interface
type
TV007C3498 = class;
TP007C3498 = class(TObject) destructor Destroy; override; end;
TV007C3498 = class(TP007C3498)
  procedure dep_007C37B4(P0: Integer);
  destructor Destroy; override;
end;
implementation
procedure TV007C3498.dep_007C37B4(P0: Integer);
begin end;
destructor TP007C3498.Destroy;
begin end;
destructor TV007C3498.Destroy;
begin
  dep_007C37B4(0);
  inherited Destroy;
end;
end.
