unit GB005B3994;
interface
type
TW005B3994_0 = class;
TV005B3994 = class;
TW005B3994_2 = class;
TW005B3994_3 = class;
TW005B3994_0 = class(TObject)
  F4: TW005B3994_2;
end;
TV005B3994 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: TW005B3994_3;
  procedure sub_005B3994(A: TW005B3994_0);
end;
TW005B3994_2 = class(TObject)
  procedure dep_005B3964(P0: TObject);
end;
TW005B3994_3 = class(TObject)
  procedure dep_0089DD90(P0: TObject);
end;
implementation
procedure TW005B3994_2.dep_005B3964(P0: TObject);
begin end;
procedure TW005B3994_3.dep_0089DD90(P0: TObject);
begin end;
procedure TV005B3994.sub_005B3994(A: TW005B3994_0);
begin
  if A = nil then Exit;
  if Pointer(Self) = Pointer(A.F4) then Exit;
  if A.F4 <> nil then begin
A.F4.dep_005B3964(A);
end;
  FC.dep_0089DD90(A);
  A.F4 := TW005B3994_2(Self);
end;
end.
