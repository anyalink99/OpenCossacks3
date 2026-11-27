unit GB0058CAC8;
interface
type
TX = class(TObject)
  F4: Single;
  F8: Single;
  Pad0: array[0..$18-$C-1] of Byte;
  F18: Integer;
  F1C: Single;
  F20: Single;
  procedure sub_0058CAC8;
end;
function dep_004A2B6C(A, B, T: Single): Single;
function dep_004A64E4(X: Single): Single;
implementation
function dep_004A2B6C(A, B, T: Single): Single; begin Result := 0; end;
function dep_004A64E4(X: Single): Single; begin Result := 0; end;
procedure TX.sub_0058CAC8;
var SA: Pointer absolute Self; A, B, T0, T1: Single;
  procedure dep_0058C964(X, Y: Single);
  begin
    F4 := A + B + X + Y;
  end;
var I: Integer;
begin
  if F4 <> F8 then
    for I := 0 to F18 - 1 do
    begin
      T0 := I / F18;
      T1 := (I + 1) / F18;
      A := Sin(dep_004A64E4(dep_004A2B6C(F1C, F20, T0)));
      B := Sin(dep_004A64E4(dep_004A2B6C(F1C, F20, T1)));
      dep_0058C964(dep_004A2B6C(F4, F8, T0), dep_004A2B6C(F4, F8, T1));
    end;
end;
end.
