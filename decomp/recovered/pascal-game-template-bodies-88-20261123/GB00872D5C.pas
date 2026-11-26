unit GB00872D5C;
interface
type
TX = class(TObject)
  F4: Integer;
  F8: Double;
  F10: Single;
  F14: Single;
  Pad0: array[0..3] of Byte;
  F1C: Boolean;
  procedure sub_00872D5C(var DT: Double);
end;
function dep_0050D790(A: Double; N: Int64): Double;
implementation
function dep_0050D790(A: Double; N: Int64): Double; begin Result := 0; end;
procedure TX.sub_00872D5C(var DT: Double);
var S: Single;
begin
  if F1C and (F14 > 0) then begin
    S := F14;
    F10 := F10 + DT;
    F8 := dep_0050D790(F8, Trunc(F10 * S));
    F10 := Frac(F10 * S) / S;
  end;
end;
end.
