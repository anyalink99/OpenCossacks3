unit GB005F7198;
interface
type
TW005F7198_0 = class;
TV005F7198 = class;
TW005F7198_2 = class;
TW005F7198_3 = class;
TW005F7198_4 = class;
TW005F7198_5 = class;
TW005F7198_6 = class;
TW005F7198_7 = class;
TW005F7198_8 = class;
TW005F7198_9 = class;
TW005F7198_0 = class(TObject)

end;
TP005F7198 = class(TObject) destructor Destroy; override; end;
TV005F7198 = class(TP005F7198)
  Pad0: array[0..387] of Byte;
  F188: TW005F7198_0;
  F18C: TW005F7198_2;
  F190: TW005F7198_3;
  F194: TW005F7198_4;
  F198: TW005F7198_5;
  F19C: TW005F7198_6;
  F1A0: TW005F7198_7;
  F1A4: TW005F7198_8;
  F1A8: TW005F7198_9;
  destructor Destroy; override;
end;
TW005F7198_2 = class(TObject)

end;
TW005F7198_3 = class(TObject)

end;
TW005F7198_4 = class(TObject)

end;
TW005F7198_5 = class(TObject)

end;
TW005F7198_6 = class(TObject)

end;
TW005F7198_7 = class(TObject)

end;
TW005F7198_8 = class(TObject)

end;
TW005F7198_9 = class(TObject)

end;
implementation
destructor TP005F7198.Destroy;
begin end;
destructor TV005F7198.Destroy;
begin
  F188.Free;
  F18C.Free;
  F190.Free;
  F194.Free;
  F198.Free;
  F19C.Free;
  F1A0.Free;
  F1A4.Free;
  F1A8.Free;
  inherited Destroy;
end;
end.
