unit GB005E39C4;
interface
type
TW005E39C4_0 = class;
TV005E39C4 = class;
TW005E39C4_2 = class;
TW005E39C4_0 = class(TObject)
  F4: TW005E39C4_2;
  function dep_005E26E8: Integer;
  procedure dep_005E26DC(P0: Integer);
end;
TV005E39C4 = class(TObject)
  Pad0: array[0..95] of Byte;
  F64: TW005E39C4_0;
  procedure sub_005E39C4;
end;
TW005E39C4_2 = class(TObject)
  function dep_0089DFCC: Integer;
end;
implementation
function TW005E39C4_0.dep_005E26E8: Integer;
begin Result := 0; end;
procedure TW005E39C4_0.dep_005E26DC(P0: Integer);
begin end;
function TW005E39C4_2.dep_0089DFCC: Integer;
begin Result := 0; end;
procedure TV005E39C4.sub_005E39C4;
begin
  if F64.dep_005E26E8 <= 0 then Exit;
  F64.dep_005E26DC(F64.F4.dep_0089DFCC);
end;
end.
