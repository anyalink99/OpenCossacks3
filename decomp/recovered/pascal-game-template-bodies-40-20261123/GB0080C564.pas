unit GB0080C564;
interface
type
TV0080C564 = class;
TW0080C564_1 = class;
TW0080C564_2 = class;
TW0080C564_3 = class;
TW0080C564_4 = class;
TV0080C564 = class(TObject)
  F4: TW0080C564_2;
  F8: TW0080C564_1;
  Pad0: array[0..7] of Byte;
  F14: TW0080C564_3;
  F18: TW0080C564_4;
  procedure dep_0080C5C4;
  procedure dep_0080C188;
  destructor Destroy; override;
end;
TW0080C564_1 = class(TObject)
  Pad0: array[0..31] of Byte;
  F24: Integer;
  procedure dep_00425D38;
end;
TW0080C564_2 = class(TObject)

end;
TW0080C564_3 = class(TObject)

end;
TW0080C564_4 = class(TObject)

end;
implementation
procedure TV0080C564.dep_0080C5C4;
begin end;
procedure TV0080C564.dep_0080C188;
begin end;
procedure TW0080C564_1.dep_00425D38;
begin end;
destructor TV0080C564.Destroy;
begin
  if F8 <> nil then begin
F8.dep_00425D38;
F8.F24 := 0;
end;
  dep_0080C5C4;
  F4.Free;
  F14.Free;
  F18.Free;
  dep_0080C188;
  inherited Destroy;
end;
end.
