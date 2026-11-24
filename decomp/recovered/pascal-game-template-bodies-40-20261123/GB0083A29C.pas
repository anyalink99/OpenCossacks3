unit GB0083A29C;
interface
type
TW0083A29C_0 = class;
TV0083A29C = class;
TW0083A29C_0 = class(TObject)

end;
TP0083A29C = class(TObject) destructor Destroy; override; end;
TV0083A29C = class(TP0083A29C)
  Pad0: array[0..15] of Byte;
  F14: TW0083A29C_0;
  destructor Destroy; override;
end;
implementation
destructor TP0083A29C.Destroy;
begin end;
destructor TV0083A29C.Destroy;
begin
  F14.Destroy;
  inherited Destroy;
end;
end.
