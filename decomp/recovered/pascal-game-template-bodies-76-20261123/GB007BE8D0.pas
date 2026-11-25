unit GB007BE8D0;
interface
type
TVec3 = record X, Y, Z: Single; end;
TQuad = array[0..3] of TVec3;
TG = class(TObject)
  function dep_007BE570: TVec3;
  function dep_007BE648: TVec3;
  function dep_007BE7F8: TVec3;
  function dep_007BE720: TVec3;
end;
TV = class(TG)
  function sub_007BE8D0(B: TG): Single;
end;
function dep_0050EF78(const P0, P1, P2: TVec3; const P3: TVec3; X, Z: Single): Integer;
function dep_004A5D98(const A, B, C: TVec3; const D: TVec3): Single;
implementation
function TG.dep_007BE570: TVec3; begin end;
function TG.dep_007BE648: TVec3; begin end;
function TG.dep_007BE7F8: TVec3; begin end;
function TG.dep_007BE720: TVec3; begin end;
function dep_0050EF78(const P0, P1, P2: TVec3; const P3: TVec3; X, Z: Single): Integer; begin Result := 0; end;
function dep_004A5D98(const A, B, C: TVec3; const D: TVec3): Single; begin Result := 0; end;
function TV.sub_007BE8D0(B: TG): Single;
var D: Single; PA, PB: TQuad; I, J: Integer;
begin
  Result := 3.4E38;
  PA[0] := dep_007BE570;
  PA[1] := dep_007BE648;
  PA[2] := dep_007BE7F8;
  PA[3] := dep_007BE720;
  PB[0] := B.dep_007BE570;
  PB[1] := B.dep_007BE648;
  PB[2] := B.dep_007BE7F8;
  PB[3] := B.dep_007BE720;
  if dep_0050EF78(PA[0], PA[1], PA[2], PA[3], PB[0].X, PB[0].Z) = 1 then begin
    Result := 0;
    Exit;
  end;
  if dep_0050EF78(PB[0], PB[1], PB[2], PB[3], PA[0].X, PA[0].Z) = 1 then begin
    Result := 0;
    Exit;
  end;
  for I := 0 to 3 do
    for J := 0 to 3 do begin
      D := dep_004A5D98(PA[I], PA[(I + 1) mod 4], PB[J], PB[(J + 1) mod 4]);
      if D < Result then
        Result := D;
    end;
end;
end.
