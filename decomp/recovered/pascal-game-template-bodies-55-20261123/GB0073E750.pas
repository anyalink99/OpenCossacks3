unit GB0073E750;
interface
type
TV0073E750 = class;
TW0073E750_1 = class;
TW0073E750_2 = class;
TW0073E750_3 = class;
TV0073E750 = class(TObject)
  Pad0: array[0..351] of Byte;
  F164: TW0073E750_1;
  function dep_0073E6C4: Integer;
  procedure sub_0073E750;
end;
TW0073E750_1 = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: TW0073E750_3;
  function dep_0075E0F4: Integer;
end;
TW0073E750_2 = class(TObject)

end;
TW0073E750_3 = class(TObject)
  function dep_0089DF30(P0: Integer): TW0073E750_2;
end;
TC004C6550 = class(TW0073E750_2) end;
procedure dep_00743D9C(P0: Integer);
procedure dep_00743DA8(P0: Integer; P1: TObject);
implementation
function TV0073E750.dep_0073E6C4: Integer;
begin Result := 0; end;
function TW0073E750_1.dep_0075E0F4: Integer;
begin Result := 0; end;
function TW0073E750_3.dep_0089DF30(P0: Integer): TW0073E750_2;
begin Result := nil; end;
procedure dep_00743D9C(P0: Integer);
begin end;
procedure dep_00743DA8(P0: Integer; P1: TObject);
begin end;
procedure TV0073E750.sub_0073E750;
var L0: Integer; I1: Integer;
begin
  dep_00743D9C(dep_0073E6C4);
  L0 := F164.dep_0075E0F4;
  for I1 := (L0 - 1) downto 0 do begin
if (F164.F8.dep_0089DF30(I1) is TC004C6550) then begin
dep_00743DA8(dep_0073E6C4, F164.F8.dep_0089DF30(I1));
end;
end;
end;
end.
