unit GB0075E49C;
interface
type
TV0075E49C = class;
TW0075E49C_1 = class;
TV0075E49C = class(TObject)
  function dep_0075E0F4: Integer;
  function dep_0075DF14(P0: Integer): TW0075E49C_1;
  procedure sub_0075E49C;
end;
TW0075E49C_1 = class(TObject)

end;
TC007C3160 = class(TW0075E49C_1) end;
TC0080973C = class(TW0075E49C_1) end;
implementation
function TV0075E49C.dep_0075E0F4: Integer;
begin Result := 0; end;
function TV0075E49C.dep_0075DF14(P0: Integer): TW0075E49C_1;
begin Result := nil; end;
procedure TV0075E49C.sub_0075E49C;
var L0: Integer; I1: Integer;
begin
  L0 := dep_0075E0F4;
  for I1 := (L0 - 1) downto 0 do begin
if (dep_0075DF14(I1) is TC007C3160) then begin
dep_0075DF14(I1).Destroy;
end else begin
if (dep_0075DF14(I1) is TC0080973C) then begin
dep_0075DF14(I1).Destroy;
end;
end;
end;
end;
end.
