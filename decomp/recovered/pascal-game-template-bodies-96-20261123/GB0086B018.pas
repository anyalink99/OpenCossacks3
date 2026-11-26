unit GB0086B018;
interface
type
TVec4 = record X, Y, Z, W: Single; end;
TSR = record D: array[0..7] of Byte; end;
TT = class
  procedure dep_0053ECF4(B: Byte);
  procedure dep_0053ECD8(B: Byte);
end;
TF198 = class
  Pad: array[0..$C8-5] of Byte;
  FC8: TT;
  Pad2: array[0..$D8-$CC-1] of Byte;
  FD8: TVec4;
  procedure dep_00541270(const S: TSR; P: Pointer; const V: TVec4);
end;
TF194 = class
  procedure dep_0053C558(P: Pointer; var W: Integer; var H: Integer; B: Byte);
  procedure dep_0053D3B8(const S: TSR; P: Pointer; M: Integer; Z: Integer; const C: TVec4; B: Byte;
    const R1, R2, R3, R4: TVec4; const V: TVec4; A6, A7: Single);
end;
TX = class
  Pad: array[0..$A8-5] of Byte;
  FA8: Integer;
  FAC: Integer;
  Pad2: array[0..$D8-$B0-1] of Byte;
  FD8: Single;
  Pad3: array[0..$188-$DC-1] of Byte;
  F188: Byte;
  F189: Byte;
  Pad4: array[0..1] of Byte;
  F18C: Integer;
  F190: Integer;
  F194: TF194;
  F198: TF198;
  Pad5: array[0..$1C9-$19C-1] of Byte;
  F1C9: Byte;
  Pad6: array[0..1] of Byte;
  F1CC: TVec4;
  F1DC: TVec4;
  F1EC: TVec4;
  F1FC: TVec4;
  procedure sub_0086B018(const S: TSR; C: TVec4; P20, P1C: Single; P18: Pointer; P14, P10: Integer; PC, P8: Single);
end;
implementation
procedure TT.dep_0053ECF4(B: Byte); begin end;
procedure TT.dep_0053ECD8(B: Byte); begin end;
procedure TF198.dep_00541270(const S: TSR; P: Pointer; const V: TVec4); begin end;
procedure TF194.dep_0053C558(P: Pointer; var W: Integer; var H: Integer; B: Byte); begin end;
procedure TF194.dep_0053D3B8(const S: TSR; P: Pointer; M: Integer; Z: Integer; const C: TVec4; B: Byte;
    const R1, R2, R3, R4: TVec4; const V: TVec4; A6, A7: Single); begin end;
procedure TX.sub_0086B018(const S: TSR; C: TVec4; P20, P1C: Single; P18: Pointer; P14, P10: Integer; PC, P8: Single);
var W, H: Integer; V: TVec4; A: Byte;
begin
  if P14 < 0 then P14 := FA8;
  if P10 < 0 then P10 := FAC;
  C.W := C.W * FD8;
  if F198 <> nil then begin
    case F188 of
      0: begin F198.FC8.dep_0053ECF4(0); V.Y := F190 + P1C; end;
      1: begin F198.FC8.dep_0053ECF4(2); V.Y := (P1C - F190) - P10; end;
    else
      begin F198.FC8.dep_0053ECF4(1); V.Y := (F190 + P1C) - P10 div 2; end;
    end;
    case F189 of
      0: begin F198.FC8.dep_0053ECD8(0); V.X := F18C + P20; end;
      1: begin F198.FC8.dep_0053ECD8(2); V.X := (P20 - F18C) + P14; end;
    else
      begin F198.FC8.dep_0053ECD8(1); V.X := (F18C + P20) + P14 div 2; end;
    end;
    V.Z := 0;
    V.W := 0;
    F198.FD8 := C;
    F198.dep_00541270(S, P18, V);
  end else if F194 <> nil then begin
    F194.dep_0053C558(P18, W, H, F1C9);
    case F188 of
      0: V.Y := F190 + P1C;
      1: V.Y := ((P1C - F190) - P10) + H;
    else
      V.Y := (F190 + P1C) - (P10 - H) div 2;
    end;
    A := F189;
    case A of
      0: V.X := F18C + P20;
      1: V.X := (P20 - F18C) + P14;
    else
      V.X := (F18C + P20) + P14 div 2;
    end;
    V.Z := 0;
    V.W := 0;
    if A = 2 then F194.dep_0053D3B8(S, P18, 2, 0, C, F1C9, F1CC, F1DC, F1EC, F1FC, V, PC, P8)
    else if A = 1 then F194.dep_0053D3B8(S, P18, 1, 0, C, F1C9, F1CC, F1DC, F1EC, F1FC, V, PC, P8)
    else F194.dep_0053D3B8(S, P18, 0, 0, C, F1C9, F1CC, F1DC, F1EC, F1FC, V, PC, P8);
  end;
end;
end.
