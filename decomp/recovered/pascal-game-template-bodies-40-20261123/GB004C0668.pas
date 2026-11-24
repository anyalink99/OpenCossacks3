unit GB004C0668;
interface
type
TV004C0668 = class;
TV004C0668 = class(TObject)
  procedure dep_004C0710;
  destructor Destroy; override;
end;
implementation
procedure TV004C0668.dep_004C0710;
begin end;
destructor TV004C0668.Destroy;
begin
  dep_004C0710;
  inherited Destroy;
end;
end.
