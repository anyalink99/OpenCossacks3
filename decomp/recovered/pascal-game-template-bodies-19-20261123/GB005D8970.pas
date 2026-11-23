unit GB005D8970;
interface
type
TV005D8970 = class;
TW005D8970_1 = class;
TW005D8970_2 = class;
TV005D8970 = class(TObject)
  F4: TW005D8970_2;
  function dep_005D89AC(P0: TObject): Integer;
  procedure sub_005D8970(A: TW005D8970_1);
end;
TW005D8970_1 = class(TObject)
  function dep_007B1F4C: Integer;
end;
TW005D8970_2 = class(TObject)
  procedure dep_0089DD90(P0: TObject);
end;
implementation
function TV005D8970.dep_005D89AC(P0: TObject): Integer;
begin Result := 0; end;
function TW005D8970_1.dep_007B1F4C: Integer;
begin Result := 0; end;
procedure TW005D8970_2.dep_0089DD90(P0: TObject);
begin end;
procedure TV005D8970.sub_005D8970(A: TW005D8970_1);
begin
  if Pointer(A) = nil then Exit;
  if dep_005D89AC(A) >= 0 then Exit;
  if A.dep_007B1F4C <= 0 then Exit;
  F4.dep_0089DD90(A);
end;
end.
