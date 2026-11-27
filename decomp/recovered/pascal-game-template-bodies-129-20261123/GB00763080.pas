unit GB00763080;
interface
type
TVec3 = record X, Y, Z: Single; end;
PVec3 = ^TVec3;
TIntBox = record V: Integer; end;
TVec2 = record U, V: Single; end;
TCol = record R, G, B, A: Single; end;
TVA = array[0..100000] of TVec3;
PVA = ^TVA;
TTA = array[0..100000] of TVec2;
PTA = ^TTA;
TCA = array[0..100000] of TCol;
PCA = ^TCA;
TIA = array[0..100000] of Integer;
TSA = array[0..100000] of Single;
PSA = ^TSA;
PIA = ^TIA;
TNine = record V: array[0..8] of TVec3; end;
PNine = ^TNine;
TTNine = record T: array[0..8] of TVec2; end;
PTNine = ^TTNine;
{$A1}
TCell = record
  Pad0: array[0..7] of Byte;
  F8: Double;
  F10: Single;
  F14: Single;
  F18: Single;
end;
PCell = ^TCell;
TItem = record
  Pad0: array[0..7] of Byte;
  F8: Double;
end;
PItem = ^TItem;
TCPA = array[0..100000] of PCell;
PCPA = ^TCPA;
TIPA = array[0..100000] of PItem;
PIPA = ^TIPA;
TGrid = class(TObject)
  Pad0: array[0..$8-$4-1] of Byte;
  F8: Integer;
  FC: Integer;
  F10: PIPA;
end;
TCDyn = array of PCell;
TGrid2 = class(TObject)
  Pad0: array[0..$10-$4-1] of Byte;
  F10: TCDyn;
end;
TBuf = class(TObject)
  Pad0: array[0..$8-$4-1] of Byte;
  F8: Integer;
  Pad1: array[0..$19-$C-1] of Byte;
  F19: Boolean;
  procedure dep_004A96A4(B: Boolean);
  procedure dep_004A95B4(N: Integer);
end;
TD004A9B84 = class(TBuf)
  Pad2: array[0..$24-$1C-1] of Byte;
  F24: PVA;
  constructor dep_004A9B84;
end;
TD004A9B84C = class of TD004A9B84;
TD004AA3F8 = class(TBuf)
  Pad2: array[0..$24-$1C-1] of Byte;
  F24: PTA;
  constructor dep_004AA3F8;
end;
TD004AA3F8C = class of TD004AA3F8;
TD004AA0E0 = class(TBuf)
  Pad2: array[0..$24-$1C-1] of Byte;
  F24: PCA;
  constructor dep_004AA0E0;
end;
TD004AA0E0C = class of TD004AA0E0;
TD004AA4E4 = class(TBuf)
  Pad2: array[0..$24-$1C-1] of Byte;
  F24: PIA;
  constructor dep_004AA4E4;
end;
TD004AA4E4C = class of TD004AA4E4;
TFE = object
  Pad0: array[0..15] of Byte;
  procedure dep_00828E3C(var A, B: TVec3);
end;
TScr = class(TObject)
  function dep_00710218: Integer;
  function dep_00710208: Integer;
  function dep_00710210: Integer;
end;
PScr = ^TScr;
TXF = class(TObject)
  Pad0: array[0..$A0-$4-1] of Byte;
  FA0: Double;
  FA8: Single;
  FAC: Single;
  FB0: Boolean;
  Pad1: array[0..$B4-$B1-1] of Byte;
  FB4: TCol;
  FC4: Integer;
  FC8: TGrid;
  FCC: TGrid2;
  FD0: TD004A9B84;
  FD4: TD004AA3F8;
  FD8: TD004AA0E0;
  FDC: TD004AA4E4;
  FE0: TFE;
  Pad2: array[0..$110-$F0-1] of Byte;
  F110: Boolean;
  F111: Boolean;
  Pad3: array[0..$114-$112-1] of Byte;
  F114: Single;
  F118: Boolean;
  Pad4: array[0..$11C-$119-1] of Byte;
  F11C: Single;
  procedure sub_00763080;
