unit GB004FB938;
interface
type
TV004FB938 = class;
TW004FB938_1 = class;
TW004FB938_2 = class;
TW004FB938_3 = class;
TV004FB938 = class(TObject)
  Pad0: array[0..187] of Byte;
  FC0: TW004FB938_1;
  FC4: TW004FB938_2;
  FC8: TW004FB938_3;
  FCC: Integer;
  procedure sub_004FB938(A: Integer);
end;
TW004FB938_1 = class(TObject)
  procedure dep_004C0710;
end;
TW004FB938_2 = class(TObject)
  procedure dep_004C0710;
end;
TW004FB938_3 = class(TObject)
  procedure dep_004C0710;
end;
implementation
procedure TW004FB938_1.dep_004C0710;
begin end;
procedure TW004FB938_2.dep_004C0710;
begin end;
procedure TW004FB938_3.dep_004C0710;
begin end;
procedure TV004FB938.sub_004FB938(A: Integer);
begin
  if A = FCC then Exit;
  FCC := A;
  if FC0 <> nil then begin
FC0.dep_004C0710;
FC0.Destroy;
FC0 := nil;
end;
  if FC4 <> nil then begin
FC4.dep_004C0710;
FC4.Destroy;
FC4 := nil;
end;
  if FC8 = nil then Exit;
  FC8.dep_004C0710;
  FC8.Destroy;
  FC8 := nil;
end;
end.
