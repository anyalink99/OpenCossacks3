unit GB0058D10C;
interface
type
TCol4 = array[0..3] of Single;
TCapSet = set of 0..31;
TF64 = object
  Pad0: array[0..$8C-1] of Byte;
  F8C: TCapSet;
  Pad1: array[0..$114-$90-1] of Byte;
  F114: Boolean;
  Pad2: array[0..$131-$115-1] of Byte;
  F131: Byte;
  F132: Byte;
  F133: Byte;
  Pad3: array[0..$150-$134-1] of Byte;
  F150: Integer;
  F154: Integer;
  procedure dep_0088EFE8(C: Byte);
  procedure dep_0088FAF8(B: Boolean);
  procedure dep_0088F0E0(C: Byte; B: Boolean);
  procedure dep_0088EF90(C: Byte);
  procedure dep_0088FB78(A, B: Byte);
  procedure dep_0088FC8C(A, B: Integer);
end;
PF64 = ^TF64;
TP1 = class(TObject)
  Pad0: array[0..$64-5] of Byte;
  F64: PF64;
end;
TO1C = class(TObject)
  Pad0: array[0..$18-5] of Byte;
  F18: TCol4;
end;
TO18b = class(TObject)
  Pad0: array[0..$1C-5] of Byte;
  F1C: TO1C;
end;
TO18 = class(TObject)
  Pad0: array[0..$18-5] of Byte;
  F18: TO18b;
end;
TFD4 = class(TObject)
  Pad0: array[0..$18-5] of Byte;
  F18: TO18;
  procedure dep_004F00DC(P: TP1);
  procedure dep_004F025C(P: TP1);
end;
TFA0 = class(TObject)
  Pad0: array[0..$44-5] of Byte;
  F44: Integer;
  procedure dep_004EF810(P: TP1);
  procedure dep_004EFAFC(P: TP1);
end;
TFB4 = class(TObject)
  procedure dep_0058CAC8(P: TP1);
  procedure dep_0058C530(P: TP1);
  procedure dep_0058C864(P: TP1; S: Single);
end;
TFC4 = class(TObject)
  procedure dep_0058B4A8(P: TP1);
end;
TF4C = class(TObject)
  Pad0: array[0..$A4-5] of Byte;
  FA4: Single;
  FA8: Single;
end;
TF5C = class(TObject)
  Pad0: array[0..$4C-5] of Byte;
  F4C: TF4C;
end;
TFD0 = class(TObject)
  Pad0: array[0..$1C-5] of Byte;
  F1C: Single;
  F20: Single;
  F24: Single;
end;
TXSkyDome = class(TObject)
  Pad0: array[0..$5C-5] of Byte;
  F5C: TF5C;
  Pad1: array[0..$A0-$60-1] of Byte;
  FA0: TFA0;
  Pad2: array[0..$B0-$A4-1] of Byte;
  FB0: Boolean;
  Pad3: array[0..$B4-$B1-1] of Byte;
  FB4: TFB4;
  FB8: TFB4;
  Pad4: array[0..$C4-$BC-1] of Byte;
  FC4: TFC4;
  Pad5: array[0..$D0-$C8-1] of Byte;
  FD0: TFD0;
  FD4: TFD4;
  FD8: Single;
  FDC: Boolean;
  Pad6: array[0..$E0-$DD-1] of Byte;
  FE0: Single;
  FE4: Single;
  FE8: Single;
  procedure dep_0058D048(P: TP1);
  procedure sub_0058D10C(P1: TP1);
end;
procedure dep_004AFD74(M: Cardinal); stdcall;
procedure dep_004AFDCC; stdcall;
procedure dep_004AFD4C; stdcall;
procedure dep_004AFDBC; stdcall;
procedure dep_004AFDEC(X, Y, Z: Single); stdcall;
procedure dep_004AFBBC(N: Cardinal; P: Pointer); stdcall;
procedure dep_004AFCA4(P: Pointer); stdcall;
implementation
procedure TF64.dep_0088EFE8(C: Byte); begin end;
procedure TF64.dep_0088FAF8(B: Boolean); begin end;
procedure TF64.dep_0088F0E0(C: Byte; B: Boolean); begin end;
procedure TF64.dep_0088EF90(C: Byte); begin end;
procedure TF64.dep_0088FB78(A, B: Byte); begin end;
procedure TF64.dep_0088FC8C(A, B: Integer); begin end;
procedure TFD4.dep_004F00DC(P: TP1); begin end;
procedure TFD4.dep_004F025C(P: TP1); begin end;
procedure TFA0.dep_004EF810(P: TP1); begin end;
procedure TFA0.dep_004EFAFC(P: TP1); begin end;
procedure TFB4.dep_0058CAC8(P: TP1); begin end;
procedure TFB4.dep_0058C530(P: TP1); begin end;
procedure TFB4.dep_0058C864(P: TP1; S: Single); begin end;
procedure TFC4.dep_0058B4A8(P: TP1); begin end;
procedure TXSkyDome.dep_0058D048(P: TP1); begin end;
procedure dep_004AFD74(M: Cardinal); stdcall; begin end;
procedure dep_004AFDCC; stdcall; begin end;
procedure dep_004AFD4C; stdcall; begin end;
procedure dep_004AFDBC; stdcall; begin end;
procedure dep_004AFDEC(X, Y, Z: Single); stdcall; begin end;
procedure dep_004AFBBC(N: Cardinal; P: Pointer); stdcall; begin end;
procedure dep_004AFCA4(P: Pointer); stdcall; begin end;

