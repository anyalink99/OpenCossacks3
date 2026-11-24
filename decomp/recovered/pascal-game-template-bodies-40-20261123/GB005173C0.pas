unit GB005173C0;
interface
type
TW005173C0_0 = class;
TV005173C0 = class;
TW005173C0_2 = class;
TW005173C0_3 = class;
TW005173C0_0 = class(TObject)

end;
TV005173C0 = class(TObject)
  Pad0: array[0..19] of Byte;
  F18: TW005173C0_0;
  F1C: TW005173C0_2;
  F20: TW005173C0_3;
  destructor Destroy; override;
end;
TW005173C0_2 = class(TObject)

end;
TW005173C0_3 = class(TObject)

end;
implementation
destructor TV005173C0.Destroy;
begin
  F18.Free;
  F1C.Free;
  F20.Free;
  inherited Destroy;
end;
end.
