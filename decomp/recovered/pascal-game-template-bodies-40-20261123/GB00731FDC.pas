unit GB00731FDC;
interface
type
TV00731FDC = class;
TW00731FDC_1 = class;
TW00731FDC_2 = class;
TW00731FDC_3 = class;
TW00731FDC_4 = class;
TW00731FDC_5 = class;
TP00731FDC = class(TObject) destructor Destroy; override; end;
TV00731FDC = class(TP00731FDC)
  Pad0: array[0..239] of Byte;
  FF4: TW00731FDC_3;
  FF8: TW00731FDC_2;
  FFC: TW00731FDC_1;
  Pad1: array[0..51] of Byte;
  F134: TW00731FDC_4;
  F138: TW00731FDC_5;
  procedure dep_005B5190;
  destructor Destroy; override;
end;
TW00731FDC_1 = class(TObject)
  procedure dep_0089E1B4;
end;
TW00731FDC_2 = class(TObject)
  procedure dep_0089E1B4;
end;
TW00731FDC_3 = class(TObject)
  procedure dep_005B3D2C;
end;
TW00731FDC_4 = class(TObject)

end;
TW00731FDC_5 = class(TObject)

end;
implementation
procedure TV00731FDC.dep_005B5190;
begin end;
procedure TW00731FDC_1.dep_0089E1B4;
begin end;
procedure TW00731FDC_2.dep_0089E1B4;
begin end;
procedure TW00731FDC_3.dep_005B3D2C;
begin end;
destructor TP00731FDC.Destroy;
begin end;
destructor TV00731FDC.Destroy;
begin
  dep_005B5190;
  FFC.dep_0089E1B4;
  FF8.dep_0089E1B4;
  FF4.dep_005B3D2C;
  F134.Free;
  F138.Free;
  inherited Destroy;
end;
end.
