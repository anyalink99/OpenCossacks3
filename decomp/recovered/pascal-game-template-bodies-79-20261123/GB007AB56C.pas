unit GB007AB56C;
interface
type
TSet = set of 0..15;
TB = class(TObject)
  Pad0: array[0..$20-$4-1] of Byte;
  F20: Single;
end;
TA = class(TObject)
  Pad0: array[0..$44-$4-1] of Byte;
  F44: TB;
end;
TV007AB56C = class(TObject)
  Pad0: array[0..$20C-$4-1] of Byte;
  F20C: Single;
  F210: Single;
  Pad1: array[0..$294-$214-1] of Byte;
  F294: Single;
  Pad2: array[0..$29C-$298-1] of Byte;
  F29C: TSet;
  Pad3: array[0..$2F0-$29E-1] of Byte;
  F2F0: TA;
  Pad4: array[0..$30C-$2F4-1] of Byte;
  F30C: Single;
  Pad5: array[0..$314-$310-1] of Byte;
  F314: Single;
  Pad6: array[0..$31F-$318-1] of Byte;
  F31F: Boolean;
  Pad7: array[0..$3B0-$320-1] of Byte;
  F3B0: Single;
  F3B4: Single;
  function dep_007AF50C(A, B: Single): Single;
  procedure sub_007AB56C(A: Single);
end;
function dep_004A2B6C(A, B, C: Single): Single;
implementation
function dep_004A2B6C(A, B, C: Single): Single; begin Result := 0; end;
function TV007AB56C.dep_007AF50C(A, B: Single): Single; begin Result := 0; end;
procedure TV007AB56C.sub_007AB56C(A: Single);
var T, D, R: Single;
begin
  if A < F210 then A := F210
  else if A > F20C then A := F20C;
  if F31F then
  begin
    if F2F0 = nil then
      D := dep_007AF50C(F30C, F314)
    else
      D := F2F0.F44.F20;
    T := (A - F210) / (F20C - F210);
    R := dep_004A2B6C(F210 + D, F3B0, T);
    F3B4 := R;
  end;
  F294 := A;
  F29C := F29C + [4];
end;
end.
