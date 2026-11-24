unit GB0055B7CC;
interface
type
TV0055B7CC = class;
TW0055B7CC_1 = class;
TW0055B7CC_2 = class;
TW0055B7CC_3 = class;
TV0055B7CC = class(TObject)
  F4: TW0055B7CC_1;
  F8: TW0055B7CC_2;
  FC: TW0055B7CC_3;
  procedure dep_0055B810;
  destructor Destroy; override;
end;
TW0055B7CC_1 = class(TObject)

end;
TW0055B7CC_2 = class(TObject)

end;
TW0055B7CC_3 = class(TObject)

end;
implementation
procedure TV0055B7CC.dep_0055B810;
begin end;
destructor TV0055B7CC.Destroy;
begin
  dep_0055B810;
  F4.Free;
  F8.Free;
  FC.Free;
  inherited Destroy;
end;
end.
