unit GB005F49A8;
interface
type
TV005F49A8 = class;
TW005F49A8_1 = class;
TW005F49A8_2 = class;
TW005F49A8_3 = class;
TW005F49A8_4 = class;
TP005F49A8 = class(TObject) destructor Destroy; override; end;
TV005F49A8 = class(TP005F49A8)
  Pad0: array[0..611] of Byte;
  F268: TW005F49A8_3;
  F26C: TW005F49A8_4;
  F270: TW005F49A8_2;
  Pad1: array[0..59] of Byte;
  F2B0: TW005F49A8_1;
  procedure dep_005F6128;
  destructor Destroy; override;
end;
TW005F49A8_1 = class(TObject)

end;
TW005F49A8_2 = class(TObject)

end;
TW005F49A8_3 = class(TObject)

end;
TW005F49A8_4 = class(TObject)

end;
implementation
procedure TV005F49A8.dep_005F6128;
begin end;
destructor TP005F49A8.Destroy;
begin end;
destructor TV005F49A8.Destroy;
begin
  dep_005F6128;
  F2B0.Free;
  F270.Free;
  F268.Free;
  F26C.Free;
  inherited Destroy;
end;
end.
