unit GB008CF314;
interface
type
TP008CF314 = class(TObject) destructor Destroy; override; end;
TV008CF314 = class(TP008CF314) destructor Destroy; override; end;
implementation
destructor TP008CF314.Destroy;
begin end;
destructor TV008CF314.Destroy;
begin
  inherited Destroy;
end;
end.
