unit GB0085DDF0;
{$W+}
interface
type
TNode = packed record X, Y: SmallInt; F4: Integer; F8, F9: Byte; Pad: Word; end;
PNode = ^TNode;
TGrid = array of array of TNode;
PGrid = ^TGrid;
TVC = packed record B: Boolean; Pad: Byte; end;
TVis = array of array of TVC;
PVis = ^TVis;
TPt = record A, B: Integer; end;
THeap = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: Integer;
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  procedure V3; virtual;
  procedure V4; virtual;
  procedure V5; virtual;
  procedure V6; virtual;
  procedure V7; virtual;
  procedure V8; virtual;
  procedure V9; virtual;
  procedure V10; virtual;
  procedure V11; virtual;
  procedure V12; virtual;
  procedure V13; virtual;
  procedure V14; virtual;
  procedure V15; virtual;
  procedure V16; virtual;
  procedure V17; virtual;
  procedure V18; virtual;
  procedure dep_0089DD90(P: PNode);
  function dep_0089DED4: PNode;
  function dep_0089DF38(P: PNode): Integer;
  procedure dep_0089DE54(I: Integer);
  procedure dep_0085BD04(P: PNode; X, Y: Word);
end;
TMap = class(TObject)
  F4: Integer;
  F8: Integer;
  Pad0: array[0..7] of Byte;
  F14: Word;
  Pad1: array[0..1] of Byte;
  F18: Integer;
  F1C: Integer;
  Pad2: array[0..$50-$20-1] of Byte;
  F50: Boolean;
  function dep_007D94A0: PGrid;
  function dep_007D94A4: PVis;
  function dep_007D95A0: Integer;
  function dep_007D958C: Integer;
  procedure dep_007D94A8;
end;
TPass = class(TObject)
  function dep_0084A958(A, B: Integer): Boolean;
end;
TK = class(TObject)
  F4: TMap;
  F8: TPass;
  FC: Integer;
  F10: Integer;
  F14: Integer;
  F18: Integer;
  F1C: Integer;
  F20: array of TPt;
  F24: Integer;
  F28: Integer;
  FH: array[1..2] of THeap;
  F34: array of TPt;
  procedure dep_0085C838(A, B, C, D: Integer);
  procedure dep_0085C814(var N: Integer);
  function sub_0085DDF0: Boolean;
end;
implementation
procedure THeap.V0; begin end; procedure THeap.V1; begin end; procedure THeap.V2; begin end; procedure THeap.V3; begin end;
procedure THeap.V4; begin end; procedure THeap.V5; begin end; procedure THeap.V6; begin end; procedure THeap.V7; begin end;
procedure THeap.V8; begin end; procedure THeap.V9; begin end; procedure THeap.V10; begin end; procedure THeap.V11; begin end;
procedure THeap.V12; begin end; procedure THeap.V13; begin end; procedure THeap.V14; begin end; procedure THeap.V15; begin end;
procedure THeap.V16; begin end; procedure THeap.V17; begin end; procedure THeap.V18; begin end;
procedure THeap.dep_0089DD90(P: PNode); begin end;
function THeap.dep_0089DED4: PNode; begin Result := nil; end;
function THeap.dep_0089DF38(P: PNode): Integer; begin Result := 0; end;
procedure THeap.dep_0089DE54(I: Integer); begin end;
procedure THeap.dep_0085BD04(P: PNode; X, Y: Word); begin end;
function TMap.dep_007D94A0: PGrid; begin Result := nil; end;
function TMap.dep_007D94A4: PVis; begin Result := nil; end;
function TMap.dep_007D95A0: Integer; begin Result := 0; end;
function TMap.dep_007D958C: Integer; begin Result := 0; end;
procedure TMap.dep_007D94A8; begin end;
function TPass.dep_0084A958(A, B: Integer): Boolean; begin Result := False; end;
procedure TK.dep_0085C838(A, B, C, D: Integer); begin end;
procedure TK.dep_0085C814(var N: Integer); begin end;
function TK.sub_0085DDF0: Boolean;
label L1, L2, L3, L4;
var
  
  L8, LC, L10, L14, L18, L1C, L20, L24, L28, L2C, L30, L34: Integer;
  TX, TY: array[1..2] of Integer;
  R1, R2: array[1..2] of Integer;
  
  L56, L58, L5A, L5C, L5E, L60, L62: Word;
  Cnt: array[1..2] of Integer;
  GridR: record P: PGrid; end;
  VisR: record P: PVis; end;
  Cur: TNode;
  CS: Word;
  X0, Y0, PX, Dir, K: Integer;
