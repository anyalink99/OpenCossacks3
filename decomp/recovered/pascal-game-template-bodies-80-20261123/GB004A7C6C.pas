unit GB004A7C6C;
interface
type
TVec3 = record X, Y, Z: Single; end;
PVec3 = ^TVec3;
function dep_004A2A08(const A, B: TVec3): Extended;
function dep_004A57F4(const A, B: TVec3): Extended;
procedure dep_004A2694(var R: TVec3; const B: TVec3; var S: Single);
function sub_004A7C6C(const A, B, C: TVec3; D: PVec3): Integer;
implementation
function dep_004A2A08(const A, B: TVec3): Extended; begin end;
function dep_004A57F4(const A, B: TVec3): Extended; begin end;
procedure dep_004A2694(var R: TVec3; const B: TVec3; var S: Single); begin end;
function sub_004A7C6C(const A, B, C: TVec3; D: PVec3): Integer;
var E1, E2: Extended; T: Single;
begin
  E1 := dep_004A2A08(C, B);
  E2 := dep_004A57F4(C, A);
  if E1 = 0 then
  begin
    if E2 = 0 then Result := -1 else Result := 0;
  end
  else
  begin
    if D <> nil then
    begin
      T := -E2 / E1;
      D^ := A;
      dep_004A2694(D^, B, T);
    end;
    Result := 1;
  end;
end;
end.
