unit GB0058CF38;
interface
type
TW0058CF38_0 = class;
TV0058CF38 = class;
TW0058CF38_2 = class;
TW0058CF38_3 = class;
TW0058CF38_4 = class;
TW0058CF38_5 = class;
TW0058CF38_6 = class;
TW0058CF38_0 = class(TObject)

end;
TP0058CF38 = class(TObject) destructor Destroy; override; end;
TV0058CF38 = class(TP0058CF38)
  Pad0: array[0..155] of Byte;
  FA0: TW0058CF38_5;
  Pad1: array[0..15] of Byte;
  FB4: TW0058CF38_0;
  FB8: TW0058CF38_2;
  Pad2: array[0..7] of Byte;
  FC4: TW0058CF38_3;
  Pad3: array[0..7] of Byte;
  FD0: TW0058CF38_6;
  destructor Destroy; override;
end;
TW0058CF38_2 = class(TObject)

end;
TW0058CF38_3 = class(TObject)

end;
TW0058CF38_4 = class(TObject)

end;
TW0058CF38_5 = class(TObject)
  Pad0: array[0..51] of Byte;
  F38: TW0058CF38_4;
end;
TW0058CF38_6 = class(TObject)

end;
implementation
destructor TP0058CF38.Destroy;
begin end;
destructor TV0058CF38.Destroy;
begin
  FB4.Free;
  FB8.Free;
  FC4.Free;
  FA0.F38.Free;
  FD0.Free;
  inherited Destroy;
end;
end.
