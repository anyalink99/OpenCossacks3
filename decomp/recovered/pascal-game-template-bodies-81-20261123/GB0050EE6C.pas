unit GB0050EE6C;
interface
type
TVec3 = record X, Y, Z: Single; end;
procedure dep_0050EC38(const A, B, C, D: TVec3);
function dep_004A6D20(const A, B, C: TVec3): Single;
function sub_0050EE6C(A, B, C, D: TVec3): Single;
implementation
procedure dep_0050EC38(const A, B, C, D: TVec3); begin end;
function dep_004A6D20(const A, B, C: TVec3): Single; begin Result := 0; end;
function sub_0050EE6C(A, B, C, D: TVec3): Single;
begin
  dep_0050EC38(A, B, C, D);
  Result := dep_004A6D20(A, B, C) + dep_004A6D20(A, C, D);
end;
end.
