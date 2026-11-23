unit GB005D2EF4;
interface
type
TW005D2EF4_0 = class;
TV005D2EF4 = class;
TW005D2EF4_2 = class;
TW005D2EF4_3 = class;
TW005D2EF4_4 = class;
TW005D2EF4_5 = class;
TW005D2EF4_6 = class;
TW005D2EF4_0 = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: Integer;
  procedure dep_004C0710;
end;
TV005D2EF4 = class(TObject)
  Pad0: array[0..19] of Byte;
  F18: TW005D2EF4_0;
  F1C: TW005D2EF4_3;
  F20: TW005D2EF4_5;
  Pad1: array[0..15] of Byte;
  F34: TW005D2EF4_2;
  F38: TW005D2EF4_4;
  F3C: TW005D2EF4_6;
  procedure sub_005D2EF4;
end;
TW005D2EF4_2 = class(TObject)
  function dep_004C0710: Integer;
end;
TW005D2EF4_3 = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: Integer;
  procedure dep_004C0710;
end;
TW005D2EF4_4 = class(TObject)
  function dep_004C0710: Integer;
end;
TW005D2EF4_5 = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: Integer;
  procedure dep_004C0710;
end;
TW005D2EF4_6 = class(TObject)
  function dep_004C0710: Integer;
end;
procedure dep_004B03B8(P0: Integer);
implementation
procedure TW005D2EF4_0.dep_004C0710;
begin end;
function TW005D2EF4_2.dep_004C0710: Integer;
begin Result := 0; end;
procedure TW005D2EF4_3.dep_004C0710;
begin end;
function TW005D2EF4_4.dep_004C0710: Integer;
begin Result := 0; end;
procedure TW005D2EF4_5.dep_004C0710;
begin end;
function TW005D2EF4_6.dep_004C0710: Integer;
begin Result := 0; end;
procedure dep_004B03B8(P0: Integer);
begin end;
procedure TV005D2EF4.sub_005D2EF4;
begin
  if F18.F8 > 0 then begin
F18.dep_004C0710;
dep_004B03B8(F34.dep_004C0710);
end;
  if F1C.F8 > 0 then begin
F1C.dep_004C0710;
dep_004B03B8(F38.dep_004C0710);
end;
  if F20.F8 <= 0 then Exit;
  F20.dep_004C0710;
  dep_004B03B8(F3C.dep_004C0710);
end;
end.
