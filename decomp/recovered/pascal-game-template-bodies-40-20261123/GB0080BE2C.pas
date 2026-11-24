unit GB0080BE2C;
interface
type
TW0080BE2C_0 = class;
TV0080BE2C = class;
TW0080BE2C_0 = class(TObject)

end;
TP0080BE2C = class(TObject) destructor Destroy; override; end;
TV0080BE2C = class(TP0080BE2C)
  Pad0: array[0..23] of Byte;
  F1C: TW0080BE2C_0;
  destructor Destroy; override;
end;
implementation
destructor TP0080BE2C.Destroy;
begin end;
destructor TV0080BE2C.Destroy;
begin
  F1C.Destroy;
  inherited Destroy;
end;
end.
