unit GB00620494;
interface
type
TP00620494 = class(TObject) destructor Destroy; override; end;
TV00620494 = class(TP00620494)   destructor Destroy; override; end;
implementation
destructor TP00620494.Destroy;
begin end;
destructor TV00620494.Destroy;
begin inherited Destroy; end;
end.
