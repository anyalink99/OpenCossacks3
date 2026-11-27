unit GB0086B35C;
interface
type
TVec4 = record X, Y, Z, W: Single; end;
TFnt = class
  procedure dep_0053ECF4(B: Byte);
  procedure dep_0053ECD8(B: Byte);
end;
T198 = class
  Pad0: array[0..$C8-5] of Byte;
  FC8: TFnt;
  Pad1: array[0..$D8-$CC-1] of Byte;
  FD8: TVec4;
  procedure dep_00541310(P1: TObject; const S: WideString; const Pos: TVec4);
end;
T194 = class
  procedure dep_0053C558(const S: string; var W, H: Integer; B: Byte);
  procedure dep_0053D3B8(P1: TObject; const S: string; K: Byte; Z: Boolean; const C: TVec4; B: Byte; const R1, R2, R3, R4: TVec4; const Pos: TVec4; PC, P8: Single);
end;
TX0086B35C = class
  Pad0: array[0..$A8-5] of Byte;
  FA8: Integer; FAC: Integer;
  Pad1: array[0..$D8-$B0-1] of Byte;
  FD8: Single;
  Pad2: array[0..$188-$DC-1] of Byte;
  F188: Byte; F189: Byte; Pad3: array[0..1] of Byte; F18C: Integer; F190: Integer; F194: T194; F198: T198;
  Pad4: array[0..$1C9-$19C-1] of Byte;
  F1C9: Byte; Pad5: array[0..1] of Byte;
  F1CC: TVec4; F1DC: TVec4; F1EC: TVec4; F1FC: TVec4;
  procedure sub_0086B35C(P1: TObject; C: TVec4; P20, P1C: Single; const S: WideString; P14, P10: Integer; PC, P8: Single);
end;
implementation
procedure TFnt.dep_0053ECF4(B: Byte); begin end;
procedure TFnt.dep_0053ECD8(B: Byte); begin end;
procedure T198.dep_00541310(P1: TObject; const S: WideString; const Pos: TVec4); begin end;
procedure T194.dep_0053C558(const S: string; var W, H: Integer; B: Byte); begin end;
procedure T194.dep_0053D3B8(P1: TObject; const S: string; K: Byte; Z: Boolean; const C: TVec4; B: Byte; const R1, R2, R3, R4: TVec4; const Pos: TVec4; PC, P8: Single); begin end;
procedure TX0086B35C.sub_0086B35C(P1: TObject; C: TVec4; P20, P1C: Single; const S: WideString; P14, P10: Integer; PC, P8: Single);
var W, H: Integer; Pos: TVec4;
begin
  if P14 < 0 then P14 := FA8;
  if P10 < 0 then P10 := FAC;
  C.W := C.W * FD8;
  if F198 <> nil then begin
    case F188 of
      0: begin F198.FC8.dep_0053ECF4(0); Pos.Y := F190 + P1C; end;
      1: begin F198.FC8.dep_0053ECF4(2); Pos.Y := P1C - F190 - P10; end;
    else
      F198.FC8.dep_0053ECF4(1); Pos.Y := F190 + P1C - P10 div 2;
    end;
    case F189 of
      0: begin F198.FC8.dep_0053ECD8(0); Pos.X := F18C + P20; end;
      1: begin F198.FC8.dep_0053ECD8(2); Pos.X := P20 - F18C + P14; end;
    else
      F198.FC8.dep_0053ECD8(1); Pos.X := F18C + P20 + P14 div 2;
    end;
    Pos.Z := 0;
    Pos.W := 0;
    F198.FD8 := C;
    F198.dep_00541310(TObject(Integer(P1) * 1), S, Pos);
  end
  else if F194 <> nil then begin
    F194.dep_0053C558(S, W, H, F1C9);
    case F188 of
      0: Pos.Y := F190 + P1C;
      1: Pos.Y := P1C - F190 - P10 + H;
    else
      Pos.Y := F190 + P1C - (P10 - H) div 2;
    end;
    case F189 of
      0: Pos.X := F18C + P20;
      1: Pos.X := P20 - F18C + P14;
    else
      Pos.X := F18C + P20 + P14 div 2;
    end;
    Pos.Z := 0;
    Pos.W := 0;
    if F189 = 2 then F194.dep_0053D3B8(P1, S, 2, False, C, F1C9, F1CC, F1DC, F1EC, F1FC, Pos, PC, P8)
    else if F189 = 1 then F194.dep_0053D3B8(P1, S, 1, False, C, F1C9, F1CC, F1DC, F1EC, F1FC, Pos, PC, P8)
    else F194.dep_0053D3B8(P1, S, 0, False, C, F1C9, F1CC, F1DC, F1EC, F1FC, Pos, PC, P8);
  end;
end;
end.
