unit GB0071FDC4;
interface
type
TXHeightMap = array of array of Single;
TX = class(TObject)
  Pad0: array[4..$9B] of Byte;
  F9C, FA0: TXHeightMap;
  procedure sub_0071FDC4(Map: TXHeightMap; W, H: Integer);
end;
function dep_00439FEC(X: Extended): Integer;
function dep_004A2B6C(A, B, T: Single): Single;
function dep_00406B7C(P: Pointer): Integer;
implementation
function dep_00406B7C(P: Pointer): Integer; begin Result := 0; end;
function dep_00439FEC(X: Extended): Integer; begin Result := 0; end;
function dep_004A2B6C(A, B, T: Single): Single; begin Result := 0; end;
procedure TX.sub_0071FDC4(Map: TXHeightMap; W, H: Integer);
var IX, IY, IY1: Integer; FX, FY, X, Y, A, B, DX, DY: Single; Tmp: TXHeightMap; I, J, IX1: Integer;
begin
  SetLength(Tmp, dep_00406B7C(Pointer(Map)), dep_00406B7C(Pointer(Map[0])));
  for I := 0 to W - 1 do
    for J := 0 to H - 1 do
      Tmp[I][J] := Map[I][J];
  for J := 0 to H - 1 do
    for I := 0 to W - 1 do
    begin
      FX := I;
      FY := J;
      X := FX + F9C[I][J];
      Y := FY + FA0[I][J];
      if (X >= 0) and (Y >= 0) and (W - 1 > X) and (H - 1 > Y) then
      begin
        IX := dep_00439FEC(X);
        IY := dep_00439FEC(Y);
        IX1 := IX + 1;
        IY1 := IY + 1;
        DX := X - IX;
        DY := Y - IY;
        A := dep_004A2B6C(Tmp[IX][IY], Tmp[IX1][IY], DX);
        B := dep_004A2B6C(Tmp[IX][IY], Tmp[IX][IY1], DY);
        Map[I][J] := dep_004A2B6C(A, B, 0.5);
      end;
    end;
  Tmp := nil;
end;
end.
