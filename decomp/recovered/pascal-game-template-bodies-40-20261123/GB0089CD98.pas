unit GB0089CD98;
interface
type
TV0089CD98 = class;
TW0089CD98_1 = class;
TV0089CD98 = class(TObject)
  F4: TW0089CD98_1;
  procedure dep_0089CDCC;
  destructor Destroy; override;
end;
TW0089CD98_1 = class(TObject)

end;
implementation
procedure TV0089CD98.dep_0089CDCC;
begin end;
destructor TV0089CD98.Destroy;
begin
  dep_0089CDCC;
  F4.Free;
  inherited Destroy;
end;
end.
