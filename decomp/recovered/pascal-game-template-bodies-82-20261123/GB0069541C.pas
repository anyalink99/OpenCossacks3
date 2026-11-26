unit GB0069541C;
interface
type
TVec3 = record X, Y, Z: Single; end;
TT = class(TObject)
  Pad0: array[0..$E8-5] of Byte;
  FE8: TVec3;
end;
TG = class(TObject)
  function dep_007060D8(A: Integer): TT;
end;
function dep_00705944: TG;
function dep_004A2144(X, Y, Z: Single): TVec3;
procedure sub_0069541C(A: Integer; B, C: Single); stdcall;
implementation
function TG.dep_007060D8(A: Integer): TT; begin Result := nil; end;
function dep_00705944: TG; begin Result := nil; end;
function dep_004A2144(X, Y, Z: Single): TVec3; begin end;
procedure sub_0069541C(A: Integer; B, C: Single); stdcall;
var T: TT;
begin
  T := dep_00705944.dep_007060D8(A);
  if T <> nil then T.FE8 := dep_004A2144(B, 0, C);
end;
end.
