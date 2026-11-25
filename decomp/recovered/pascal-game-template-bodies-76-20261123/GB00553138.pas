unit GB00553138;
{$G+}
interface
uses GC00553138;
type
TVec3 = record X, Y, Z: Single; end;
TVec4 = record X, Y, Z, W: Single; end;
T14 = class(TObject)
  function dep_004A9D98(I: Integer): TVec3;
end;
T18 = class(TObject)
  function dep_004AA9D0(I: Integer): TVec4;
end;
T144 = class(TObject)
  Pad0: array[0..$14-$4-1] of Byte;
  F14: T14;
  F18: T18;
  Pad1: array[0..$20-$1C-1] of Byte;
  F20: Byte;
end;
TX = class(TObject)
  Pad0: array[0..$144-$4-1] of Byte;
  F144: T144;
  function sub_00553138(I: Integer): TMatrix;
end;
procedure dep_004A6634(var S, C: Single; X: Single);
function dep_004A3E68(A, B: Single): TMatrix;
function dep_004A3EAC(A, B: Single): TMatrix;
function dep_004A3EF0(A, B: Single): TMatrix;
function dep_004A405C(const A, B: TMatrix): TMatrix;
function dep_004A5F08(const Q: TVec4): TMatrix;
implementation
function T14.dep_004A9D98(I: Integer): TVec3; begin end;
function T18.dep_004AA9D0(I: Integer): TVec4; begin end;
procedure dep_004A6634(var S, C: Single; X: Single); begin end;
function dep_004A3E68(A, B: Single): TMatrix; begin end;
function dep_004A3EAC(A, B: Single): TMatrix; begin end;
function dep_004A3EF0(A, B: Single): TMatrix; begin end;
function dep_004A405C(const A, B: TMatrix): TMatrix; begin end;
function dep_004A5F08(const Q: TVec4): TMatrix; begin end;
function TX.sub_00553138(I: Integer): TMatrix;
var A, B: Single; V: TVec3; Q: TVec4; M, T: TMatrix;
begin
  case F144.F20 of
    0:
      begin
        V := F144.F14.dep_004A9D98(I);
        if V.X <> 0 then
        begin
          dep_004A6634(A, B, V.X);
          M := dep_004A3E68(A, B);
        end
        else M := dep_008F4B44;
        if V.Y <> 0 then
        begin
          dep_004A6634(A, B, V.Y);
          T := dep_004A3EAC(A, B);
          M := dep_004A405C(M, T);
        end;
        if V.Z <> 0 then
        begin
          dep_004A6634(A, B, V.Z);
          T := dep_004A3EF0(A, B);
          M := dep_004A405C(M, T);
        end;
        Result := M;
      end;
    1:
      begin
        Q := F144.F18.dep_004AA9D0(I);
        M := dep_004A5F08(Q);
        M[3, 3] := 1;
        Result := M;
      end;
  end;
end;
end.
