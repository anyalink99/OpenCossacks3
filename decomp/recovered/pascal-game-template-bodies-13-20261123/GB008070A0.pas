unit GB008070A0;
interface
type
TP008070A0 = class(TObject) destructor Destroy; override; end;
TV008070A0 = class(TP008070A0)   destructor Destroy; override; end;
implementation
destructor TP008070A0.Destroy;
begin end;
destructor TV008070A0.Destroy;
begin inherited Destroy; end;
end.
