unit GB00848C60;
interface
type
TW00848C60_0 = class;
TV00848C60 = class;
TW00848C60_2 = class;
TW00848C60_3 = class;
TW00848C60_0 = class(TObject)

end;
TP00848C60 = class(TObject) destructor Destroy; override; end;
TV00848C60 = class(TP00848C60)
  Pad0: array[0..31] of Byte;
  F24: TW00848C60_0;
  F28: TW00848C60_2;
  F2C: TW00848C60_3;
  destructor Destroy; override;
end;
TW00848C60_2 = class(TObject)

end;
TW00848C60_3 = class(TObject)

end;
implementation
destructor TP00848C60.Destroy;
begin end;
destructor TV00848C60.Destroy;
begin
  F24.Destroy;
  F28.Destroy;
  F2C.Destroy;
  inherited Destroy;
end;
end.
