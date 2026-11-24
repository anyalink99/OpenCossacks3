unit GB0057CFF4;
interface
type
TV0057CFF4 = class;
TP0057CFF4 = class(TObject) destructor Destroy; override; end;
TV0057CFF4 = class(TP0057CFF4)
  procedure dep_0057D020;
  destructor Destroy; override;
end;
implementation
procedure TV0057CFF4.dep_0057D020;
begin end;
destructor TP0057CFF4.Destroy;
begin end;
destructor TV0057CFF4.Destroy;
begin
  dep_0057D020;
  inherited Destroy;
end;
end.
