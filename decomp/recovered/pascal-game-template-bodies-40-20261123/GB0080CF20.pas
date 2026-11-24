unit GB0080CF20;
interface
type
TW0080CF20_0 = class;
TV0080CF20 = class;
TW0080CF20_2 = class;
TW0080CF20_0 = class(TObject)

end;
TP0080CF20 = class(TObject) destructor Destroy; override; end;
TV0080CF20 = class(TP0080CF20)
  Pad0: array[0..195] of Byte;
  FC8: TW0080CF20_2;
  Pad1: array[0..23] of Byte;
  FE4: TW0080CF20_0;
  destructor Destroy; override;
end;
TW0080CF20_2 = class(TObject)

end;
implementation
destructor TP0080CF20.Destroy;
begin end;
destructor TV0080CF20.Destroy;
begin
  FE4.Free;
  FC8.Free;
  inherited Destroy;
end;
end.
