unit GB00762F1C;
interface
type
TW00762F1C_0 = class;
TV00762F1C = class;
TW00762F1C_2 = class;
TW00762F1C_3 = class;
TW00762F1C_4 = class;
TW00762F1C_5 = class;
TW00762F1C_6 = class;
TW00762F1C_0 = class(TObject)

end;
TP00762F1C = class(TObject) destructor Destroy; override; end;
TV00762F1C = class(TP00762F1C)
  Pad0: array[0..195] of Byte;
  FC8: TW00762F1C_0;
  FCC: TW00762F1C_2;
  FD0: TW00762F1C_3;
  FD4: TW00762F1C_4;
  FD8: TW00762F1C_5;
  FDC: TW00762F1C_6;
  destructor Destroy; override;
end;
TW00762F1C_2 = class(TObject)

end;
TW00762F1C_3 = class(TObject)

end;
TW00762F1C_4 = class(TObject)

end;
TW00762F1C_5 = class(TObject)

end;
TW00762F1C_6 = class(TObject)

end;
implementation
destructor TP00762F1C.Destroy;
begin end;
destructor TV00762F1C.Destroy;
begin
  FC8.Free;
  FCC.Free;
  FD0.Free;
  FD4.Free;
  FD8.Free;
  FDC.Free;
  inherited Destroy;
end;
end.
