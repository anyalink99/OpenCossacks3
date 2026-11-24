unit GB00544364;
interface
type
TV00544364 = class;
TW00544364_1 = class;
TW00544364_2 = class;
TP00544364 = class(TObject) destructor Destroy; override; end;
TV00544364 = class(TP00544364)
  Pad0: array[0..23] of Byte;
  F1C: TW00544364_2;
  F20: TW00544364_1;
  procedure dep_005443FC;
  destructor Destroy; override;
end;
TW00544364_1 = class(TObject)
  procedure dep_00543394(P0: Byte);
end;
TW00544364_2 = class(TObject)

end;
implementation
procedure TV00544364.dep_005443FC;
begin end;
procedure TW00544364_1.dep_00543394(P0: Byte);
begin end;
destructor TP00544364.Destroy;
begin end;
destructor TV00544364.Destroy;
begin
  dep_005443FC;
  F20.dep_00543394(1);
  F1C.Free;
  inherited Destroy;
end;
end.
