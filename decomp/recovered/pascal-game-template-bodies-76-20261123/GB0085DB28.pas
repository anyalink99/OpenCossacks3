unit GB0085DB28;
interface
type
TVec3 = record X, Y, Z: Single; end;
TQuad = array[0..3] of TVec3;
TCell = record F0, F4, F8: Integer; end;
TCells = array[0..0] of TCell;
PCells = ^TCells;
TRows = array[0..0] of PCells;
PRows = ^TRows;
PPRows = ^PRows;
TM = class(TObject)
  function dep_007D94A0: PPRows;
  function dep_007D95A0: Integer;
  function dep_007D958C: Integer;
end;
TV = class(TObject)
  F4: TM;
  procedure dep_0085D120(A, B: Integer; C, P1, P2, P3: Integer);
  procedure sub_0085DB28(const Q: TQuad; C: Integer; P1, P2, P3: Integer);
end;
function dep_004A6A5C(S: Single): Integer;
function dep_0050FBA0(V, A, B: Integer): Boolean;
function dep_0050EF78(const P0, P1, P2: TVec3; const P3: TVec3; X, Z: Single): Integer;
implementation
function TM.dep_007D94A0: PPRows; begin Result := nil; end;
function TM.dep_007D95A0: Integer; begin Result := 0; end;
function TM.dep_007D958C: Integer; begin Result := 0; end;
procedure TV.dep_0085D120(A, B: Integer; C, P1, P2, P3: Integer); begin end;
function dep_004A6A5C(S: Single): Integer; begin Result := 0; end;
function dep_0050FBA0(V, A, B: Integer): Boolean; begin Result := False; end;
function dep_0050EF78(const P0, P1, P2: TVec3; const P3: TVec3; X, Z: Single): Integer; begin Result := 0; end;
{$R-}
procedure TV.sub_0085DB28(const Q: TQuad; C: Integer; P1, P2, P3: Integer);
var W, H, MinX, MaxX, MinZ, MaxZ: Integer; G: PPRows; I, J, K: Integer;
begin
  G := F4.dep_007D94A0;
  W := F4.dep_007D95A0;
  H := F4.dep_007D958C;
  MinX := $7FFFFFFF;
  MinZ := $7FFFFFFF;
  MaxX := -$7FFFFFFF;
  MaxZ := -$7FFFFFFF;
  for K := 0 to 3 do begin
    if MinX > Q[K].X then
      MinX := dep_004A6A5C(Q[K].X);
    if MaxX < Q[K].X then
      MaxX := dep_004A6A5C(Q[K].X);
    if MinZ > Q[K].Z then
      MinZ := dep_004A6A5C(Q[K].Z);
    if MaxZ < Q[K].Z then
      MaxZ := dep_004A6A5C(Q[K].Z);
  end;
  for I := MinZ * 2 - 1 to MaxZ * 2 + 1 do
    for J := MinX * 2 - 1 to MaxX * 2 + 1 do
      if dep_0050FBA0(I, -W div 2, W div 2 - 1) and dep_0050FBA0(J, -H div 2, H div 2 - 1) then
        if (dep_0050EF78(Q[0], Q[1], Q[2], Q[3], J / 2, I / 2) = 1) or
          (dep_0050EF78(Q[0], Q[1], Q[2], Q[3], J / 2, (I + 1) / 2) = 1) or
          (dep_0050EF78(Q[0], Q[1], Q[2], Q[3], (J + 1) / 2, I / 2) = 1) or
          (dep_0050EF78(Q[0], Q[1], Q[2], Q[3], (J + 1) / 2, (I + 1) / 2) = 1) then
          if G^^[W div 2 + I]^[H div 2 + J].F4 = $7FFF then begin
            G^^[W div 2 + I]^[H div 2 + J].F4 := -1;
            dep_0085D120(W div 2 + I, H div 2 + J, C, P1, P2, P3);
          end;
end;
end.
