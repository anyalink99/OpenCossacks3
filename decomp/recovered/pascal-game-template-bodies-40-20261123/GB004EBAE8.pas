unit GB004EBAE8;
interface
type
TW004EBAE8_0 = class;
TV004EBAE8 = class;
TW004EBAE8_2 = class;
TW004EBAE8_3 = class;
TW004EBAE8_4 = class;
TW004EBAE8_5 = class;
TW004EBAE8_6 = class;
TW004EBAE8_7 = class;
TW004EBAE8_8 = class;
TW004EBAE8_0 = class(TObject)

end;
TP004EBAE8 = class(TObject) destructor Destroy; override; end;
TV004EBAE8 = class(TP004EBAE8)
  Pad0: array[0..19] of Byte;
  F18: TW004EBAE8_6;
  Pad1: array[0..7] of Byte;
  F24: TW004EBAE8_7;
  Pad2: array[0..15] of Byte;
  F38: TW004EBAE8_2;
  F3C: TW004EBAE8_3;
  F40: TW004EBAE8_4;
  F44: TW004EBAE8_5;
  Pad3: array[0..139] of Byte;
  FD4: TW004EBAE8_0;
  Pad4: array[0..3] of Byte;
  FDC: TW004EBAE8_8;
  procedure dep_004ED22C;
  destructor Destroy; override;
end;
TW004EBAE8_2 = class(TObject)

end;
TW004EBAE8_3 = class(TObject)

end;
TW004EBAE8_4 = class(TObject)

end;
TW004EBAE8_5 = class(TObject)

end;
TW004EBAE8_6 = class(TObject)

end;
TW004EBAE8_7 = class(TObject)

end;
TW004EBAE8_8 = class(TObject)

end;
implementation
procedure TV004EBAE8.dep_004ED22C;
begin end;
destructor TP004EBAE8.Destroy;
begin end;
destructor TV004EBAE8.Destroy;
begin
  FD4.Free;
  F38.Free;
  F3C.Free;
  F40.Free;
  F44.Free;
  dep_004ED22C;
  F18.Free;
  F24.Free;
  FDC.Free;
  inherited Destroy;
end;
end.
