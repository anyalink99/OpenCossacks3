unit GB0089C3B4;
interface
type
TV0089C3B4 = class;
TW0089C3B4_1 = class;
TW0089C3B4_2 = class;
TV0089C3B4 = class(TObject)
  F4: TW0089C3B4_1;
  Pad0: array[0..43] of Byte;
  F34: TW0089C3B4_2;
  procedure dep_0089C664;
  destructor Destroy; override;
end;
TW0089C3B4_1 = class(TObject)
  procedure dep_0089CE34(P0: TObject);
end;
TW0089C3B4_2 = class(TObject)

end;
implementation
procedure TV0089C3B4.dep_0089C664;
begin end;
procedure TW0089C3B4_1.dep_0089CE34(P0: TObject);
begin end;
destructor TV0089C3B4.Destroy;
begin
  dep_0089C664;
  if F4 <> nil then begin
F4.dep_0089CE34(Self);
end;
  F34.Free;
  inherited Destroy;
end;
end.
