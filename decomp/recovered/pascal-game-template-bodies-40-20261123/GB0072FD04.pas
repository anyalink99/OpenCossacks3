unit GB0072FD04;
interface
type
TW0072FD04_0 = class;
TV0072FD04 = class;
TW0072FD04_0 = class(TObject)

end;
TP0072FD04 = class(TObject) destructor Destroy; override; end;
TV0072FD04 = class(TP0072FD04)
  Pad0: array[0..19] of Byte;
  F18: TW0072FD04_0;
  destructor Destroy; override;
end;
implementation
destructor TP0072FD04.Destroy;
begin end;
destructor TV0072FD04.Destroy;
begin
  F18.Destroy;
  inherited Destroy;
end;
end.
