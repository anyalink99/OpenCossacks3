unit GB005DECDC;
interface
type
TV005DECDC = class;
TW005DECDC_1 = class;
TV005DECDC = class(TObject)
  F4: TW005DECDC_1;
  procedure dep_005DED10;
  destructor Destroy; override;
end;
TW005DECDC_1 = class(TObject)

end;
implementation
procedure TV005DECDC.dep_005DED10;
begin end;
destructor TV005DECDC.Destroy;
begin
  dep_005DED10;
  F4.Free;
  inherited Destroy;
end;
end.
