unit GB005B3494;
interface
type
TW005B3494_0 = class;
TV005B3494 = class;
TW005B3494_2 = class;
TW005B3494_0 = class(TObject)
  F4: Integer;
end;
TV005B3494 = class(TObject)
  F4: TW005B3494_2;
  procedure dep_005B34BC(P0: TObject);
  procedure sub_005B3494(A: TW005B3494_0);
end;
TW005B3494_2 = class(TObject)
  procedure dep_0089E150(P0: TObject);
end;
implementation
procedure TV005B3494.dep_005B34BC(P0: TObject);
begin end;
procedure TW005B3494_2.dep_0089E150(P0: TObject);
begin end;
procedure TV005B3494.sub_005B3494(A: TW005B3494_0);
begin
  if Pointer(A) = nil then Exit;
  if A.F4 <> 0 then begin
dep_005B34BC(A);
end;
  F4.dep_0089E150(A);
end;
end.
