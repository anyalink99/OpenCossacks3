unit GB008202A0;
interface
type
TBox = record Min, Max: array[0..2] of Single; end;
TCell = class;
TCellArr = array[0..1000000] of TCell;
PCellArr = ^TCellArr;
TL = class(TObject)
  Pad0: array[0..$8-5] of Byte;
  F8: PCellArr;
  FC: Integer;
  procedure dep_0089DE54(I: Integer);
  procedure dep_0089DD90(O: TObject);
end;
TCell = class(TL)
  Pad1: array[0..$20-$10-1] of Byte;
  F20: Integer;
  F24: Integer;
  Pad2: array[0..$2C-$28-1] of Byte;
  F2C: Integer;
  F30: Integer;
  procedure dep_00820B94(P: TObject; I: Integer);
end;
PPCellArr = ^TPCellArr;
TPCellArr = array[0..1000000] of PCellArr;
TEv = procedure(Sender: TObject; A, B, C, D: Integer) of object;
TG = class(TObject)
  Pad0: array[0..$A4-5] of Byte;
  FA4: Integer;
  FA8: Integer;
  Pad1: array[0..$B4-$AC-1] of Byte;
  FB4: Single;
  FB8: Single;
  FBC: PPCellArr;
  Pad2: array[0..$14D-$C0-1] of Byte;
  F14D: Byte;
  F14E: Byte;
  Pad3: array[0..$188-$14F-1] of Byte;
  F188: TEv;
end;
TFC = class(TObject)
  function dep_004CA480: Pointer;
end;
TP = class(TObject)
  F4: TG;
  F8: TL;
  FC: TFC;
  Pad0: array[0..$18-$10-1] of Byte;
  F18: Integer;
  F1C: Integer;
  F20: Integer;
  F24: Integer;
  F28: Boolean;
  procedure dep_0081F930(var B: TBox);
  procedure dep_00820058;
  procedure sub_008202A0;
end;
procedure dep_004C5438(var B: TBox; M: Pointer);
function dep_004A698C(S: Single): Integer;
implementation
procedure TL.dep_0089DE54(I: Integer); begin end;
procedure TL.dep_0089DD90(O: TObject); begin end;
procedure TCell.dep_00820B94(P: TObject; I: Integer); begin end;
function TFC.dep_004CA480: Pointer; begin Result := nil; end;
procedure TP.dep_0081F930(var B: TBox); begin end;
procedure TP.dep_00820058; begin end;
procedure dep_004C5438(var B: TBox; M: Pointer); begin end;
function dep_004A698C(S: Single): Integer; begin Result := 0; end;
procedure TP.sub_008202A0;
var X0, Y0, X1, Y1, OX0, OY0, OX1, OY1, Sum: Integer; HX, HY: Single; B: TBox;
  G: TG; O: TCell; I, X, Y: Integer;
begin
  dep_0081F930(B);
  dep_004C5438(B, FC.dep_004CA480);
  G := F4;
  if G.FBC = nil then Exit;
  HX := (G.FA4 div 2) * G.FB4 + (G.FA4 mod 2) * 0.5 * G.FB4;
  HY := (G.FA8 div 2) * G.FB8 + (G.FA8 mod 2) * 0.5 * G.FB8;
  X0 := dep_004A698C((B.Min[G.F14D] + HX) / G.FB4);
  Y0 := dep_004A698C((B.Min[G.F14E] + HY) / G.FB8);
  X1 := dep_004A698C((B.Max[G.F14D] + HX) / G.FB4);
  Y1 := dep_004A698C((B.Max[G.F14E] + HY) / G.FB8);
  if X0 < 0 then X0 := 0 else if G.FA4 <= X0 then X0 := G.FA4 - 1;
  if Y0 < 0 then Y0 := 0 else if G.FA8 <= Y0 then Y0 := G.FA8 - 1;
  if X1 < 0 then X1 := 0 else if G.FA4 <= X1 then X1 := G.FA4 - 1;
  if Y1 < 0 then Y1 := 0 else if G.FA8 <= Y1 then Y1 := G.FA8 - 1;
  if (X0 <> F18) or (Y0 <> F1C) or (X1 <> F20) or (Y1 <> F24) or (F8.FC = 0) then begin
    Sum := 0;
    for I := F8.FC - 1 downto 0 do begin
      O := F8.F8^[I];
      if (O.F20 < X0) or (O.F20 > X1) or (O.F24 < Y0) or (O.F24 > Y1) then begin
        Sum := Sum + O.F30;
        F8.dep_0089DE54(I);
        O.dep_00820B94(Self, 0);
      end;
    end;
    OX0 := F18;
    OY0 := F1C;
    OX1 := F20;
    OY1 := F24;
    F18 := X0;
    F1C := Y0;
    F20 := X1;
    F24 := Y1;
    for Y := Y0 to Y1 do
      for X := X0 to X1 do
        if (X < OX0) or (X > OX1) or (Y < OY0) or (Y > OY1) then begin
          O := F4.FBC^[X]^[Y];
          Sum := Sum + O.F30;
          F8.dep_0089DD90(O);
          O.dep_0089DD90(Self);
          if F28 then Inc(O.F2C);
        end;
    if (Sum > 0) and Assigned(F4.F188) then F4.F188(Self, OX0, OY0, OX1, OY1);
  end;
  if F28 then dep_00820058;
end;
end.
