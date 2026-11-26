unit GB00858ECC;
interface
type
TM = record F: array[0..15] of Integer; end;
TItem = record F0, F4: Integer; F8: TM; end;
PItem = ^TItem;
TX = class(TObject)
  function dep_00859110: Integer;
  function dep_008590E0(I: Integer): PItem;
  procedure sub_00858ECC(P: TX);
end;
implementation
function TX.dep_00859110: Integer; begin Result := 0; end;
function TX.dep_008590E0(I: Integer): PItem; begin Result := nil; end;
procedure TX.sub_00858ECC(P: TX);
var I: Integer;
begin
  if P <> nil then
    for I := 0 to P.dep_00859110 - 1 do
      if (I < dep_00859110) and (dep_008590E0(I).F4 = P.dep_008590E0(I).F4) then
        dep_008590E0(I).F8 := P.dep_008590E0(I).F8;
end;
end.
