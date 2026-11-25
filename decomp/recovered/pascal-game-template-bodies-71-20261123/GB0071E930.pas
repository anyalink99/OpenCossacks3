unit GB0071E930;
interface
type
TVec = record X, Y, Z: Single; end;
TSA = array[0..100000] of Single;
PSA = ^TSA;
TPA = array[0..100000] of PSA;
PPA = ^TPA;
TW = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: Integer;
  function dep_004A9D98(I: Integer): TVec;
end;
TV0071E930 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: TW;
  Pad1: array[0..111] of Byte;
  F80: PPA;
  procedure sub_0071E930(A, B: Integer);
end;
implementation
function TW.dep_004A9D98(I: Integer): TVec; begin end;
procedure TV0071E930.sub_0071E930(A, B: Integer);
var I, J, K: Integer; D, Min1, Min2, Val: Single;
begin
  Val := 0;
  for I := 0 to A do
    for J := 0 to B do begin
      Min1 := 2147483648.0;
      Min2 := 2147483648.0;
      for K := FC.F8 - 1 downto 0 do begin
        D := Sqr(FC.dep_004A9D98(K).X - I) + Sqr(FC.dep_004A9D98(K).Y - J);
        if D < Min1 then begin
          Min2 := Min1;
          Min1 := D;
          Val := FC.dep_004A9D98(K).Z;
        end else if D < Min2 then
          Min2 := D;
      end;
      F80[I][J] := (Min2 - Min1) * Val;
    end;
end;
end.
