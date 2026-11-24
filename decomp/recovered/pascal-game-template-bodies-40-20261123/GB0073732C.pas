unit GB0073732C;
interface
type
TW0073732C_0 = class;
TV0073732C = class;
TW0073732C_2 = class;
TW0073732C_3 = class;
TW0073732C_4 = class;
TW0073732C_5 = class;
TW0073732C_6 = class;
TW0073732C_0 = class(TObject)

end;
TV0073732C = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: TW0073732C_0;
  F10: TW0073732C_2;
  F14: TW0073732C_3;
  F18: TW0073732C_4;
  F1C: TW0073732C_5;
  F20: TW0073732C_6;
  destructor Destroy; override;
end;
TW0073732C_2 = class(TObject)

end;
TW0073732C_3 = class(TObject)

end;
TW0073732C_4 = class(TObject)

end;
TW0073732C_5 = class(TObject)

end;
TW0073732C_6 = class(TObject)

end;
implementation
destructor TV0073732C.Destroy;
begin
  FC.Free;
  F10.Free;
  F14.Free;
  F18.Free;
  F1C.Free;
  F20.Free;
  inherited Destroy;
end;
end.
