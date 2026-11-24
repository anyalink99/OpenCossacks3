unit GB00515590;
interface
type
TV00515590 = class;
TW00515590_1 = class;
TW00515590_2 = class;
TV00515590 = class(TObject)
  Pad0: array[0..27] of Byte;
  F20: TW00515590_1;
  F24: TW00515590_2;
  procedure dep_0051567C(P0: Integer);
  procedure dep_0051603C(P0: Integer);
  destructor Destroy; override;
end;
TW00515590_1 = class(TObject)

end;
TW00515590_2 = class(TObject)

end;
implementation
procedure TV00515590.dep_0051567C(P0: Integer);
begin end;
procedure TV00515590.dep_0051603C(P0: Integer);
begin end;
destructor TV00515590.Destroy;
begin
  dep_0051567C(0);
  dep_0051603C(0);
  F20.Free;
  F24.Free;
  inherited Destroy;
end;
end.
