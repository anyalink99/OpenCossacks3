unit GB0081C3AC;
interface
type
TV0081C3AC = class;
TW0081C3AC_1 = class;
TW0081C3AC_2 = class;
TW0081C3AC_3 = class;
TV0081C3AC = class(TObject)
  Pad0: array[0..159] of Byte;
  FA4: TW0081C3AC_1;
  FA8: TW0081C3AC_2;
  Pad1: array[0..3] of Byte;
  FB0: TW0081C3AC_3;
  Pad2: array[0..215] of Byte;
  F18C: Byte;
  procedure sub_0081C3AC;
end;
TW0081C3AC_1 = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: Integer;
  procedure dep_004C0710;
end;
TW0081C3AC_2 = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: Integer;
  procedure dep_004C0710;
end;
TW0081C3AC_3 = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: Integer;
  procedure dep_004C0710;
end;
implementation
procedure TW0081C3AC_1.dep_004C0710;
begin end;
procedure TW0081C3AC_2.dep_004C0710;
begin end;
procedure TW0081C3AC_3.dep_004C0710;
begin end;
procedure TV0081C3AC.sub_0081C3AC;
begin
  if FA4 <> nil then begin
if FA4.F8 <> 0 then begin
FA4.dep_004C0710;
end;
FA4.Destroy;
FA4 := nil;
end;
  if FA8 <> nil then begin
if FA8.F8 <> 0 then begin
FA8.dep_004C0710;
end;
FA8.Destroy;
FA8 := nil;
end;
  if FB0 <> nil then begin
if FB0.F8 <> 0 then begin
FB0.dep_004C0710;
end;
FB0.Destroy;
FB0 := nil;
end;
  F18C := 1;
end;
end.
