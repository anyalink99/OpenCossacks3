unit GB0056A7E4;
interface
type
TV0056A7E4 = class;
TW0056A7E4_1 = class;
TW0056A7E4_2 = class;
TV0056A7E4 = class(TObject)
  F4: TW0056A7E4_1;
  F8: TW0056A7E4_2;
  procedure dep_0056A820;
  destructor Destroy; override;
end;
TW0056A7E4_1 = class(TObject)

end;
TW0056A7E4_2 = class(TObject)

end;
implementation
procedure TV0056A7E4.dep_0056A820;
begin end;
destructor TV0056A7E4.Destroy;
begin
  dep_0056A820;
  F4.Free;
  F8.Free;
  inherited Destroy;
end;
end.
