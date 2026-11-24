unit GB00562CB8;
interface
type
TW00562CB8_0 = class;
TV00562CB8 = class;
TW00562CB8_2 = class;
TW00562CB8_3 = class;
TW00562CB8_4 = class;
TW00562CB8_0 = class(TObject)

end;
TP00562CB8 = class(TObject) destructor Destroy; override; end;
TV00562CB8 = class(TP00562CB8)
  Pad0: array[0..283] of Byte;
  F120: TW00562CB8_0;
  Pad1: array[0..135] of Byte;
  F1AC: TW00562CB8_2;
  Pad2: array[0..3] of Byte;
  F1B4: TW00562CB8_3;
  Pad3: array[0..3] of Byte;
  F1BC: TW00562CB8_4;
  procedure dep_00562C8C;
  destructor Destroy; override;
end;
TW00562CB8_2 = class(TObject)

end;
TW00562CB8_3 = class(TObject)

end;
TW00562CB8_4 = class(TObject)

end;
implementation
procedure TV00562CB8.dep_00562C8C;
begin end;
destructor TP00562CB8.Destroy;
begin end;
destructor TV00562CB8.Destroy;
begin
  F120.Destroy;
  dep_00562C8C;
  F1AC.Destroy;
  F1B4.Destroy;
  F1BC.Free;
  inherited Destroy;
end;
end.
