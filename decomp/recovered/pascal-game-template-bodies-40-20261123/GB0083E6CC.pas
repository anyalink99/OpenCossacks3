unit GB0083E6CC;
interface
type
TW0083E6CC_0 = class;
TV0083E6CC = class;
TW0083E6CC_2 = class;
TW0083E6CC_3 = class;
TW0083E6CC_4 = class;
TW0083E6CC_5 = class;
TW0083E6CC_0 = class(TObject)

end;
TP0083E6CC = class(TObject) destructor Destroy; override; end;
TV0083E6CC = class(TP0083E6CC)
  Pad0: array[0..15] of Byte;
  F14: TW0083E6CC_0;
  Pad1: array[0..3] of Byte;
  F1C: TW0083E6CC_2;
  F20: TW0083E6CC_3;
  F24: TW0083E6CC_4;
  F28: TW0083E6CC_5;
  destructor Destroy; override;
end;
TW0083E6CC_2 = class(TObject)

end;
TW0083E6CC_3 = class(TObject)

end;
TW0083E6CC_4 = class(TObject)

end;
TW0083E6CC_5 = class(TObject)

end;
implementation
destructor TP0083E6CC.Destroy;
begin end;
destructor TV0083E6CC.Destroy;
begin
  F14.Destroy;
  F1C.Destroy;
  F20.Destroy;
  F24.Destroy;
  F28.Destroy;
  inherited Destroy;
end;
end.
