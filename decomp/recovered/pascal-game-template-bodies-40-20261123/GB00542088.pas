unit GB00542088;
interface
type
TW00542088_0 = class;
TV00542088 = class;
TW00542088_2 = class;
TW00542088_3 = class;
TW00542088_4 = class;
TW00542088_0 = class(TObject)

end;
TP00542088 = class(TObject) destructor Destroy; override; end;
TV00542088 = class(TP00542088)
  Pad0: array[0..179] of Byte;
  FB8: TW00542088_0;
  FBC: TW00542088_2;
  FC0: TW00542088_3;
  FC4: TW00542088_4;
  destructor Destroy; override;
end;
TW00542088_2 = class(TObject)

end;
TW00542088_3 = class(TObject)

end;
TW00542088_4 = class(TObject)

end;
implementation
destructor TP00542088.Destroy;
begin end;
destructor TV00542088.Destroy;
begin
  FB8.Free;
  FBC.Free;
  FC0.Free;
  FC4.Free;
  inherited Destroy;
end;
end.
