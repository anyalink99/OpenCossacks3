unit GB0085D598;
interface
type
TCell = record F0, F4, F8: Integer; end;
TMap = array of array of TCell;
PMap = ^TMap;
PCell = ^TCell;
TF4 = class(TObject)
  F4, F8, FC, F10: Integer;
  F14: Word;
  F16: Word;
  F18: array[0..13] of Integer;
  F50: Boolean;
  function dep_007D94A0: PMap;
  function dep_007D95A0: Integer;
  function dep_007D958C: Integer;
end;
TF8 = class(TObject)
  function dep_0084A958(A, B: Integer): Boolean;
end;
TX = class(TObject)
  F4: TF4;
  F8: TF8;
  procedure dep_0085C838(A, B, C, D: Integer);
  procedure dep_0085D120(A, B, C, D, E, F: Integer);
  function dep_0085C8D4(A, B, C, D, E: Integer): Boolean;
  procedure sub_0085D598(P1, P2: Integer; var Dist: Integer; A30, A2C: Integer; var RX, RY: Integer; A20, A1C, A18, A14, A10, AC, A8: Integer);
end;
function dep_004A6B30(A, B, C: Single): Boolean;
function dep_0050FBA0(A, B, C: Integer): Boolean;
implementation
function TF4.dep_007D94A0: PMap; begin Result := nil; end;
function TF4.dep_007D95A0: Integer; begin Result := 0; end;
function TF4.dep_007D958C: Integer; begin Result := 0; end;
function TF8.dep_0084A958(A, B: Integer): Boolean; begin Result := False; end;
procedure TX.dep_0085C838(A, B, C, D: Integer); begin end;
procedure TX.dep_0085D120(A, B, C, D, E, F: Integer); begin end;
function TX.dep_0085C8D4(A, B, C, D, E: Integer): Boolean; begin Result := False; end;
function dep_004A6B30(A, B, C: Single): Boolean; begin Result := False; end;
function dep_0050FBA0(A, B, C: Integer): Boolean; begin Result := False; end;
procedure TX.sub_0085D598(P1, P2: Integer; var Dist: Integer; A30, A2C: Integer; var RX, RY: Integer; A20, A1C, A18, A14, A10, AC, A8: Integer);
label E1, E2, E3, E4, D1, D2, D3, D4, N1, N2, N3, N4;
var
  L10, L14, L18, L1C, L20: Integer;
  L21, L22: Boolean;
  L24: Word;
  M: PMap;
  X, Y: Integer;
begin
  if F4.F50 then
  begin
    dep_0085C838(0, 0, F4.F8, F4.F4);
    F4.F50 := False;
  end;
  L24 := F4.F14;
  M := F4.dep_007D94A0;
  L18 := F4.dep_007D95A0;
  L1C := F4.dep_007D958C;
  M^[P1][P2].F4 := 1;
  dep_0085D120(P1, P2, A14, A10, AC, A8);
  RX := -1;
  RY := -1;
  L20 := 0;
  while (L20 < A2C) and (Dist < A30) do
  begin
    L21 := False;
    L22 := False;
    for X := P1 - Dist - 1 to Dist + P1 + 1 do
      for Y := P2 - Dist - 1 to Dist + P2 + 1 do
        if dep_004A6B30(X, 0, L18) and dep_0050FBA0(Y, 0, L1C) and (M^[X][Y].F4 = Dist) then
        begin
      if dep_004A6B30(X, 0, L18) and dep_0050FBA0(Y - 1, 0, L1C) then
      begin
        if M^[X][Y - 1].F4 = 32767 then goto D1;
      E1:
        if Cardinal(M^[X][Y - 1].F4) <> $FFFFFFFF then goto N1;
        if False then goto E1;
      D1:
        L10 := M^[X][Y - 1].F4;
        if L10 <> -2 then
        begin
          M^[X][Y - 1].F4 := Dist + 1;
          dep_0085D120(X, Y - 1, A14, A10, AC, A8);
        end;
        L21 := True;
        if not L22 and (L10 = 32767) then
          if F8.dep_0084A958(Y - 1, X) then
            if not dep_0085C8D4(A20, A1C, X, Y - 1, A18) then
            begin
              RX := X;
              RY := Y - 1;
              L22 := True;
            end;
      N1:
      end;
      if dep_004A6B30(X, 0, L18) and dep_0050FBA0(Y + 1, 0, L1C) then
      begin
        if M^[X][Y + 1].F4 = 32767 then goto D2;
      E2:
        if Cardinal(M^[X][Y + 1].F4) <> $FFFFFFFF then goto N2;
        if False then goto E2;
      D2:
        L10 := M^[X][Y + 1].F4;
        if L10 <> -2 then
        begin
          M^[X][Y + 1].F4 := Dist + 1;
          dep_0085D120(X, Y + 1, A14, A10, AC, A8);
        end;
        L21 := True;
        if not L22 and (L10 = 32767) then
          if F8.dep_0084A958(Y + 1, X) then
            if not dep_0085C8D4(A20, A1C, X, Y + 1, A18) then
            begin
              RX := X;
              RY := Y + 1;
              L22 := True;
            end;
      N2:
      end;
      if dep_004A6B30(X - 1, 0, L18) and dep_0050FBA0(Y, 0, L1C) then
      begin
        if M^[X - 1][Y].F4 = 32767 then goto D3;
      E3:
        if Cardinal(M^[X - 1][Y].F4) <> $FFFFFFFF then goto N3;
        if False then goto E3;
      D3:
        L10 := M^[X - 1][Y].F4;
        if L10 <> -2 then
        begin
          M^[X - 1][Y].F4 := Dist + 1;
          dep_0085D120(X - 1, Y, A14, A10, AC, A8);
        end;
        L21 := True;
        if not L22 and (L10 = 32767) then
          if F8.dep_0084A958(Y, X - 1) then
            if not dep_0085C8D4(A20, A1C, X - 1, Y, A18) then
            begin
              RX := X - 1;
              RY := Y;
              L22 := True;
            end;
      N3:
      end;
      if dep_004A6B30(X + 1, 0, L18) and dep_0050FBA0(Y, 0, L1C) then
      begin
        if M^[X + 1][Y].F4 = 32767 then goto D4;
      E4:
        if Cardinal(M^[X + 1][Y].F4) <> $FFFFFFFF then goto N4;
        if False then goto E4;
      D4:
        L10 := M^[X + 1][Y].F4;
        if L10 <> -2 then
        begin
          M^[X + 1][Y].F4 := Dist + 1;
          dep_0085D120(X + 1, Y, A14, A10, AC, A8);
        end;
        L21 := True;
        if not L22 and (L10 = 32767) then
          if F8.dep_0084A958(Y, X + 1) then
            if not dep_0085C8D4(A20, A1C, X + 1, Y, A18) then
            begin
              RX := X + 1;
              RY := Y;
              L22 := True;
            end;
      N4:
      end;
        end;
    if not L21 then
      Inc(L20)
    else
      L20 := 0;
    if L22 then Break;
    Inc(Dist);
  end;
  if False then L14 := 0;
end;
end.