procedure TXSkyDome.sub_0058D10C(P1: TP1);
var
  S: Single;
  L150, L154: Integer;
  B5: Boolean;
  B8, B9: Byte;
  BA, BB, BC, BD, BE, BF: Boolean;
  R10, R20: TCol4;
begin
  if not FB0 then Exit;
  if FA0.F44 <> 0 then begin
    if (FE0 <> 0) or (FE4 <> 0) and (FE8 <> 0) then begin
      dep_004AFD74($1701); dep_004AFDCC; dep_004AFD4C; dep_0058D048(P1); dep_004AFD74($1700);
    end;
    dep_004AFDCC;
    B5 := 5 in P1.F64^.F8C;
    BA := 23 in P1.F64^.F8C;
    BB := P1.F64^.F114;
    P1.F64^.dep_0088EFE8(5);
    P1.F64^.dep_0088EFE8(23);
    P1.F64^.dep_0088FAF8(False);
    S := (F5C.F4C.FA8 + F5C.F4C.FA4) * 0.9;
    dep_004AFDEC(S * FD0.F1C, S * FD0.F20, S * FD0.F24);
    FA0.dep_004EF810(P1);
    FB4.dep_0058CAC8(P1);
    FB8.dep_0058CAC8(P1);
    FA0.dep_004EFAFC(P1);
    FC4.dep_0058B4A8(P1);
    P1.F64^.dep_0088FAF8(BB);
    P1.F64^.dep_0088F0E0(23, BA);
    P1.F64^.dep_0088F0E0(5, B5);
    dep_004AFDBC;
    if (FE0 <> 0) or (FE4 <> 0) and (FE8 <> 0) then begin
      dep_004AFD74($1701); dep_004AFDBC; dep_004AFD74($1700);
    end;
  end else begin
    if (FE0 <> 0) or (FE4 <> 0) and (FE8 <> 0) then begin
      dep_004AFD74($1701); dep_004AFDCC; dep_004AFD4C; dep_0058D048(P1); dep_004AFD74($1700);
    end;
    dep_004AFDCC;
    BC := 8 in P1.F64^.F8C;
    B5 := 5 in P1.F64^.F8C;
    BD := 7 in P1.F64^.F8C;
    BE := 4 in P1.F64^.F8C;
    BA := 23 in P1.F64^.F8C;
    BB := P1.F64^.F114;
    P1.F64^.dep_0088EFE8(8);
    P1.F64^.dep_0088EFE8(5);
    P1.F64^.dep_0088EFE8(7);
    P1.F64^.dep_0088EFE8(4);
    P1.F64^.dep_0088EFE8(23);
    P1.F64^.dep_0088FAF8(False);
    S := (F5C.F4C.FA8 + F5C.F4C.FA4) * 0.9;
    dep_004AFDEC(S * FD0.F1C, S * FD0.F20, S * FD0.F24);
    FB4.dep_0058C530(P1);
    FB8.dep_0058C530(P1);
    FC4.dep_0058B4A8(P1);
    P1.F64^.dep_0088FAF8(BB);
    P1.F64^.dep_0088F0E0(23, BA);
    P1.F64^.dep_0088F0E0(4, BE);
    P1.F64^.dep_0088F0E0(7, BD);
    P1.F64^.dep_0088F0E0(5, B5);
    P1.F64^.dep_0088F0E0(8, BC);
    dep_004AFDBC;
    if (FE0 <> 0) or (FE4 <> 0) and (FE8 <> 0) then begin
      dep_004AFD74($1701); dep_004AFDBC; dep_004AFD74($1700);
    end;
  end;
  if not FDC then Exit;
  if FD4 <> nil then begin
    if (FE0 <> 0) or (FE4 <> 0) and (FE8 <> 0) then begin
      dep_004AFD74($1701); dep_004AFDCC; dep_004AFD4C; dep_0058D048(P1); dep_004AFD74($1700);
    end;
    dep_004AFDCC;
    B5 := 5 in P1.F64^.F8C;
    BA := 23 in P1.F64^.F8C;
    BB := P1.F64^.F114;
    BF := 2 in P1.F64^.F8C;
    B8 := P1.F64^.F131;
    B9 := P1.F64^.F133;
    L150 := P1.F64^.F150;
    L154 := P1.F64^.F154;
    dep_004AFBBC($B00, @R20);
    P1.F64^.dep_0088EFE8(5);
    P1.F64^.dep_0088EFE8(23);
    P1.F64^.dep_0088FAF8(False);
    S := (F5C.F4C.FA8 + F5C.F4C.FA4) * 0.9;
    dep_004AFDEC(S * FD0.F1C, S * FD0.F20, S * FD0.F24);
    FD4.dep_004F00DC(P1);
    P1.F64^.dep_0088EF90(2);
    P1.F64^.dep_0088FB78(6, 7);
    P1.F64^.dep_0088FC8C($408, $1602);
    R10 := FD4.F18.F18.F1C.F18;
    R10[3] := FD8;
    dep_004AFCA4(@R10);
    FB4.dep_0058CAC8(P1);
    FB8.dep_0058CAC8(P1);
    P1.F64^.dep_0088F0E0(2, BF);
    FD4.dep_004F025C(P1);
    FC4.dep_0058B4A8(P1);
    dep_004AFCA4(@R20);
    P1.F64^.dep_0088FC8C(L150, L154);
    P1.F64^.dep_0088F0E0(2, BF);
    P1.F64^.dep_0088FB78(B8, B9);
    P1.F64^.dep_0088FAF8(BB);
    P1.F64^.dep_0088F0E0(23, BA);
    P1.F64^.dep_0088F0E0(5, B5);
    dep_004AFDBC;
    if (FE0 <> 0) or (FE4 <> 0) and (FE8 <> 0) then begin
      dep_004AFD74($1701); dep_004AFDBC; dep_004AFD74($1700);
    end;
  end else if FA0.F44 <> 0 then begin
    if (FE0 <> 0) or (FE4 <> 0) and (FE8 <> 0) then begin
      dep_004AFD74($1701); dep_004AFDCC; dep_004AFD4C; dep_0058D048(P1); dep_004AFD74($1700);
    end;
    dep_004AFDCC;
    BC := 8 in P1.F64^.F8C;
    B5 := 5 in P1.F64^.F8C;
    BD := 7 in P1.F64^.F8C;
    BE := 4 in P1.F64^.F8C;
    BA := 23 in P1.F64^.F8C;
    BB := P1.F64^.F114;
    BF := 2 in P1.F64^.F8C;
    B8 := P1.F64^.F131;
    B9 := P1.F64^.F133;
    L150 := P1.F64^.F150;
    L154 := P1.F64^.F154;
    P1.F64^.dep_0088EFE8(8);
    P1.F64^.dep_0088EFE8(5);
    P1.F64^.dep_0088EFE8(7);
    P1.F64^.dep_0088EFE8(4);
    P1.F64^.dep_0088EFE8(23);
    P1.F64^.dep_0088FAF8(False);
    S := (F5C.F4C.FA8 + F5C.F4C.FA4) * 0.9;
    dep_004AFDEC(S * FD0.F1C, S * FD0.F20, S * FD0.F24);
    P1.F64^.dep_0088EF90(2);
    P1.F64^.dep_0088FB78(6, 7);
    P1.F64^.dep_0088FC8C($408, $1602);
    FB4.dep_0058C864(P1, FD8);
    FB8.dep_0058C864(P1, FD8);
    FC4.dep_0058B4A8(P1);
    P1.F64^.dep_0088FC8C(L150, L154);
    P1.F64^.dep_0088F0E0(2, BF);
    P1.F64^.dep_0088FB78(B8, B9);
    P1.F64^.dep_0088FAF8(BB);
    P1.F64^.dep_0088F0E0(23, BA);
    P1.F64^.dep_0088F0E0(4, BE);
    P1.F64^.dep_0088F0E0(7, BD);
    P1.F64^.dep_0088F0E0(5, B5);
    P1.F64^.dep_0088F0E0(8, BC);
    dep_004AFDBC;
    if (FE0 <> 0) or (FE4 <> 0) and (FE8 <> 0) then begin
      dep_004AFD74($1701); dep_004AFDBC; dep_004AFD74($1700);
    end;
  end;
end;

end.
