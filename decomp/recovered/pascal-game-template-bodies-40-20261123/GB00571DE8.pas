unit GB00571DE8;
interface
type
TV00571DE8 = class;
TP00571DE8 = class(TObject) destructor Destroy; override; end;
TV00571DE8 = class(TP00571DE8)
  procedure dep_005721CC;
  destructor Destroy; override;
end;
implementation
procedure TV00571DE8.dep_005721CC;
begin end;
destructor TP00571DE8.Destroy;
begin end;
destructor TV00571DE8.Destroy;
begin
  dep_005721CC;
  inherited Destroy;
end;
end.
