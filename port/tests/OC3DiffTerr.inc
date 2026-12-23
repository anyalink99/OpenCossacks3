{ ---- the height of the ground (part of OC3Diff.lpr) ----
  XTerrain 0x80FFE0 (exact, with the cells), 0x810498 (without the steps of the picking), 0x81118C (of a pattern) and 0x80FCB4 (the borders
  around the map), with the routines below them: the level under a sub-cell and its corner marks (0x81348C), the
  height of a corner with the cliffs (0x817C30), the cell (0x82ED00) and the height (0x82EDCC). Both sides stand on
  the same made-up heights and cells: slopes, steps of whole levels, flat ground, heights without a value. }

const
  cTerW = 16;
  cTerH = 12;       { not square: a swapped index shows }
  cBorder = 4;

type
  TFnHeight = function(T: Pointer; X, Z: Single): Extended;
  TFnMark = function(H: Pointer; X, Y: Integer): Boolean;

var
  TerData: TXTerrainData;            { the heights and the cells; the original reads the same arrays }
  TerLite: array[0..7] of TXTerrainDataLite;
  TerMarks: array of array of ShortInt;
  Ters: array[0..1] of Pointer;
  TerHF: array[0..1] of Pointer;

procedure NeedTerrain;
var
  K, X, Y, W1, H1: Integer;
  D, B, L: Pointer;
begin
  if TerData = nil then
  begin
    TerData := TXTerrainData(TXTerrainData.NewInstance);
    TerData.FWidth := cTerW;
    TerData.FHeight := cTerH;
    SetLength(TerData.FHeights, cTerW + 1, cTerH + 1);
    SetLength(TerData.FCells, cTerW, cTerH);
    SetLength(TerMarks, cTerW * 2, cTerH * 2);
    for K := 0 to 7 do
    begin
      TerLite[K] := TXTerrainDataLite(TXTerrainDataLite.NewInstance);
      { the borders in the order of the list: x left, middle, right; the corners have both sizes of the border }
      W1 := cTerH;
      H1 := cTerW;
      if K in [0, 1, 2, 5, 6, 7] then
        W1 := cBorder;
      if K in [0, 3, 5, 2, 4, 7] then
        H1 := cBorder;
      TerLite[K].FWidth := W1;
      TerLite[K].FHeight := H1;
      SetLength(TerLite[K].FHeights, W1 + 1, H1 + 1);
    end;
  end;
  if Ters[NetSide] <> nil then
    Exit;
  if NetSide = 1 then
  begin
    Ters[1] := TXTerrain.NewInstance;
    TerHF[1] := TXHeightField.NewInstance;
    TXHeightField(TerHF[1]).FData := TerData;
    Pointer(TXHeightField(TerHF[1]).FCornerMarks) := Pointer(TerMarks);
    with TXTerrain(Ters[1]) do
    begin
      FC8 := TerData;
      FCC := TXHeightField(TerHF[1]);
      FD4 := cTerW;
      FD8 := cTerH;
      FE8 := TXTerrainBorders(TXTerrainBorders.NewInstance);
      for K := 0 to 7 do
        FE8.FGrids[K] := TerLite[K];
    end;
    Exit;
  end;
  Ters[0] := ONew('TXTerrain');
  TerHF[0] := ONew('TXHeightField');
  D := ONew('TXTerrainData');
  PutL(D, 4, cTerW);
  PutL(D, 8, cTerH);
  PutP(D, $18, Pointer(TerData.FHeights));
  PutP(D, $20, Pointer(TerData.FCells));
  PutP(TerHF[0], $A0, D);
  PutP(TerHF[0], $144, Pointer(TerMarks));
  B := ONew('TXTerrainBorders');
  for K := 0 to 7 do
  begin
    L := ONew('TXTerrainDataLite');
    PutL(L, 4, TerLite[K].FWidth);
    PutL(L, 8, TerLite[K].FHeight);
    PutP(L, $14, Pointer(TerLite[K].FHeights));
    PutP(B, $A8 + K * 4, L);
  end;
  PutP(Ters[0], $C8, D);
  PutP(Ters[0], $CC, TerHF[0]);
  PutL(Ters[0], $D4, cTerW);
  PutL(Ters[0], $D8, cTerH);
  PutP(Ters[0], $E8, B);
