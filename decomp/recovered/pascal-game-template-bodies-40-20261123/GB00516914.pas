unit GB00516914;
interface
type
TV00516914 = class;
TW00516914_1 = class;
TW00516914_2 = class;
TP00516914 = class(TObject) destructor Destroy; override; end;
TV00516914 = class(TP00516914)
  Pad0: array[0..11] of Byte;
  F10: TW00516914_1;
  Pad1: array[0..3] of Byte;
  F18: TW00516914_2;
  destructor Destroy; override;
end;
TW00516914_1 = class(TObject)
  procedure dep_00515C48(P0: TObject);
end;
TW00516914_2 = class(TObject)

end;
implementation
procedure TW00516914_1.dep_00515C48(P0: TObject);
begin end;
destructor TP00516914.Destroy;
begin end;
destructor TV00516914.Destroy;
begin
  if F10 <> nil then begin
F10.dep_00515C48(Self);
end;
  F18.Free;
  inherited Destroy;
end;
end.
