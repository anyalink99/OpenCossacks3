unit GB008610A4;
interface
type
TV008610A4 = class;
TW008610A4_1 = class;
TV008610A4 = class(TObject)
  F4: TW008610A4_1;
  Pad0: array[0..51] of Byte;
  F3C: Boolean;
  function dep_0086122C: Integer;
  function dep_00860FB4(P0: Integer): Integer;
  procedure sub_008610A4;
end;
TW008610A4_1 = class(TObject)
  Pad0: array[0..111] of Byte;
  F74: Byte;
end;
procedure dep_0085FF3C(P0: Integer);
implementation
function TV008610A4.dep_0086122C: Integer;
begin Result := 0; end;
function TV008610A4.dep_00860FB4(P0: Integer): Integer;
begin Result := 0; end;
procedure dep_0085FF3C(P0: Integer);
begin end;
procedure TV008610A4.sub_008610A4;
var L0: Integer; I1: Integer;
begin
  if not F3C then Exit;
  if F4.F74 <> 2 then Exit;
  L0 := dep_0086122C;
  for I1 := (L0 - 1) downto 0 do begin
dep_0085FF3C(dep_00860FB4(I1));
end;
end;
end.
