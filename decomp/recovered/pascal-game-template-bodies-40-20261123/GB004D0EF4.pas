unit GB004D0EF4;
interface
type
TW004D0EF4_0 = class;
TV004D0EF4 = class;
TW004D0EF4_2 = class;
TW004D0EF4_3 = class;
TW004D0EF4_4 = class;
TW004D0EF4_5 = class;
TW004D0EF4_6 = class;
TW004D0EF4_0 = class(TObject)

end;
TP004D0EF4 = class(TObject) destructor Destroy; override; end;
TV004D0EF4 = class(TP004D0EF4)
  Pad0: array[0..19] of Byte;
  F18: TW004D0EF4_0;
  Pad1: array[0..7] of Byte;
  F24: TW004D0EF4_5;
  Pad2: array[0..243] of Byte;
  F11C: TW004D0EF4_4;
  Pad3: array[0..11] of Byte;
  F12C: TW004D0EF4_6;
  Pad4: array[0..11] of Byte;
  F13C: TW004D0EF4_2;
  procedure dep_004D12D8;
  destructor Destroy; override;
end;
TW004D0EF4_2 = class(TObject)
  Pad0: array[0..87] of Byte;
  F5C: TW004D0EF4_3;
end;
TW004D0EF4_3 = class(TObject)
  procedure dep_004CFE34(P0: TObject);
end;
TW004D0EF4_4 = class(TObject)

end;
TW004D0EF4_5 = class(TObject)

end;
TW004D0EF4_6 = class(TObject)

end;
implementation
procedure TV004D0EF4.dep_004D12D8;
begin end;
procedure TW004D0EF4_3.dep_004CFE34(P0: TObject);
begin end;
destructor TP004D0EF4.Destroy;
begin end;
destructor TV004D0EF4.Destroy;
begin
  F18.Free;
  if (F13C <> nil) and (F13C.F5C <> nil) then begin
F13C.F5C.dep_004CFE34(Self);
F13C := nil;
end;
  dep_004D12D8;
  F11C.Free;
  F24.Free;
  F12C.Free;
  inherited Destroy;
end;
end.