end;
{$A8}
var
  dep_008FC414: PScr;
  dep_008FC834: PVec3;
  dep_008FC358: PVec3;
  dep_004A89AC: TD004A9B84C;
  dep_004A8C8C: TD004AA3F8C;
  dep_004A8AAC: TD004AA0E0C;
  dep_004A8D5C: TD004AA4E4C;
function dep_00872DBC(I: Integer): Single;
function dep_004A6AA0(X: Single): Integer;
function dep_004A6E54(V, Lo, Hi: Integer): Integer;
function dep_004A368C(const A: TVec3; S: Single): TVec3;
function dep_004A2504(const A, B: TVec3): TVec3;
function dep_004A2338(const A, B: TVec3): TVec3;
function dep_004A3564(const A: TVec3): TVec3;
function dep_004A2144(X, Y, Z: Single): TVec3;
function dep_00761FE4(P: PItem): Single;
function dep_004A6E64(X, Lo, Hi: Single): Single;
function dep_004A2B6C(A, B, T: Single): Single;
function dep_004A6B7C(A, B: Single): Single;
function dep_004A6BEC(A, B: Single): Single;
implementation
procedure TBuf.dep_004A96A4(B: Boolean); begin end;
procedure TBuf.dep_004A95B4(N: Integer); begin end;
constructor TD004A9B84.dep_004A9B84; begin end;
constructor TD004AA3F8.dep_004AA3F8; begin end;
constructor TD004AA0E0.dep_004AA0E0; begin end;
constructor TD004AA4E4.dep_004AA4E4; begin end;
procedure TFE.dep_00828E3C(var A, B: TVec3); begin end;
function TScr.dep_00710218: Integer; begin Result := 0; end;
function TScr.dep_00710208: Integer; begin Result := 0; end;
function TScr.dep_00710210: Integer; begin Result := 0; end;
function dep_00872DBC(I: Integer): Single; begin Result := 0; end;
function dep_004A6AA0(X: Single): Integer; begin Result := 0; end;
function dep_004A6E54(V, Lo, Hi: Integer): Integer; begin Result := 0; end;
function dep_004A368C(const A: TVec3; S: Single): TVec3; begin end;
function dep_004A2504(const A, B: TVec3): TVec3; begin end;
function dep_004A2338(const A, B: TVec3): TVec3; begin end;
function dep_004A3564(const A: TVec3): TVec3; begin end;
function dep_004A2144(X, Y, Z: Single): TVec3; begin end;
function dep_00761FE4(P: PItem): Single; begin Result := 0; end;
function dep_004A6E64(X, Lo, Hi: Single): Single; begin Result := 0; end;
function dep_004A2B6C(A, B, T: Single): Single; begin Result := 0; end;
function dep_004A6B7C(A, B: Single): Single; begin Result := 0; end;
function dep_004A6BEC(A, B: Single): Single; begin Result := 0; end;

procedure TXF.sub_00763080;
var
  CW, CH, HX, HY, Avg, Scale: Single;
  NW, NH, XR, XL, YB: Integer;
  J24: Integer;
  K, Idx, I, J, X0, Y0, X1, Y1, HW, HH: Integer;
  N0, N1, N2, N3, N4, N5, N6, N7: Integer;
  B, X, Y, YM, Cn, M: Integer;
  PC: PCell;
  A, BV, P, S1, S2, C1, C2, C3, C4: TVec3;
  Corn: array[0..3] of TVec3;
