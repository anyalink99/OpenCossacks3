unit GB0087EB10;
interface
type
TV0087EB10 = class;
TW0087EB10_1 = class;
TW0087EB10_2 = class;
TW0087EB10_3 = class;
TW0087EB10_4 = class;
TW0087EB10_5 = class;
TP0087EB10 = class(TObject) destructor Destroy; override; end;
TV0087EB10 = class(TP0087EB10)
  Pad0: array[0..15] of Byte;
  F14: TW0087EB10_4;
  Pad1: array[0..3] of Byte;
  F1C: TW0087EB10_5;
  Pad2: array[0..15] of Byte;
  F30: TW0087EB10_1;
  F34: TW0087EB10_2;
  F38: TW0087EB10_3;
  procedure dep_0088047C(P0: Integer);
  destructor Destroy; override;
end;
TW0087EB10_1 = class(TObject)

end;
TW0087EB10_2 = class(TObject)

end;
TW0087EB10_3 = class(TObject)

end;
TW0087EB10_4 = class(TObject)

end;
TW0087EB10_5 = class(TObject)

end;
implementation
procedure TV0087EB10.dep_0088047C(P0: Integer);
begin end;
destructor TP0087EB10.Destroy;
begin end;
destructor TV0087EB10.Destroy;
begin
  dep_0088047C(0);
  F30.Free;
  F34.Free;
  F38.Free;
  F14.Free;
  F1C.Free;
  inherited Destroy;
end;
end.
