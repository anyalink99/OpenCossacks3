unit GB005E366C;
interface
type
TW005E366C_0 = class;
TV005E366C = class;
TW005E366C_2 = class;
TW005E366C_0 = class(TObject)
  F4: TW005E366C_2;
  function dep_005E26E8: Integer;
  procedure dep_005E26DC(P0: Integer);
end;
TV005E366C = class(TObject)
  Pad0: array[0..79] of Byte;
  F54: TW005E366C_0;
  procedure sub_005E366C;
end;
TW005E366C_2 = class(TObject)
  function dep_0089DFCC: Integer;
end;
implementation
function TW005E366C_0.dep_005E26E8: Integer;
begin Result := 0; end;
procedure TW005E366C_0.dep_005E26DC(P0: Integer);
begin end;
function TW005E366C_2.dep_0089DFCC: Integer;
begin Result := 0; end;
procedure TV005E366C.sub_005E366C;
begin
  if F54.dep_005E26E8 <= 0 then Exit;
  F54.dep_005E26DC(F54.F4.dep_0089DFCC);
end;
end.
