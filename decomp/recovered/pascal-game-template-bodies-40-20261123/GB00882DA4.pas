unit GB00882DA4;
interface
type
TV00882DA4 = class;
TW00882DA4_1 = class;
TW00882DA4_2 = class;
TW00882DA4_3 = class;
TW00882DA4_4 = class;
TW00882DA4_5 = class;
TW00882DA4_6 = class;
TP00882DA4 = class(TObject) destructor Destroy; override; end;
TV00882DA4 = class(TP00882DA4)
  Pad0: array[0..63] of Byte;
  F44: TW00882DA4_1;
  F48: TW00882DA4_2;
  F4C: TW00882DA4_4;
  F50: TW00882DA4_6;
  Pad1: array[0..19] of Byte;
  F68: TW00882DA4_3;
  Pad2: array[0..119] of Byte;
  FE4: TW00882DA4_5;
  procedure dep_00883128(P0: Integer);
  procedure dep_00883154(P0: Integer);
  procedure dep_00883EA0;
  procedure dep_00883EBC;
  destructor Destroy; override;
end;
TW00882DA4_1 = class(TObject)
  procedure dep_0089E1B4;
end;
TW00882DA4_2 = class(TObject)

end;
TW00882DA4_3 = class(TObject)

end;
TW00882DA4_4 = class(TObject)
  procedure dep_0089E1B4;
end;
TW00882DA4_5 = class(TObject)

end;
TW00882DA4_6 = class(TObject)

end;
implementation
procedure TV00882DA4.dep_00883128(P0: Integer);
begin end;
procedure TV00882DA4.dep_00883154(P0: Integer);
begin end;
procedure TV00882DA4.dep_00883EA0;
begin end;
procedure TV00882DA4.dep_00883EBC;
begin end;
procedure TW00882DA4_1.dep_0089E1B4;
begin end;
procedure TW00882DA4_4.dep_0089E1B4;
begin end;
destructor TP00882DA4.Destroy;
begin end;
destructor TV00882DA4.Destroy;
begin
  dep_00883128(0);
  dep_00883154(0);
  dep_00883EA0;
  dep_00883EBC;
  F44.dep_0089E1B4;
  F48.Free;
  F68.Free;
  F4C.dep_0089E1B4;
  FE4.Free;
  F50.Free;
  inherited Destroy;
end;
end.
