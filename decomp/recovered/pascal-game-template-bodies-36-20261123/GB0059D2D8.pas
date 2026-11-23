unit GB0059D2D8;
interface
type
TV0059D2D8 = class;
TW0059D2D8_1 = class;
TW0059D2D8_2 = class;
TW0059D2D8_3 = class;
TW0059D2D8_4 = class;
TV0059D2D8 = class(TObject)
  Pad0: array[0..87] of Byte;
  F5C: TW0059D2D8_1;
  Pad1: array[0..64] of Byte;
  FA1: Boolean;
  Pad2: array[0..1] of Byte;
  FA4: TW0059D2D8_2;
  Pad3: array[0..7] of Byte;
  FB0: TW0059D2D8_3;
  Pad4: array[0..75] of Byte;
  F100: TW0059D2D8_4;
  procedure dep_004CBB04(P0: Integer);
  procedure sub_0059D2D8(A: Integer);
end;
TW0059D2D8_1 = class(TObject)
  Pad0: array[0..75] of Byte;
  F50: Integer;
end;
TW0059D2D8_2 = class(TObject)
  procedure dep_00872D5C(P0: Integer);
end;
TW0059D2D8_3 = class(TObject)
  procedure dep_0058E7C0(P0: Integer);
end;
TW0059D2D8_4 = class(TObject)
  procedure dep_007EAB5C(P0: Integer);
end;
implementation
procedure TV0059D2D8.dep_004CBB04(P0: Integer);
begin end;
procedure TW0059D2D8_2.dep_00872D5C(P0: Integer);
begin end;
procedure TW0059D2D8_3.dep_0058E7C0(P0: Integer);
begin end;
procedure TW0059D2D8_4.dep_007EAB5C(P0: Integer);
begin end;
procedure TV0059D2D8.sub_0059D2D8(A: Integer);
begin
  if not FA1 then Exit;
  if F5C.F50 = 0 then Exit;
  if FA4 <> nil then begin
FA4.dep_00872D5C(A);
end;
  if FB0 <> nil then begin
FB0.dep_0058E7C0(A);
end;
  if F100 <> nil then begin
F100.dep_007EAB5C(A);
end;
  dep_004CBB04(A);
end;
end.
