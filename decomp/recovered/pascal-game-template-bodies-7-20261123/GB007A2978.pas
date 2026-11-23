unit GB007A2978;
interface
type
TP007A2978 = class(TObject) destructor Destroy; override; end;
TV007A2978 = class(TP007A2978)  destructor Destroy; override; end;
implementation
destructor TP007A2978.Destroy;
begin end;
destructor TV007A2978.Destroy;
begin  inherited Destroy; end;
end.
