unit GB006EBC98;
interface
type
TV006EBC98 = class;
TW006EBC98_1 = class;
TP006EBC98 = class(TObject) destructor Destroy; override; end;
TV006EBC98 = class(TP006EBC98)
  Pad0: array[0..67] of Byte;
  F48: TW006EBC98_1;
  destructor Destroy; override;
end;
TW006EBC98_1 = class(TObject)
  procedure dep_0089E1B4;
end;
implementation
procedure TW006EBC98_1.dep_0089E1B4;
begin end;
destructor TP006EBC98.Destroy;
begin end;
destructor TV006EBC98.Destroy;
begin
  F48.dep_0089E1B4;
  inherited Destroy;
end;
end.