begin
  while False and ((@Self = nil) or (@L30 = nil) or (@L34 = nil)) do ;
  if False then goto L1;
  if False then goto L2;
  if False then goto L3;
  if False then goto L4;
  if F4.F50 then begin
    L1:
    L30 := F4.F4;
    L34 := F4.F8;
    dep_0085C838(0, 0, L34, L30);
    L4:
    F4.F50 := False;
  end;
  L2:
  CS := F4.F14;
  L3:
  GridR.P := F4.dep_007D94A0;
  VisR.P := F4.dep_007D94A4;
  L5C := F4.dep_007D95A0 + 1;
  L5E := F4.dep_007D958C + 1;
  L60 := L5C - 1;
  L62 := L5E - 1;
  L2C := F4.F1C;
  FH[1].V18;
  FH[2].V18;
  X0 := F14 div CS;
  Y0 := F10 div CS;
  L8 := F1C div CS;
  LC := F18 div CS;
  if (X0 < 0) or (X0 >= L5C) or (Y0 < 0) or (Y0 >= L5E) then
    Result := False
  else if (X0 = L8) and (Y0 = LC) then
    Result := False
  else if (F4 <> nil) and (F8 <> nil) then begin
  if not F8.dep_0084A958(F18, F1C) then
    Result := False
  else begin
  FC := 0;
  L58 := F10 mod CS;
  L5A := F14 mod CS;
  Cnt[1] := 0;
  Cnt[2] := 0;
  TX[1] := L8;
  TY[1] := LC;
  TX[2] := X0;
  TY[2] := Y0;
  with GridR.P^[X0][Y0] do F4 := 0;
  VisR.P^[X0 div L2C][Y0 div L2C].B := True;
  FH[1].dep_0089DD90(@GridR.P^[X0][Y0]);
  FH[2].dep_0089DD90(@GridR.P^[L8][LC]);
  Dir := 1;
  repeat
    Cur := FH[Dir].dep_0089DED4^;
    PX := Cur.X;
    L14 := Cur.Y;
    L1C := PX + 1;
    L24 := L14 + 1;
    L20 := PX - 1;
    L28 := L14 - 1;
    Cnt[Dir] := Cur.F4;
    PX := PX; PX := PX; PX := PX; PX := PX; PX := PX; PX := PX; PX := PX; PX := PX; PX := PX; PX := PX; PX := PX; PX := PX; PX := PX; PX := PX; PX := PX; PX := PX; PX := PX; PX := PX; PX := PX; PX := PX;

    PX := PX; PX := PX; PX := PX; PX := PX; PX := PX; PX := PX; PX := PX; PX := PX; PX := PX; PX := PX; PX := PX; PX := PX; PX := PX; PX := PX; PX := PX; PX := PX; PX := PX; PX := PX; PX := PX; PX := PX;


    Dir := Dir; Dir := Dir; Dir := Dir; Dir := Dir; Dir := Dir; Dir := Dir; Dir := Dir; Dir := Dir; Dir := Dir; Dir := Dir; Dir := Dir; Dir := Dir; Dir := Dir; Dir := Dir; Dir := Dir; Dir := Dir; Dir := Dir; Dir := Dir; Dir := Dir; Dir := Dir;
    Dir := Dir; Dir := Dir; Dir := Dir; Dir := Dir; Dir := Dir; Dir := Dir; Dir := Dir; Dir := Dir; Dir := Dir; Dir := Dir; Dir := Dir; Dir := Dir; Dir := Dir; Dir := Dir; Dir := Dir; Dir := Dir; Dir := Dir; Dir := Dir; Dir := Dir; Dir := Dir; Dir := Dir; Dir := Dir; Dir := Dir; Dir := Dir; Dir := Dir;



    if (L60 >= L1C) and (L62 >= L24) and F8.dep_0084A958(CS * L24 + L58, CS * L1C + L5A) then
      case Dir of
        2: if (GridR.P^[L1C][L24].F8 div 2 = 0) and (FH[Dir].dep_0089DF38(@GridR.P^[L1C][L24]) = -1) then FH[Dir].dep_0089DD90(@GridR.P^[L1C][L24]);
        1: if GridR.P^[L1C][L24].F4 > GridR.P^[PX][L14].F4 then begin
             L56 := Cnt[Dir] + 1;
             with GridR.P^[L1C][L24] do begin
               if L56 < F4 then begin
               F4 := L56;
               VisR.P^[L1C div L2C][L24 div L2C].B := True;
               F9 := 5;
               end;
             end;
             if (GridR.P^[L1C][L24].F8 mod 2 = 0) and (FH[Dir].dep_0089DF38(@GridR.P^[L1C][L24]) = -1) then FH[Dir].dep_0085BD04(@GridR.P^[L1C][L24], TX[Dir], TY[Dir]);
           end;
      end;
    if (L20 >= 0) and (L62 >= L24) and F8.dep_0084A958(CS * L24 + L58, CS * L20 + L5A) then
      case Dir of
        2: if (GridR.P^[L20][L24].F8 div 2 = 0) and (FH[Dir].dep_0089DF38(@GridR.P^[L20][L24]) = -1) then FH[Dir].dep_0089DD90(@GridR.P^[L20][L24]);
        1: if GridR.P^[L20][L24].F4 > GridR.P^[PX][L14].F4 then begin
             L56 := Cnt[Dir] + 1;
             with GridR.P^[L20][L24] do begin
               if L56 < F4 then begin
               F4 := L56;
               VisR.P^[L20 div L2C][L24 div L2C].B := True;
               F9 := 4;
               end;
             end;
             if (GridR.P^[L20][L24].F8 mod 2 = 0) and (FH[Dir].dep_0089DF38(@GridR.P^[L20][L24]) = -1) then FH[Dir].dep_0085BD04(@GridR.P^[L20][L24], TX[Dir], TY[Dir]);
           end;
      end;
    if (L60 >= L1C) and (L28 >= 0) and F8.dep_0084A958(CS * L28 + L58, CS * L1C + L5A) then
      case Dir of
        2: if (GridR.P^[L1C][L28].F8 div 2 = 0) and (FH[Dir].dep_0089DF38(@GridR.P^[L1C][L28]) = -1) then FH[Dir].dep_0089DD90(@GridR.P^[L1C][L28]);
        1: if GridR.P^[L1C][L28].F4 > GridR.P^[PX][L14].F4 then begin
             L56 := Cnt[Dir] + 1;
             with GridR.P^[L1C][L28] do begin
               if L56 < F4 then begin
               F4 := L56;
               VisR.P^[L1C div L2C][L28 div L2C].B := True;
               F9 := 6;
               end;
             end;
             if (GridR.P^[L1C][L28].F8 mod 2 = 0) and (FH[Dir].dep_0089DF38(@GridR.P^[L1C][L28]) = -1) then FH[Dir].dep_0085BD04(@GridR.P^[L1C][L28], TX[Dir], TY[Dir]);
           end;
      end;
    if (L20 >= 0) and (L28 >= 0) and F8.dep_0084A958(CS * L28 + L58, CS * L20 + L5A) then
      case Dir of
        2: if (GridR.P^[L20][L28].F8 div 2 = 0) and (FH[Dir].dep_0089DF38(@GridR.P^[L20][L28]) = -1) then FH[Dir].dep_0089DD90(@GridR.P^[L20][L28]);
        1: if GridR.P^[L20][L28].F4 > GridR.P^[PX][L14].F4 then begin
             L56 := Cnt[Dir] + 1;
             with GridR.P^[L20][L28] do begin
               if L56 < F4 then begin
               F4 := L56;
               VisR.P^[L20 div L2C][L28 div L2C].B := True;
               F9 := 7;
               end;
             end;
             if (GridR.P^[L20][L28].F8 mod 2 = 0) and (FH[Dir].dep_0089DF38(@GridR.P^[L20][L28]) = -1) then FH[Dir].dep_0085BD04(@GridR.P^[L20][L28], TX[Dir], TY[Dir]);
           end;
      end;
    if (L60 >= L1C) and F8.dep_0084A958(CS * L14 + L58, CS * L1C + L5A) then
      case Dir of
        2: if (GridR.P^[L1C][L14].F8 div 2 = 0) and (FH[Dir].dep_0089DF38(@GridR.P^[L1C][L14]) = -1) then FH[Dir].dep_0089DD90(@GridR.P^[L1C][L14]);
        1: if GridR.P^[L1C][L14].F4 > GridR.P^[PX][L14].F4 then begin
             L56 := Cnt[Dir] + 1;
             with GridR.P^[L1C][L14] do begin
               if L56 < F4 then begin
               F4 := L56;
               VisR.P^[L1C div L2C][L14 div L2C].B := True;
               F9 := 2;
               end;
             end;
             if (GridR.P^[L1C][L14].F8 mod 2 = 0) and (FH[Dir].dep_0089DF38(@GridR.P^[L1C][L14]) = -1) then FH[Dir].dep_0085BD04(@GridR.P^[L1C][L14], TX[Dir], TY[Dir]);
           end;
      end;
    if (L20 >= 0) and F8.dep_0084A958(CS * L14 + L58, CS * L20 + L5A) then
      case Dir of
        2: if (GridR.P^[L20][L14].F8 div 2 = 0) and (FH[Dir].dep_0089DF38(@GridR.P^[L20][L14]) = -1) then FH[Dir].dep_0089DD90(@GridR.P^[L20][L14]);
        1: if GridR.P^[L20][L14].F4 > GridR.P^[PX][L14].F4 then begin
             L56 := Cnt[Dir] + 1;
             with GridR.P^[L20][L14] do begin
               F4 := L56;
               VisR.P^[L20 div L2C][L14 div L2C].B := True;
               F9 := 0;
             end;
             if (GridR.P^[L20][L14].F8 mod 2 = 0) and (FH[Dir].dep_0089DF38(@GridR.P^[L20][L14]) = -1) then FH[Dir].dep_0085BD04(@GridR.P^[L20][L14], TX[Dir], TY[Dir]);
           end;
      end;
    if (L62 >= L24) and F8.dep_0084A958(CS * L24 + L58, CS * PX + L5A) then
      case Dir of
        2: if (GridR.P^[PX][L24].F8 div 2 = 0) and (FH[Dir].dep_0089DF38(@GridR.P^[PX][L24]) = -1) then FH[Dir].dep_0089DD90(@GridR.P^[PX][L24]);
        1: if GridR.P^[PX][L24].F4 > GridR.P^[PX][L14].F4 then begin
             L56 := Cnt[Dir] + 1;
             with GridR.P^[PX][L24] do begin
               F4 := L56;
               VisR.P^[PX div L2C][L24 div L2C].B := True;
               F9 := 1;
             end;
             if (GridR.P^[PX][L24].F8 mod 2 = 0) and (FH[Dir].dep_0089DF38(@GridR.P^[PX][L24]) = -1) then FH[Dir].dep_0085BD04(@GridR.P^[PX][L24], TX[Dir], TY[Dir]);
           end;
      end;
    if (L28 >= 0) and F8.dep_0084A958(CS * L28 + L58, CS * PX + L5A) then
      case Dir of
        2: if (GridR.P^[PX][L28].F8 div 2 = 0) and (FH[Dir].dep_0089DF38(@GridR.P^[PX][L28]) = -1) then FH[Dir].dep_0089DD90(@GridR.P^[PX][L28]);
        1: if GridR.P^[PX][L28].F4 > GridR.P^[PX][L14].F4 then begin
             L56 := Cnt[Dir] + 1;
             with GridR.P^[PX][L28] do begin
               F4 := L56;
               VisR.P^[PX div L2C][L28 div L2C].B := True;
               F9 := 3;
             end;
             if (GridR.P^[PX][L28].F8 mod 2 = 0) and (FH[Dir].dep_0089DF38(@GridR.P^[PX][L28]) = -1) then FH[Dir].dep_0085BD04(@GridR.P^[PX][L28], TX[Dir], TY[Dir]);
           end;
      end;
    Inc(GridR.P^[PX][L14].F8, Dir);
    VisR.P^[PX div L2C][L14 div L2C].B := True;
    FH[Dir].dep_0089DE54(FH[Dir].dep_0089DF38(@GridR.P^[PX][L14]));
    Inc(Cnt[Dir]);
    Dir := 3 - Dir;
  until (GridR.P^[TX[1]][TY[1]].F4 = Cnt[1]) or (Cnt[Dir] > F4.F18) or (FH[Dir].FC = 0);
  if GridR.P^[F1C div CS][F18 div CS].F4 = Cnt[1] then begin
  Inc(Cnt[1]);
  SetLength(F34, Cnt[1] + 3);
  SetLength(F20, Cnt[1] + 3);
  F20[Cnt[1] - 1].A := F18 div CS;
  F20[Cnt[1] - 1].B := F1C div CS;
  K := Cnt[1] - 1;
  PX := Cnt[1] - 1;
  while K > 0 do begin
    if (F20[PX].A - 1 >= 0) and (K > GridR.P^[F20[PX].B][F20[PX].A - 1].F4) and (GridR.P^[F20[PX].B][F20[PX].A - 1].F4 >= 0) then begin
      K := GridR.P^[F20[PX].B][F20[PX].A - 1].F4;
      F20[PX - 1].A := F20[PX].A - 1;
      F20[PX - 1].B := F20[PX].B;
    end;
    if (F20[PX].A + 1 < L5E) and (K > GridR.P^[F20[PX].B][F20[PX].A + 1].F4) and (GridR.P^[F20[PX].B][F20[PX].A + 1].F4 >= 0) then begin
      K := GridR.P^[F20[PX].B][F20[PX].A + 1].F4;
      F20[PX - 1].A := F20[PX].A + 1;
      F20[PX - 1].B := F20[PX].B;
    end;
    if (F20[PX].B - 1 >= 0) and (K > GridR.P^[F20[PX].B - 1][F20[PX].A].F4) and (GridR.P^[F20[PX].B - 1][F20[PX].A].F4 >= 0) then begin
      K := GridR.P^[F20[PX].B - 1][F20[PX].A].F4;
      F20[PX - 1].A := F20[PX].A;
      F20[PX - 1].B := F20[PX].B - 1;
    end;
    if (F20[PX].B + 1 < L5C) and (K > GridR.P^[F20[PX].B + 1][F20[PX].A].F4) and (GridR.P^[F20[PX].B + 1][F20[PX].A].F4 >= 0) then begin
      K := GridR.P^[F20[PX].B + 1][F20[PX].A].F4;
      F20[PX - 1].A := F20[PX].A;
      F20[PX - 1].B := F20[PX].B + 1;
    end;
    if (F20[PX].A - 1 >= 0) and (F20[PX].B - 1 >= 0) and (K > GridR.P^[F20[PX].B - 1][F20[PX].A - 1].F4) and (GridR.P^[F20[PX].B - 1][F20[PX].A - 1].F4 >= 0) then begin
      K := GridR.P^[F20[PX].B - 1][F20[PX].A - 1].F4;
      F20[PX - 1].A := F20[PX].A - 1;
      F20[PX - 1].B := F20[PX].B - 1;
    end;
    if (F34[PX].A + 1 < L5E) and (F20[PX].B - 1 >= 0) and (K > GridR.P^[F20[PX].B - 1][F20[PX].A + 1].F4) and (GridR.P^[F20[PX].B - 1][F20[PX].A + 1].F4 >= 0) then begin
      K := GridR.P^[F20[PX].B - 1][F20[PX].A + 1].F4;
      F20[PX - 1].A := F20[PX].A + 1;
      F20[PX - 1].B := F20[PX].B - 1;
    end;
    if (F20[PX].A - 1 >= 0) and (F20[PX].B + 1 < L5C) and (K > GridR.P^[F20[PX].B + 1][F20[PX].A - 1].F4) and (GridR.P^[F20[PX].B + 1][F20[PX].A - 1].F4 >= 0) then begin
      K := GridR.P^[F20[PX].B + 1][F20[PX].A - 1].F4;
      F20[PX - 1].A := F20[PX].A - 1;
      F20[PX - 1].B := F20[PX].B + 1;
    end;
    if (F20[PX].A + 1 < L5E) and (F20[PX].B + 1 < L5C) and (K > GridR.P^[F20[PX].B + 1][F20[PX].A + 1].F4) and (GridR.P^[F20[PX].B + 1][F20[PX].A + 1].F4 >= 0) then begin
      K := GridR.P^[F20[PX].B + 1][F20[PX].A + 1].F4;
      F20[PX - 1].A := F20[PX].A + 1;
      F20[PX - 1].B := F20[PX].B + 1;
    end;
    Dec(PX);
  end;
  L10 := PX;
  repeat
  for K := 0 to Cnt[1] - L10 do F20[K] := F20[L10 + K];
  until True;
  Cnt[1] := Cnt[1] - L10;
  dep_0085C814(Cnt[1]);
  repeat
  for PX := Cnt[1] - 1 downto 0 do begin
    F34[PX].A := F20[PX].A * CS + L58;
    F34[PX].B := F20[PX].B * CS + L5A;
  end;
  until True;
  FC := Cnt[1];
  F4.dep_007D94A8;
  Result := True;
  end else begin
    F4.dep_007D94A8;
    Result := False;
  end;
  end;
  end else Result := False;
  if False then begin L18 := 0; R1[1] := 0; R2[1] := 0; end;
end;
end.
