unit GB0083FC9C;
interface
type
TW0083FC9C_0 = class;
TV0083FC9C = class;
TW0083FC9C_0 = class(TObject)

end;
TP0083FC9C = class(TObject) destructor Destroy; override; end;
TV0083FC9C = class(TP0083FC9C)
  Pad0: array[0..11] of Byte;
  F10: TW0083FC9C_0;
  destructor Destroy; override;
end;
implementation
destructor TP0083FC9C.Destroy;
begin end;
destructor TV0083FC9C.Destroy;
begin
  F10.Destroy;
  inherited Destroy;
end;
end.
