unit GB005B3964;
interface
type
TV005B3964 = class;
TW005B3964_1 = class;
TW005B3964_2 = class;
TV005B3964 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: TW005B3964_2;
  procedure sub_005B3964(A: TW005B3964_1);
end;
TW005B3964_1 = class(TObject)
  F4: Integer;
end;
TW005B3964_2 = class(TObject)
  procedure dep_0089E038(P0: TObject);
end;
implementation
procedure TW005B3964_2.dep_0089E038(P0: TObject);
begin end;
procedure TV005B3964.sub_005B3964(A: TW005B3964_1);
begin
  if Pointer(Self) <> Pointer(A.F4) then Exit;
  FC.dep_0089E038(A);
  A.F4 := 0;
end;
end.
