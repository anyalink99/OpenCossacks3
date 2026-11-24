unit GB0059A2C4;
interface
type
TW0059A2C4_0 = class;
TV0059A2C4 = class;
TW0059A2C4_2 = class;
TW0059A2C4_3 = class;
TW0059A2C4_4 = class;
TW0059A2C4_5 = class;
TW0059A2C4_0 = class(TObject)

end;
TP0059A2C4 = class(TObject) destructor Destroy; override; end;
TV0059A2C4 = class(TP0059A2C4)
  Pad0: array[0..159] of Byte;
  FA4: TW0059A2C4_3;
  Pad1: array[0..7] of Byte;
  FB0: TW0059A2C4_0;
  FB4: TW0059A2C4_2;
  Pad2: array[0..63] of Byte;
  FF8: TW0059A2C4_4;
  FFC: TW0059A2C4_5;
  destructor Destroy; override;
end;
TW0059A2C4_2 = class(TObject)

end;
TW0059A2C4_3 = class(TObject)

end;
TW0059A2C4_4 = class(TObject)

end;
TW0059A2C4_5 = class(TObject)

end;
implementation
destructor TP0059A2C4.Destroy;
begin end;
destructor TV0059A2C4.Destroy;
begin
  FB0.Destroy;
  FB4.Destroy;
  FA4.Free;
  FF8.Destroy;
  FFC.Destroy;
  inherited Destroy;
end;
end.
