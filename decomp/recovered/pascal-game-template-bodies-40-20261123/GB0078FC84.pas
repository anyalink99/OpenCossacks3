unit GB0078FC84;
interface
type
TV0078FC84 = class;
TW0078FC84_1 = class;
TW0078FC84_2 = class;
TW0078FC84_3 = class;
TW0078FC84_4 = class;
TW0078FC84_5 = class;
TW0078FC84_6 = class;
TW0078FC84_7 = class;
TW0078FC84_8 = class;
TW0078FC84_9 = class;
TW0078FC84_10 = class;
TW0078FC84_11 = class;
TW0078FC84_12 = class;
TW0078FC84_13 = class;
TW0078FC84_14 = class;
TW0078FC84_15 = class;
TW0078FC84_16 = class;
TW0078FC84_17 = class;
TP0078FC84 = class(TObject) destructor Destroy; override; end;
TV0078FC84 = class(TP0078FC84)
  Pad0: array[0..43] of Byte;
  F30: TW0078FC84_2;
  Pad1: array[0..15] of Byte;
  F44: TW0078FC84_1;
  F48: TW0078FC84_3;
  F4C: TW0078FC84_4;
  F50: TW0078FC84_5;
  F54: TW0078FC84_6;
  F58: TW0078FC84_7;
  F5C: TW0078FC84_8;
  F60: TW0078FC84_9;
  F64: TW0078FC84_10;
  F68: TW0078FC84_11;
  F6C: TW0078FC84_12;
  F70: TW0078FC84_13;
  F74: TW0078FC84_14;
  F78: TW0078FC84_15;
  F7C: TW0078FC84_16;
  Pad2: array[0..7] of Byte;
  F88: TW0078FC84_17;
  procedure dep_0078FA64;
  procedure dep_0078FFB0;
  destructor Destroy; override;
end;
TW0078FC84_1 = class(TObject)

end;
TW0078FC84_2 = class(TObject)

end;
TW0078FC84_3 = class(TObject)

end;
TW0078FC84_4 = class(TObject)

end;
TW0078FC84_5 = class(TObject)

end;
TW0078FC84_6 = class(TObject)

end;
TW0078FC84_7 = class(TObject)

end;
TW0078FC84_8 = class(TObject)

end;
TW0078FC84_9 = class(TObject)

end;
TW0078FC84_10 = class(TObject)

end;
TW0078FC84_11 = class(TObject)

end;
TW0078FC84_12 = class(TObject)

end;
TW0078FC84_13 = class(TObject)

end;
TW0078FC84_14 = class(TObject)

end;
TW0078FC84_15 = class(TObject)

end;
TW0078FC84_16 = class(TObject)

end;
TW0078FC84_17 = class(TObject)
  procedure dep_0089E1B4;
end;
implementation
procedure TV0078FC84.dep_0078FA64;
begin end;
procedure TV0078FC84.dep_0078FFB0;
begin end;
procedure TW0078FC84_17.dep_0089E1B4;
begin end;
destructor TP0078FC84.Destroy;
begin end;
destructor TV0078FC84.Destroy;
begin
  dep_0078FA64;
  dep_0078FFB0;
  F44.Destroy;
  F30.Destroy;
  F48.Destroy;
  F4C.Destroy;
  F50.Destroy;
  F54.Destroy;
  F58.Destroy;
  F5C.Destroy;
  F60.Destroy;
  F64.Destroy;
  F68.Destroy;
  F6C.Destroy;
  F70.Destroy;
  F74.Destroy;
  F78.Destroy;
  F7C.Destroy;
  F88.dep_0089E1B4;
  inherited Destroy;
end;
end.
