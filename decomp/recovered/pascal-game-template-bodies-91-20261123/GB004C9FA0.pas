unit GB004C9FA0;
//SYM TX.sub_004C9FA0
interface
type
TVec4 = record X, Y, Z, W: Single; end;
PVec4 = ^TVec4;
TM = array[0..3] of TVec4;
TF = class(TObject) Pad: array[4..$1B] of Byte; F1C: TVec4; end;
TX = class(TObject)
  Pad: array[4..$43] of Byte; F44, F48, F4C, F50: TF;
  function sub_004C9FA0(A, B, C: Boolean): TM;
end;
var dep_008FC880, dep_008FC98C, dep_008FBD74, dep_008FC030: PVec4;
procedure dep_004A2A94(const A, B: TVec4; var C: TVec4);
procedure dep_004A36F8(const V: TVec4; var O: TVec4; S: Single);
procedure dep_004A229C(var D: TVec4; const S: TVec4);
implementation
procedure dep_004A2A94(const A, B: TVec4; var C: TVec4); begin end;
procedure dep_004A36F8(const V: TVec4; var O: TVec4; S: Single); begin end;
procedure dep_004A229C(var D: TVec4; const S: TVec4); begin end;
function TX.sub_004C9FA0(A, B, C: Boolean): TM;
var S, U, F, R, X: TVec4;
begin
  if A then S := dep_008FC880^ else S := F50.F1C;
  if C then U := dep_008FC98C^ else U := F44.F1C;
  if B then
  begin
    F := dep_008FBD74^;
    R := dep_008FC030^;
  end
  else
  begin
    F := F48.F1C;
    R := F4C.F1C;
  end;
  dep_004A2A94(R, F, X);
  dep_004A36F8(X, Result[0], S.X);
  dep_004A36F8(R, Result[1], S.Y);
  dep_004A36F8(F, Result[2], S.Z);
  dep_004A229C(Result[3], U);
end;
end.
