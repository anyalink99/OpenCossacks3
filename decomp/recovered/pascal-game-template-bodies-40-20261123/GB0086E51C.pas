unit GB0086E51C;
interface
type
TV0086E51C = class;
TW0086E51C_1 = class;
TP0086E51C = class(TObject) destructor Destroy; override; end;
TV0086E51C = class(TP0086E51C)
  Pad0: array[0..71] of Byte;
  F4C: TW0086E51C_1;
  procedure dep_0086E7DC;
  destructor Destroy; override;
end;
TW0086E51C_1 = class(TObject)

end;
implementation
procedure TV0086E51C.dep_0086E7DC;
begin end;
destructor TP0086E51C.Destroy;
begin end;
destructor TV0086E51C.Destroy;
begin
  dep_0086E7DC;
  F4C.Free;
  inherited Destroy;
end;
end.
