unit GB004EEBB4;
interface
type
TV004EEBB4 = class;
TW004EEBB4_1 = class;
TV004EEBB4 = class(TObject)
  F4: TW004EEBB4_1;
  procedure dep_004EEC28;
  destructor Destroy; override;
end;
TW004EEBB4_1 = class(TObject)

end;
implementation
procedure TV004EEBB4.dep_004EEC28;
begin end;
destructor TV004EEBB4.Destroy;
begin
  dep_004EEC28;
  F4.Free;
  inherited Destroy;
end;
end.
