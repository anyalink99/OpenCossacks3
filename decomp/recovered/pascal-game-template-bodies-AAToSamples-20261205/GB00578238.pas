//578238 770 @sub_00578238 sub_00578238
unit GB00578238;
interface
type
TAttrs = class
  F4: Integer;
  F8: Integer;
  FC: Integer;
  F10: Integer;
  F14: Integer;
  F18: Integer;
  F1C: Byte;
  Pad: array[0..$58-$1D-1] of Byte;
  F58: Integer;
  F5C: Integer;
  procedure dep_0057805C(K, V: Integer);
  procedure dep_005780A8(K, V: Integer);
  procedure dep_005780E8(K: Integer);
  procedure dep_00578154;
end;
TChoose = function(DC, A, B, C, D: Integer; var R: Integer): Integer; stdcall;
var dep_008FBAB4: ^Boolean;
var dep_008FC090: ^Boolean;
var dep_008FC244: ^Boolean;
const
  { WGL_SAMPLES_ARB values by anti-aliasing mode 1..5 (none, 2x, 2x HQ, 4x, 4x HQ; 0 = default): GLScene's
    pixel-format code (GLWin32Context, cAAToSamples) follows this pattern; the identifier is not evidenced by the
    repository's GLScene snapshots (owner decision Q-DATA9-1: value, type and placement proved by the compile). }
  cAAToSamples: array[1..5] of Integer = (1, 2, 2, 4, 4);
var dep_008FCDD8: ^TChoose;
procedure sub_00578238(A: TAttrs; B: Integer; U: Integer; D: Integer; var R: Integer; Count: Integer);
implementation
procedure TAttrs.dep_0057805C(K, V: Integer); begin end;
procedure TAttrs.dep_005780A8(K, V: Integer); begin end;
procedure TAttrs.dep_005780E8(K: Integer); begin end;
procedure TAttrs.dep_00578154; begin end;
procedure sub_00578238(A: TAttrs; B: Integer; U: Integer; D: Integer; var R: Integer; Count: Integer);
  procedure dep_005781F0;
  begin
    if dep_008FCDD8^(B, A.F58, A.F5C, $20, D, R) = 0 then R := 0;
  end;
var X: Boolean;
begin
  A.dep_0057805C($2010, 1);
  A.dep_0057805C($2003, $2027);
  X := (A.F4 = $40) or (A.F4 = $80);
  if X then
    if dep_008FBAB4^ then
      A.dep_0057805C($2013, $21A0)
    else
    begin
      A.dep_0057805C($2013, $202B);
      A.dep_0057805C($20B0, 1);
    end;
  if Count > 1 then A.dep_0057805C($2024, Count - 1);
  A.dep_0057805C($2014, A.F4);
  if A.F8 > 0 then A.dep_0057805C($201B, A.F8);
  A.dep_0057805C($2022, A.FC);
  if A.F10 > 0 then A.dep_0057805C($2023, A.F10);
  if A.F14 > 0 then A.dep_0057805C($201D, A.F14);
  if A.F18 > 0 then A.dep_0057805C($2024, A.F18);
  if (A.F1C <> 0) and dep_008FC090^ and dep_008FC244^ then
  begin
    if A.F1C = 1 then
      A.dep_0057805C($2041, 0)
    else
    begin
      A.dep_0057805C($2041, 1);
      A.dep_0057805C($2042, cAAToSamples[A.F1C]);
    end;
  end;
  A.dep_00578154;
  dep_005781F0;
  if (R = 0) and (A.FC >= $20) then begin A.dep_005780A8($2022, $18); dep_005781F0; end;
  if (R = 0) and (A.FC >= $18) then begin A.dep_005780A8($2022, $10); dep_005781F0; end;
  if (R = 0) and (A.F4 >= $18) then begin A.dep_005780A8($2014, $10); dep_005781F0; end;
  if (R = 0) and (A.F1C <> 0) then
  begin
    A.dep_005780A8($2022, A.FC);
    A.dep_005780E8($2041);
    A.dep_005780E8($2042);
    dep_005781F0;
  end;
  if (R = 0) and (A.FC >= $20) then begin A.dep_005780A8($2022, $18); dep_005781F0; end;
  if (R = 0) and (A.FC >= $18) then begin A.dep_005780A8($2022, $10); dep_005781F0; end;
  if (R = 0) and (A.F4 >= $18) then begin A.dep_005780A8($2014, $10); dep_005781F0; end;
  if R = 0 then
  begin
    A.dep_005780A8($2014, A.F4);
    A.dep_005780A8($2022, A.FC);
    A.dep_005780E8($2003);
    dep_005781F0;
  end;
end;
end.
