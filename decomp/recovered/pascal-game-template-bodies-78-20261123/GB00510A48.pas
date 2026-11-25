unit GB00510A48;
interface
type
TVec3 = array[0..2] of Single;
{$A1}
TX = class(TObject)
  F4: Integer;
  F8: Integer;
  function dep_004A9D98(I: Integer): TVec3;
  function sub_00510A48(P: TVec3): Boolean;
end;
{$A8}
implementation
function TX.dep_004A9D98(I: Integer): TVec3; begin end;
function TX.sub_00510A48(P: TVec3): Boolean;
var
  X, Z: Single;
  I, J: Integer;
begin
  Result := False;
  X := P[0];
  Z := P[2];
  for I := F8 - 1 downto 0 do
  begin
    J := (I + 1) mod F8;
    if (((dep_004A9D98(I)[2] <= Z) and (dep_004A9D98(J)[2] > Z)) or
       ((dep_004A9D98(J)[2] <= Z) and (dep_004A9D98(I)[2] > Z))) and
      ((dep_004A9D98(J)[0] - dep_004A9D98(I)[0]) * (Z - dep_004A9D98(I)[2]) /
         (dep_004A9D98(J)[2] - dep_004A9D98(I)[2]) + dep_004A9D98(I)[0] > X) then
        Result := not Result;
  end;
end;
end.
