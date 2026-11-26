unit GB007413E8;
interface
type
TVec3 = record X, Y, Z: Single; end;
TM = class(TObject)
  Pad0: array[0..$94-5] of Byte;
  F94: Integer;
  F98: Integer;
  function dep_00716420(A, B: Integer): TVec3;
end;
TX = class(TObject)
  F4: TM;
  F8: Integer;
  FC: Integer;
  F10: Integer;
  Pad0: array[0..$1C-$14-1] of Byte;
  F1C: TVec3;
  Pad1: array[0..$11B-$28-1] of Byte;
  F11B: Boolean;
  procedure sub_007413E8;
end;
implementation
function TM.dep_00716420(A, B: Integer): TVec3; begin end;
procedure TX.sub_007413E8;
begin
  with F4 do begin
    Self.FC := F94;
    Self.F10 := F98;
  end;
  if not F11B then
    F1C := F4.dep_00716420(FC, F10);
end;
end.
