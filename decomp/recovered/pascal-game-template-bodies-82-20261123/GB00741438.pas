unit GB00741438;
interface
type
TVec3 = record X, Y, Z: Single; end;
TO4 = class(TObject)
  Pad0: array[0..$94-5] of Byte;
  F94: Integer;
  F98: Integer;
  function dep_00716420(A, B: Integer): TVec3;
end;
TX = class(TObject)
  F4: TO4;
  Pad0: array[0..$14-9] of Byte;
  F14: Integer;
  F18: Integer;
  Pad1: array[0..$28-$1C-1] of Byte;
  F28: TVec3;
  Pad2: array[0..$11B-$34-1] of Byte;
  F11B: Boolean;
  procedure sub_00741438;
end;
implementation
function TO4.dep_00716420(A, B: Integer): TVec3; begin end;
procedure TX.sub_00741438;
begin
  with F4 do begin
    Self.F14 := F94;
    Self.F18 := F98;
    if not Self.F11B then Self.F28 := dep_00716420(F94, F98);
  end;
end;
end.
