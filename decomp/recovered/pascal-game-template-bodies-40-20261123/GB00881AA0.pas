unit GB00881AA0;
interface
type
TV00881AA0 = class;
TW00881AA0_1 = class;
TW00881AA0_2 = class;
TW00881AA0_3 = class;
TV00881AA0 = class(TObject)
  F4: TW00881AA0_1;
  Pad0: array[0..11] of Byte;
  F14: TW00881AA0_2;
  Pad1: array[0..43] of Byte;
  F44: TW00881AA0_3;
  destructor Destroy; override;
end;
TW00881AA0_1 = class(TObject)
  procedure dep_0088325C(P0: TObject);
end;
TW00881AA0_2 = class(TObject)
  procedure dep_0089E1B4;
end;
TW00881AA0_3 = class(TObject)

end;
implementation
procedure TW00881AA0_1.dep_0088325C(P0: TObject);
begin end;
procedure TW00881AA0_2.dep_0089E1B4;
begin end;
destructor TV00881AA0.Destroy;
begin
  if F4 <> nil then begin
F4.dep_0088325C(Self);
end;
  F14.dep_0089E1B4;
  F44.Free;
  inherited Destroy;
end;
end.