begin
  if F110 then
    Scale := dep_00872DBC(dep_008FC414^.dep_00710218) * FA8
  else
    Scale := FA8;
  if FD0 = nil then
  begin
    FD0 := dep_004A89AC.dep_004A9B84;
    FD0.F19 := False;
    FD0.dep_004A96A4(False);
    FD4 := dep_004A8C8C.dep_004AA3F8;
    FD4.F19 := False;
    FD4.dep_004A96A4(False);
    FD8 := dep_004A8AAC.dep_004AA0E0;
    FD8.F19 := False;
    FD8.dep_004A96A4(False);
    FDC := dep_004A8D5C.dep_004AA4E4;
    FDC.F19 := False;
    FDC.dep_004A96A4(False);
  end;
  FE0.dep_00828E3C(A, BV);
  HX := -dep_008FC414^.dep_00710208 * 0.5;
  HY := -dep_008FC414^.dep_00710210 * 0.5;
  HW := dep_008FC414^.dep_00710208 div 2;
  HH := dep_008FC414^.dep_00710210 div 2;
  CW := dep_008FC414^.dep_00710208 / FC8.F8;
  CH := dep_008FC414^.dep_00710210 / FC8.FC;
  X0 := dep_004A6E54(dep_004A6AA0((HW + A.X) / CW), 0, FC8.F8 - 1);
  Y0 := dep_004A6E54(dep_004A6AA0((HH + A.Z) / CH), 0, FC8.FC - 1);
  X1 := dep_004A6E54(dep_004A6AA0((HW + BV.X) / CW), 0, FC8.F8 - 1);
  Y1 := dep_004A6E54(dep_004A6AA0((HH + BV.Z) / CH), 0, FC8.FC - 1);
  S2 := dep_004A368C(dep_008FC834^, CW * 0.5);
  S1 := dep_004A368C(dep_008FC358^, CH * 0.5);
  C1 := dep_004A2504(S1, S2);
  C2 := dep_004A2338(S1, S2);
  C3 := dep_004A2338(dep_004A3564(S1), S2);
  C4 := dep_004A2504(dep_004A3564(S1), S2);
  Corn[0] := C1;
  Corn[1] := C2;
  Corn[2] := C3;
  Corn[3] := C4;
  K := (X1 - X0 + 1) * (Y1 - Y0 + 1);
  FD0.dep_004A95B4(K * 9);
  FD4.dep_004A95B4(FD0.F8);
  FD8.dep_004A95B4(FD0.F8);
  FDC.dep_004A95B4(K * 24);
  while False and (@Idx = nil) do ;
  K := 0;
  for J := Y0 to Y1 do
    for I := X0 to X1 do
    begin
      Idx := FC8.F8 * J + I;
      P := dep_004A2144((Idx mod FC8.F8 + 0.5) * CW + HX, FAC, (Idx div FC8.F8 + 0.5) * CH + HY);
      J24 := K * 24;
      B := K * 9;
      if FB0 then
      begin
        with FD4 do begin
        F24^[B].U := 0.5;
        F24^[B].V := 0.5;
        F24^[B + 1].U := 0;
        F24^[B + 1].V := 0;
        F24^[B + 2].U := 0;
        F24^[B + 2].V := 0.5;
        F24^[B + 3].U := 0;
        F24^[B + 3].V := 1;
        F24^[B + 4].U := 0.5;
        F24^[B + 4].V := 1;
        F24^[B + 5].U := 1;
        F24^[B + 5].V := 1;
        F24^[B + 6].U := 1;
        F24^[B + 6].V := 0.5;
        F24^[B + 7].U := 1;
        F24^[B + 7].V := 0;
        F24^[B + 8].U := 0.5;
        F24^[B + 8].V := 0;
        end;
      end;
      with FD0 do
      begin
        PSA(F24)^[B * 3] := P.X;
        PSA(F24)^[B * 3 + 1] := P.Y;
        PSA(F24)^[B * 3 + 2] := P.Z;
        PSA(F24)^[B * 3 + 3] := P.X + Corn[0].X;
        PSA(F24)^[B * 3 + 4] := P.Y;
        PSA(F24)^[B * 3 + 5] := P.Z + Corn[0].Z;
        PSA(F24)^[B * 3 + 6] := P.X;
        PSA(F24)^[B * 3 + 7] := P.Y;
        PSA(F24)^[B * 3 + 8] := P.Z + Corn[1].Z;
        PSA(F24)^[B * 3 + 9] := P.X + Corn[1].X;
        PSA(F24)^[B * 3 + 10] := P.Y;
        PSA(F24)^[B * 3 + 11] := P.Z + Corn[1].Z;
        PSA(F24)^[B * 3 + 12] := P.X + Corn[2].X;
        PSA(F24)^[B * 3 + 13] := P.Y;
        PSA(F24)^[B * 3 + 14] := P.Z;
        PSA(F24)^[B * 3 + 15] := P.X + Corn[2].X;
        PSA(F24)^[B * 3 + 16] := P.Y;
        PSA(F24)^[B * 3 + 17] := P.Z + Corn[2].Z;
        PSA(F24)^[B * 3 + 18] := P.X;
        PSA(F24)^[B * 3 + 19] := P.Y;
        PSA(F24)^[B * 3 + 20] := P.Z + Corn[3].Z;
        PSA(F24)^[B * 3 + 21] := P.X + Corn[3].X;
        PSA(F24)^[B * 3 + 22] := P.Y;
        PSA(F24)^[B * 3 + 23] := P.Z + Corn[3].Z;
        PSA(F24)^[B * 3 + 24] := P.X + Corn[0].X;
        PSA(F24)^[B * 3 + 25] := P.Y;
        PSA(F24)^[B * 3 + 26] := P.Z;
      end;
      begin
        with FD8 do
          for M := 0 to 8 do
            F24^[B + M] := Self.FB4;
      with FDC do begin
      F24^[J24] := B + 0;
      F24^[J24 + 1] := B + 1;
      F24^[J24 + 2] := B + 2;
      F24^[J24 + 3] := B + 0;
      F24^[J24 + 4] := B + 2;
      F24^[J24 + 5] := B + 3;
      F24^[J24 + 6] := B + 0;
      F24^[J24 + 7] := B + 3;
      F24^[J24 + 8] := B + 4;
      F24^[J24 + 9] := B + 0;
      F24^[J24 + 10] := B + 4;
      F24^[J24 + 11] := B + 5;
      F24^[J24 + 12] := B + 0;
      F24^[J24 + 13] := B + 5;
      F24^[J24 + 14] := B + 6;
      F24^[J24 + 15] := B + 0;
      F24^[J24 + 16] := B + 6;
      F24^[J24 + 17] := B + 7;
      F24^[J24 + 18] := B + 0;
      F24^[J24 + 19] := B + 7;
      F24^[J24 + 20] := B + 8;
      F24^[J24 + 21] := B + 0;
      F24^[J24 + 22] := B + 8;
      F24^[J24 + 23] := B + 1;
      end;
      PC := PCPA(FCC.F10)^[Idx];
      if dep_00761FE4(FC8.F10[Idx]) <> PC^.F18 then
      begin
        PC^.F14 := PC^.F10;
        PC^.F8 := FC8.F10[Idx]^.F8;
        PC^.F18 := dep_00761FE4(FC8.F10[Idx]);
      end;
      if PC^.F10 <> PC^.F18 then
      begin
        PC^.F10 := dep_004A2B6C(PC^.F14, PC^.F18, dep_004A6E64((FA0 - PC^.F8) * Scale, 0, 1));
        PC^.F10 := dep_004A6E64(PC^.F10, dep_004A6B7C(PC^.F14, PC^.F18), dep_004A6BEC(PC^.F14, PC^.F18));
      end;
      with FC8 do
      begin
        X := I;
        Y := J;
        Y := Y; Y := Y;
        XR := X + 1;
        if F8 <= XR then XR := F8 - 1;
        YM := Y - 1;
        if YM < 0 then YM := 0;
        XL := X - 1;
        if XL < 0 then XL := 0;
        YB := Y + 1;
        if FC <= YB then YB := FC - 1;
        N0 := F8 * YM + XR;
        N1 := F8 * YM + X;
        N2 := F8 * YM + XL;
        N3 := F8 * Y + XR;
        Cn := F8 * Y + X;
        N4 := F8 * Y + XL;
        N5 := F8 * YB + XR;
        N6 := F8 * YB + X;
        N7 := F8 * YB + XL;
      end;
      with FCC do
      begin
        Self.FD8.F24^[B].A := F10[Cn]^.F10;
        Self.FD8.F24^[B + 1].A := (F10[Cn]^.F10 + F10[N4]^.F10 + F10[N7]^.F10 + F10[N6]^.F10) * 0.25;
        Self.FD8.F24^[B + 2].A := (F10[Cn]^.F10 + F10[N6]^.F10) * 0.5;
        Self.FD8.F24^[B + 3].A := (F10[Cn]^.F10 + F10[N3]^.F10 + F10[N5]^.F10 + F10[N6]^.F10) * 0.25;
        Self.FD8.F24^[B + 4].A := (F10[Cn]^.F10 + F10[N3]^.F10) * 0.5;
        Self.FD8.F24^[B + 5].A := (F10[Cn]^.F10 + F10[N3]^.F10 + F10[N0]^.F10 + F10[N1]^.F10) * 0.25;
        Self.FD8.F24^[B + 6].A := (F10[Cn]^.F10 + F10[N1]^.F10) * 0.5;
        Self.FD8.F24^[B + 7].A := (F10[Cn]^.F10 + F10[N1]^.F10 + F10[N2]^.F10 + F10[N4]^.F10) * 0.25;
        Self.FD8.F24^[B + 8].A := (F10[Cn]^.F10 + F10[N4]^.F10) * 0.5;
      end;
      end;
      if F111 then
        with FD8 do
        begin
          Avg := 0;
          for M := 0 to 8 do
            Avg := Avg + F24^[B + M].A;
          Avg := Avg / 9;
          if Avg < 1 then
          begin
            Avg := Avg * Self.F114;
            for M := 0 to 8 do
              F24^[B + M].A := F24^[B + M].A * Avg;
          end;
        end;
      Inc(K);
    end;
  if F118 then
  begin
    NW := X1 - X0 + 1;
    NH := Y1 - Y0 + 1;
    for Idx := 0 to FD8.F8 - 1 do
    begin
      X := Idx mod NW;
      Y := Idx div NH;
      XR := X + 1;
      XL := X - 1;
      YB := Y + 1;
      N3 := (Y * NW + XR) * 9;
      Cn := (Y * NW + X) * 9;
      N4 := (Y * NW + XL) * 9;
      N6 := (YB * NW + X) * 9;
      N7 := (YB * NW + XL) * 9;
      if (N3 + 8 >= 0) and (N3 + 8 < FD8.F8) and (Cn + 4 >= 0) and (Cn + 4 < FD8.F8) and
        (N4 + 3 >= 0) and (N4 + 3 < FD8.F8) and (N6 + 7 >= 0) and (N6 + 7 < FD8.F8) and
        (N7 + 5 >= 0) and (N7 + 5 < FD8.F8) then
        with FD8 do
        begin
          Avg := (F24^[Cn + 1].A + F24^[N7 + 5].A + F24^[N6 + 7].A + F24^[N4 + 3].A) * 0.25;
          if Avg < 1 then
          begin
            Avg := Avg * Self.F11C;
            F24^[Cn + 1].A := Avg;
            F24^[N7 + 5].A := Avg;
            F24^[N6 + 7].A := Avg;
            F24^[N4 + 3].A := Avg;
          end;
          Avg := (F24^[Cn + 2].A + F24^[N6 + 6].A) * 0.5;
          if Avg < 1 then
          begin
            Avg := Avg * Self.F11C;
            F24^[Cn + 2].A := Avg;
            F24^[N6 + 6].A := Avg;
          end;
          Avg := (F24^[Cn + 4].A + F24^[N3 + 8].A) * 0.5;
          if Avg < 1 then
          begin
            Avg := Avg * Self.F11C;
            F24^[Cn + 4].A := Avg;
            F24^[N3 + 8].A := Avg;
          end;
          Avg := F24^[Cn].A;
          if Avg < 1 then
          begin
            Avg := Avg * Self.F11C;
            F24^[Cn].A := Avg;
          end;
        end;
    end;
  end;
end;
end.
