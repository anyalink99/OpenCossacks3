unit GB0080B814;
interface
type
TW0080B814_0 = class;
TV0080B814 = class;
TW0080B814_0 = class(TObject)

end;
TP0080B814 = class(TObject) destructor Destroy; override; end;
TV0080B814 = class(TP0080B814)
  Pad0: array[0..11] of Byte;
  F10: TW0080B814_0;
  destructor Destroy; override;
end;
implementation
destructor TP0080B814.Destroy;
begin end;
destructor TV0080B814.Destroy;
begin
  F10.Destroy;
  inherited Destroy;
end;
end.
