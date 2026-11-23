unit GB0073B878;
interface
type
TP0073B878 = class(TObject) destructor Destroy; override; end;
TV0073B878 = class(TP0073B878) F4: TObject; procedure dep_0073B8AC; destructor Destroy; override; end;
implementation
destructor TP0073B878.Destroy;
begin end;
procedure TV0073B878.dep_0073B8AC;
begin end;
destructor TV0073B878.Destroy;
begin dep_0073B8AC; F4.Free; inherited Destroy; end;
end.
