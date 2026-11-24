unit GB005E2A88;
interface
type
TW005E2A88_0 = class;
TV005E2A88 = class;
TW005E2A88_2 = class;
TW005E2A88_3 = class;
TW005E2A88_4 = class;
TW005E2A88_5 = class;
TW005E2A88_6 = class;
TW005E2A88_0 = class(TObject)

end;
TP005E2A88 = class(TObject) destructor Destroy; override; end;
TV005E2A88 = class(TP005E2A88)
  Pad0: array[0..43] of Byte;
  F30: TW005E2A88_4;
  Pad1: array[0..3] of Byte;
  F38: TW005E2A88_5;
  F3C: TW005E2A88_6;
  Pad2: array[0..11] of Byte;
  F4C: TW005E2A88_3;
  Pad3: array[0..3] of Byte;
  F54: TW005E2A88_2;
  Pad4: array[0..11] of Byte;
  F64: TW005E2A88_0;
  destructor Destroy; override;
end;
TW005E2A88_2 = class(TObject)

end;
TW005E2A88_3 = class(TObject)

end;
TW005E2A88_4 = class(TObject)

end;
TW005E2A88_5 = class(TObject)
  procedure dep_0089E1B4;
end;
TW005E2A88_6 = class(TObject)

end;
implementation
procedure TW005E2A88_5.dep_0089E1B4;
begin end;
destructor TP005E2A88.Destroy;
begin end;
destructor TV005E2A88.Destroy;
begin
  F64.Free;
  F54.Free;
  F4C.Free;
  F30.Free;
  F38.dep_0089E1B4;
  F3C.Free;
  inherited Destroy;
end;
end.
