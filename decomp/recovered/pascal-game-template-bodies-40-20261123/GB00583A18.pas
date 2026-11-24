unit GB00583A18;
interface
type
TW00583A18_0 = class;
TV00583A18 = class;
TW00583A18_2 = class;
TW00583A18_3 = class;
TW00583A18_4 = class;
TW00583A18_5 = class;
TW00583A18_6 = class;
TW00583A18_7 = class;
TW00583A18_8 = class;
TW00583A18_9 = class;
TW00583A18_10 = class;
TW00583A18_11 = class;
TW00583A18_12 = class;
TW00583A18_0 = class(TObject)

end;
TP00583A18 = class(TObject) destructor Destroy; override; end;
TV00583A18 = class(TP00583A18)
  Pad0: array[0..187] of Byte;
  FC0: TW00583A18_2;
  FC4: TW00583A18_3;
  FC8: TW00583A18_4;
  FCC: TW00583A18_5;
  FD0: TW00583A18_6;
  FD4: TW00583A18_7;
  FD8: TW00583A18_8;
  FDC: TW00583A18_0;
  FE0: TW00583A18_9;
  FE4: TW00583A18_10;
  FE8: TW00583A18_11;
  FEC: TW00583A18_12;
  destructor Destroy; override;
end;
TW00583A18_2 = class(TObject)

end;
TW00583A18_3 = class(TObject)

end;
TW00583A18_4 = class(TObject)

end;
TW00583A18_5 = class(TObject)

end;
TW00583A18_6 = class(TObject)

end;
TW00583A18_7 = class(TObject)

end;
TW00583A18_8 = class(TObject)

end;
TW00583A18_9 = class(TObject)

end;
TW00583A18_10 = class(TObject)

end;
TW00583A18_11 = class(TObject)

end;
TW00583A18_12 = class(TObject)

end;
implementation
destructor TP00583A18.Destroy;
begin end;
destructor TV00583A18.Destroy;
begin
  FDC.Free;
  FC0.Free;
  FC4.Free;
  FC8.Free;
  FCC.Free;
  FD0.Free;
  FD4.Free;
  FD8.Free;
  FE0.Free;
  FE4.Free;
  FE8.Free;
  FEC.Free;
  inherited Destroy;
end;
end.
