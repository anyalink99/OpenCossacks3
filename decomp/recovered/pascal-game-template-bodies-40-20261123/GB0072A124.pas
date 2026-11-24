unit GB0072A124;
interface
type
TW0072A124_0 = class;
TV0072A124 = class;
TW0072A124_0 = class(TObject)

end;
TP0072A124 = class(TObject) destructor Destroy; override; end;
TV0072A124 = class(TP0072A124)
  Pad0: array[0..11] of Byte;
  F10: TW0072A124_0;
  destructor Destroy; override;
end;
implementation
destructor TP0072A124.Destroy;
begin end;
destructor TV0072A124.Destroy;
begin
  F10.Destroy;
  inherited Destroy;
end;
end.
