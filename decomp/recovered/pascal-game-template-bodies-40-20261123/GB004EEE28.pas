unit GB004EEE28;
interface
type
TV004EEE28 = class;
TW004EEE28_1 = class;
TW004EEE28_2 = class;
TW004EEE28_3 = class;
TP004EEE28 = class(TObject) destructor Destroy; override; end;
TV004EEE28 = class(TP004EEE28)
  Pad0: array[0..19] of Byte;
  F18: TW004EEE28_3;
  F1C: TW004EEE28_2;
  Pad1: array[0..15] of Byte;
  F30: Integer;
  F34: Integer;
  Pad2: array[0..11] of Byte;
  F44: TW004EEE28_1;
  F48: Boolean;
  procedure dep_004EF24C(P0: Integer);
  destructor Destroy; override;
end;
TW004EEE28_1 = class(TObject)
  procedure dep_004F0528(P0: TObject);
end;
TW004EEE28_2 = class(TObject)

end;
TW004EEE28_3 = class(TObject)

end;
procedure dep_0089151C(var P0);
implementation
procedure TV004EEE28.dep_004EF24C(P0: Integer);
begin end;
procedure TW004EEE28_1.dep_004F0528(P0: TObject);
begin end;
procedure dep_0089151C(var P0);
begin end;
destructor TP004EEE28.Destroy;
begin end;
destructor TV004EEE28.Destroy;
begin
  if (F44 <> nil) and (F48) then begin
F44.dep_004F0528(Self);
end;
  F1C.Free;
  F18.Free;
  dep_0089151C(F30);
  dep_0089151C(F34);
  dep_004EF24C(0);
  inherited Destroy;
end;
end.
