unit GB0052E704;
interface
type
TV0052E704 = class;
TW0052E704_1 = class;
TV0052E704 = class(TObject)
  F4: TW0052E704_1;
  procedure dep_0052E738;
  destructor Destroy; override;
end;
TW0052E704_1 = class(TObject)

end;
implementation
procedure TV0052E704.dep_0052E738;
begin end;
destructor TV0052E704.Destroy;
begin
  dep_0052E738;
  F4.Free;
  inherited Destroy;
end;
end.
