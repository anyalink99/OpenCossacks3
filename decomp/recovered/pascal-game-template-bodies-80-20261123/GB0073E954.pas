unit GB0073E954;
interface
type
TVec3 = record X, Y, Z: Single; end;
T4 = class(TObject)
  function dep_00716420(A, B: Integer): TVec3;
end;
TA = class(TObject)
  procedure dep_00511560(A, B, C, D: Single);
end;
TB = class(TObject)
  Pad0: array[0..$AC-4-1] of Byte;
  FAC: TVec3;
  FB8: TVec3;
end;
TX = class(TObject)
  F4: T4;
  Pad0: array[0..$10-8-1] of Byte;
  F10: Integer;
  F14: Integer;
  F18: Integer;
  F1C: Integer;
  function dep_0073EA34: TA;
  function dep_0073EA20: TB;
  procedure sub_0073E954;
end;
implementation
function T4.dep_00716420(A, B: Integer): TVec3; begin end;
procedure TA.dep_00511560(A, B, C, D: Single); begin end;
function TX.dep_0073EA34: TA; begin end;
function TX.dep_0073EA20: TB; begin end;
procedure TX.sub_0073E954;
var A, B: TVec3;
begin
  if dep_0073EA34 <> nil then
  begin
    A := F4.dep_00716420(F10, F14);
    B := F4.dep_00716420(F18, F1C);
    dep_0073EA34.dep_00511560(A.X, A.Z, B.X, B.Z);
    if dep_0073EA20 <> nil then
    begin
      dep_0073EA20.FAC := A;
      dep_0073EA20.FB8 := B;
    end;
  end;
end;
end.
