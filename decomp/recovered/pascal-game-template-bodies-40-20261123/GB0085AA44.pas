unit GB0085AA44;
interface
type
TW0085AA44_0 = class;
TV0085AA44 = class;
TW0085AA44_2 = class;
TW0085AA44_3 = class;
TW0085AA44_4 = class;
TW0085AA44_5 = class;
TW0085AA44_6 = class;
TW0085AA44_7 = class;
TW0085AA44_8 = class;
TW0085AA44_9 = class;
TW0085AA44_10 = class;
TW0085AA44_11 = class;
TW0085AA44_12 = class;
TW0085AA44_13 = class;
TW0085AA44_14 = class;
TW0085AA44_15 = class;
TW0085AA44_0 = class(TObject)

end;
TP0085AA44 = class(TObject) destructor Destroy; override; end;
TV0085AA44 = class(TP0085AA44)
  Pad0: array[0..67] of Byte;
  F48: TW0085AA44_0;
  F4C: TW0085AA44_2;
  F50: TW0085AA44_3;
  F54: TW0085AA44_4;
  F58: TW0085AA44_5;
  F5C: TW0085AA44_6;
  F60: TW0085AA44_7;
  F64: TW0085AA44_8;
  F68: TW0085AA44_9;
  F6C: TW0085AA44_10;
  F70: TW0085AA44_11;
  F74: TW0085AA44_12;
  F78: TW0085AA44_13;
  F7C: TW0085AA44_14;
  Pad1: array[0..63] of Byte;
  FC0: TW0085AA44_15;
  destructor Destroy; override;
end;
TW0085AA44_2 = class(TObject)

end;
TW0085AA44_3 = class(TObject)

end;
TW0085AA44_4 = class(TObject)

end;
TW0085AA44_5 = class(TObject)

end;
TW0085AA44_6 = class(TObject)

end;
TW0085AA44_7 = class(TObject)

end;
TW0085AA44_8 = class(TObject)

end;
TW0085AA44_9 = class(TObject)

end;
TW0085AA44_10 = class(TObject)

end;
TW0085AA44_11 = class(TObject)

end;
TW0085AA44_12 = class(TObject)

end;
TW0085AA44_13 = class(TObject)

end;
TW0085AA44_14 = class(TObject)

end;
TW0085AA44_15 = class(TObject)

end;
implementation
destructor TP0085AA44.Destroy;
begin end;
destructor TV0085AA44.Destroy;
begin
  F48.Free;
  F4C.Free;
  F50.Free;
  F54.Free;
  F58.Free;
  F5C.Free;
  F60.Free;
  F64.Free;
  F68.Free;
  F6C.Free;
  F70.Free;
  F74.Free;
  F78.Free;
  F7C.Free;
  FC0.Free;
  inherited Destroy;
end;
end.
