unit GB00796F18;
// sym: sub_00796F18 size:202 va:796F18
// keepsym: @TX.Outer
interface
type
TVec = record X, Y, Z: Single; end;
T20 = class(TObject)
  Pad0: array[0..$15-5] of Byte;
  F15: Boolean;
  Pad1: array[0..1] of Byte;
  F18: Single;
  F1C: Single;
  F20: Single;
  F24: Single;
  F28: Single;
  F2C: Single;
end;
TX = class(TObject)
  Pad0: array[0..$20-5] of Byte;
  F20: T20;
  procedure Outer(A, B: Integer; var V: TVec);
end;
implementation
procedure TX.Outer(A, B: Integer; var V: TVec);
  procedure sub_00796F18;
  begin
    if F20.F15 then
    begin
      if V.X < F20.F18 then V.X := F20.F18;
      if V.Z < F20.F20 then V.Z := F20.F20;
      if V.X > F20.F24 then V.X := F20.F24;
      if V.Z > F20.F2C then V.Z := F20.F2C;
    end;
  end;
begin
  sub_00796F18;
end;
end.
