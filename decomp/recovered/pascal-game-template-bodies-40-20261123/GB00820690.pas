unit GB00820690;
interface
type
TV00820690 = class;
TP00820690 = class(TObject) destructor Destroy; override; end;
TV00820690 = class(TP00820690)
  procedure dep_00820BD4(P0: Byte);
  destructor Destroy; override;
end;
implementation
procedure TV00820690.dep_00820BD4(P0: Byte);
begin end;
destructor TP00820690.Destroy;
begin end;
destructor TV00820690.Destroy;
begin
  dep_00820BD4(1);
  inherited Destroy;
end;
end.