end;

{ new ground: heights as the generator leaves them (levels with noise), flat parts, steps }
procedure DrawTerrain;
var
  X, Y, K, Mode: Integer;

  function Hgt: Single;
  begin
    case Mode of
      0: Result := 0;
      1: Result := RndF(-0.2, 0.2);
      2: Result := Integer(Rnd mod 5) - 2;
      3: Result := RndF(-3, 3);
    else
      Result := RndF(-1, 1) * 1E-7;
    end;
    if Rnd mod 40 = 0 then
      Result := RndF(-20, 20);
    if Rnd mod 2000 = 0 then
      Result := BitsS($7FC00000);
  end;

begin
  Mode := Rnd mod 5;
  for X := 0 to cTerW do
    for Y := 0 to cTerH do
      TerData.FHeights[X][Y] := Hgt;
  for K := 0 to 7 do
    for X := 0 to High(TerLite[K].FHeights) do
      for Y := 0 to High(TerLite[K].FHeights[X]) do
        TerLite[K].FHeights[X][Y] := Hgt;
  Mode := Rnd mod 4;
  for X := 0 to cTerW - 1 do
    for Y := 0 to cTerH - 1 do
      with TerData.FCells[X][Y] do
      begin
        FillChar(TerData.FCells[X][Y], SizeOf(TCell), 0);
        if Mode = 0 then
          Continue;
        for K := 0 to 3 do
        begin
          if Rnd mod LongWord(Mode * 6) = 0 then
            Heights[K shr 1, K and 1] := Integer(Rnd mod 5) - 2;
          Occupied[K shr 1, K and 1] := Rnd and 3 = 0;
        end;
      end;
end;

function RndSpot(Size: Integer): Single;
begin
  case Rnd mod 5 of
    0: Result := Integer(Rnd mod LongWord(Size + 5)) - (Size + 4) div 2;
    1: Result := (Integer(Rnd mod LongWord(2 * Size + 5)) - Size - 2) * 0.5;
  else
    Result := RndF(-Size / 2 - 3, Size / 2 + 3);
  end;
end;

type
  TFnOver = function(T: Pointer; X, Y, Z, Offset: Single): Single;

procedure R_Ground(Side: Integer; var I: TInp; var O: TOut);
var
  K, X, Y: Integer;
  V: Single;
  Px, Pz: Single;

  procedure Put;
  begin
    if V <> V then
      LogS('NaN ')
    else
      LogFields(@V, 'f0');
  end;

begin
  NetSide := Side;
  LogReset;
  NeedTerrain;
  DrawTerrain;
  for X := 0 to High(TerMarks) do
    for Y := 0 to High(TerMarks[X]) do
      TerMarks[X][Y] := -1;
  for K := 1 to 24 do
  begin
    Px := RndSpot(cTerW);
    Pz := RndSpot(cTerH);
    LogS(#10 + FloatToStr(Px) + ',' + FloatToStr(Pz) + ' ');
    V := TFnHeight(NM($80FFE0, @TXTerrain.Sub_0080FFE0))(Ters[Side], Px, Pz);
    Put;
    V := TFnHeight(NM($810498, @TXTerrain.Sub_00810498))(Ters[Side], Px, Pz);
    Put;
    V := TFnHeight(NM($81118C, @TXTerrain.Sub_0081118C))(Ters[Side], Px, Pz);
    Put;
    V := TFnHeight(NM($817C30, @TXHeightField.Sub_00817C30))(TerHF[Side], Px, Pz);
    Put;
    V := TFnOver(NM($811F38, @TXTerrain.Sub_00811F38))(Ters[Side], Px, RndF(-9, 9), Pz, RndF(-1, 1));
    Put;
    LogI(Ord(TFnMark(NM($81348C, @TXHeightField.Sub_0081348C))(TerHF[Side], Rnd mod (cTerW * 2), Rnd mod (cTerH * 2))));
  end;
  O.Text := LogText;
end;

procedure RegisterTerr;
begin
  Add('XTerrain: height of the ground', $80FFE0, 0, 0, 1, False, GenNone, R_Ground);
  Tests[High(Tests)].Share := 2;
end;
