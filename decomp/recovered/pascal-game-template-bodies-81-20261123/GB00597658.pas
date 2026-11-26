unit GB00597658;
//sym sub_00597658
interface
type
TVec3 = record X, Y, Z: Single; end;
PVArr = ^TVArr;
TVArr = array[0..10000] of TVec3;
TX = class(TObject)
  F4: Integer;
  F8: Integer;
  Pad0: array[0..$24-$C-1] of Byte;
  F24: PVArr;
end;
procedure sub_00597658(A, B: TX; S: Single);
procedure dep_004A95B4(B: TX; N: Integer);
function dep_004A3C30(const V: TVec3; S: Single): TVec3;
implementation
procedure dep_004A95B4(B: TX; N: Integer); begin end;
function dep_004A3C30(const V: TVec3; S: Single): TVec3; begin end;
procedure sub_00597658(A, B: TX; S: Single);
var PA, PB: PVArr; I: Integer;
begin
  if (A <> nil) and (B <> nil) then begin
    dep_004A95B4(B, A.F8);
    PA := A.F24;
    PB := B.F24;
    for I := 0 to A.F8 - 1 do
      PB^[I] := dep_004A3C30(PA^[I], S);
  end;
end;
end.
