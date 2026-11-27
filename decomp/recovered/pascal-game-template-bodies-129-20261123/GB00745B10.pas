unit GB00745B10;
{$G+}
interface
uses GC00745B10;
type
TV3 = record X, Y, Z: Single; end;
TW = class(TObject)
  Pad0: array[0..$10-5] of Byte;
  F10: Integer;
  Pad1: array[0..$2C-$14-1] of Byte;
  F2C: string;
  F30: Boolean;
  Pad2: array[0..2] of Byte;
  F34: Single;
  Pad3: array[0..$40-$38-1] of Byte;
  F40: TW;
  F44: TW;
end;
TCE = class(TObject)
  Pad0: array[0..$3C-5] of Byte;
  F3C: TObject;
end;
TL8 = class(TObject)
  Pad0: array[0..$54-5] of Byte;
  F54: TV3;
end;
TL1C = class(TObject)
  function dep_00425DDC: Integer;
  function dep_00749CEC(I: Integer): TCE;
  function dep_00749EC4(W: TW): TL8;
end;
TF34 = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: Integer;
  Pad1: array[0..$1C-$10-1] of Byte;
  F1C: TL1C;
  function dep_0074A008(I: Integer): TW;
end;
TF30 = class(TObject)
  function dep_0074A508(const S: string): TW;
end;
TOb = class(TObject)
  function dep_00890D28: TV3;
end;
TL3C = class(TObject)
  Pad0: array[0..$44-5] of Byte;
  F44: TOb;
  function dep_007C7D48: string;
  function dep_004CA360: TQ;
  procedure dep_004CA3D4(const Q: TQ);
  procedure dep_007CC578(var V: TV3);
end;
TIt8 = class(TObject)
  Pad0: array[0..$10-5] of Byte;
  F10: Integer;
end;
TIt = class(TObject)
  Pad0: array[0..$8-5] of Byte;
  F8: TIt8;
  function dep_0078EDEC: Integer;
  function dep_0078E3E8(I: Integer): TL3C;
end;
TX = class(TObject)
  Pad00: array[0..3] of Byte;
  F8: TV3;
  F14: TV3;
  F20: string;
  F24: string;
  Pad0: array[0..7] of Byte;
  F30: TF30;
  F34: TF34;
  Pad1: array[0..$40-$38-1] of Byte;
  F40: TW;
  Pad2: array[0..3] of Byte;
  F48: TW;
  F4C: TW;
  F50: TW;
  F54: Boolean;
  Pad3: array[0..2] of Byte;
  F58: Integer;
  Pad4: array[0..$68-$5C-1] of Byte;
  F68: Boolean;
  F69: Boolean;
  F6A: Boolean;
  Pad5: Byte;
  F6C: Single;
  F70: Boolean;
  Pad6: array[0..2] of Byte;
  F74: Single;
  F78: Boolean;
  function dep_00745560(I: Integer): TIt;
  function dep_00745AF4(const V: TV3): TV3;
  function dep_00745268: TW;
  function dep_00745584(W: TW): TL3C;
  function dep_00745378(B: Boolean): Boolean;
  function dep_007455CC(It: TIt; A, B: Integer; const V: TV3): Pointer;
  procedure dep_00745A98(var P: TCE; B: Boolean);
  procedure dep_00745AE0;
  function dep_00745340: Boolean;
  procedure dep_00745654(It: TIt; A, B: Integer; const V: TV3; const Q: TQ);
  procedure dep_00748254(A, B: TCE);
  function sub_00745B10(P1: Boolean; A1, A2: Single): TL8;
end;
function dep_004A2504(const A, B: TV3): TV3;
function dep_004A2338(const A, B: TV3): TV3;
function dep_004A31FC(const V: TV3): Single;
function dep_004A3308(const V: TV3): TV3;
procedure dep_004A2188(var V: TV3; X, Y, Z: Single);
procedure dep_004A328C(var V: TV3);
function dep_004A368C(const V: TV3; S: Single): TV3;
procedure dep_004A21B4(var A: TV3; const B: TV3);
procedure dep_004A23F8(var A: TV3; const B: TV3);
procedure dep_004A225C(var Q: TQ; A, B, C, D: Single);
procedure dep_004A227C(var Q: TQ; const V: TV3; A: Single);
procedure dep_004A3AC4(var Q: TQ; const A: TQ; S: Single);
procedure dep_004A21A0(var V: TV3; const Q: TQ);
procedure dep_004A35D4(var V: TV3; S: Single);
function dep_00439FBC(X: Extended): Integer;
function dep_004A6B7C(A, B: Single): Single;
var
  dep_008FC428: ^Single;

implementation
function TL1C.dep_00425DDC: Integer; begin Result := 0; end;
function TL1C.dep_00749CEC(I: Integer): TCE; begin Result := nil; end;
function TL1C.dep_00749EC4(W: TW): TL8; begin Result := nil; end;
function TF34.dep_0074A008(I: Integer): TW; begin Result := nil; end;
function TF30.dep_0074A508(const S: string): TW; begin Result := nil; end;
function TOb.dep_00890D28: TV3; begin end;
function TL3C.dep_007C7D48: string; begin end;
function TL3C.dep_004CA360: TQ; begin end;
procedure TL3C.dep_004CA3D4(const Q: TQ); begin end;
procedure TL3C.dep_007CC578(var V: TV3); begin end;
function TIt.dep_0078EDEC: Integer; begin Result := 0; end;
function TIt.dep_0078E3E8(I: Integer): TL3C; begin Result := nil; end;
function TX.dep_00745560(I: Integer): TIt; begin Result := nil; end;
function TX.dep_00745AF4(const V: TV3): TV3; begin end;
function TX.dep_00745268: TW; begin Result := nil; end;
function TX.dep_00745584(W: TW): TL3C; begin Result := nil; end;
function TX.dep_00745378(B: Boolean): Boolean; begin Result := False; end;
function TX.dep_007455CC(It: TIt; A, B: Integer; const V: TV3): Pointer; begin Result := nil; end;
procedure TX.dep_00745A98(var P: TCE; B: Boolean); begin end;
procedure TX.dep_00745AE0; begin end;
function TX.dep_00745340: Boolean; begin Result := False; end;
procedure TX.dep_00745654(It: TIt; A, B: Integer; const V: TV3; const Q: TQ); begin end;
procedure TX.dep_00748254(A, B: TCE); begin end;
function dep_004A2504(const A, B: TV3): TV3; begin end;
function dep_004A2338(const A, B: TV3): TV3; begin end;
function dep_004A31FC(const V: TV3): Single; begin Result := 0; end;
function dep_004A3308(const V: TV3): TV3; begin end;
procedure dep_004A2188(var V: TV3; X, Y, Z: Single); begin end;
procedure dep_004A328C(var V: TV3); begin end;
function dep_004A368C(const V: TV3; S: Single): TV3; begin end;
procedure dep_004A21B4(var A: TV3; const B: TV3); begin end;
procedure dep_004A23F8(var A: TV3; const B: TV3); begin end;
procedure dep_004A225C(var Q: TQ; A, B, C, D: Single); begin end;
procedure dep_004A227C(var Q: TQ; const V: TV3; A: Single); begin end;
procedure dep_004A3AC4(var Q: TQ; const A: TQ; S: Single); begin end;
procedure dep_004A21A0(var V: TV3; const Q: TQ); begin end;
procedure dep_004A35D4(var V: TV3; S: Single); begin end;
function dep_00439FBC(X: Extended): Integer; begin Result := 0; end;
function dep_004A6B7C(A, B: Single): Single; begin Result := 0; end;

function TX.sub_00745B10(P1: Boolean; A1, A2: Single): TL8;
var
  P1A: Boolean absolute P1;
  LC: TW;
  L10: TCE;
  L14, L18: TCE;
  I, N20: Integer;
  D24, D28, D2C, D30, D34: Single;
  Flag35: Boolean;
  L3C: record P: TL3C; end;
  V54, V60, V6C, V78: TV3;
  Q88, Q98: TQ;
  It: TIt;
  W: TW;
  Z0: Integer;
  Z1: Integer;
  Z2: Integer;
begin
  Z0 := Z0;
  Z1 := Z1;
  Z2 := Z2;
  W := W;
  Result := nil;
  if F34 = nil then Exit;
  It := dep_00745560(F34.FC);
  if It = nil then Exit;
  F68 := False;
  Flag35 := False;
  LC := F30.dep_0074A508(F24);
  F30.dep_0074A508(F20);
  if not F54 then F40 := F48 else F40 := F50;
  if dep_004A31FC(dep_004A2504(dep_00745AF4(F14), dep_00745AF4(F8))) < dep_008FC428^ then ;
  dep_004A2188(V60, A1, 0, A2);
  V54 := V60;
  V6C := dep_004A2504(V60, F14);
  V6C.Y := 0;
  D24 := dep_004A31FC(V6C);
  if LC <> nil then D24 := D24 - LC.F34 / 2;
  if F40 <> nil then D24 := D24 - F40.F34 / 2;
  dep_004A328C(V6C);
  dep_004A225C(Q88, V6C.Z, V6C.Y, -V6C.X, 1);
  if P1 then
  begin
    N20 := dep_00439FBC(D24 / F4C.F34);
    D24 := N20 * F4C.F34;
    if LC <> nil then D24 := LC.F34 / 2 + D24;
    if F40 <> nil then D24 := F40.F34 / 2 + D24;
    if F70 and (LC <> nil) then
    begin
      L3C.P := dep_00745584(dep_00745268);
      if L3C.P <> nil then
      begin
        L3C.P.dep_007CC578(V6C);
        dep_004A227C(Q88, V6C, 0);
        dep_004A3AC4(Q88, L3C.P.dep_004CA360, Pi * F74 / 180);
        dep_004A21A0(V6C, Q88);
        dep_004A225C(Q88, V6C.Z, V6C.Y, -V6C.X, 0);
      end;
    end;
    if dep_004A31FC(F14) < 20000 then
    begin
      if not F69 then
      begin
        D24 := dep_00745268.F34 / 2 + F40.F34 / 2;
        N20 := 0;
      end;
      if F78 then
        dep_004A21B4(V60, dep_004A2338(F14, dep_004A368C(V6C, D24)));
    end;
    D24 := N20 * F4C.F34;
    if LC <> nil then D24 := LC.F34 / 2 + D24;
    if F40 <> nil then D24 := F40.F34 / 2 + D24;
  end;
  if not dep_00745378(False) then
  begin
    if (dep_004A31FC(F14) < 20000) and F78 then
    begin
      V60 := dep_004A2338(F14, dep_004A368C(V6C, D24));
      V54 := V60;
    end;
    if F40 = nil then Exit;
    Result := F34.F1C.dep_00749EC4(F40);
    if dep_007455CC(It, It.F8.F10, dep_00745268.F10, V60) = nil then Exit;
    V60 := It.dep_0078E3E8(It.dep_0078EDEC - 1).F44.dep_00890D28;
    Result.F54 := V60;
    F8 := F14;
    F14 := V60;
    F20 := F24;
    F24 := It.dep_0078E3E8(It.dep_0078EDEC - 1).dep_007C7D48;
    dep_00745268.F2C := It.dep_0078E3E8(It.dep_0078EDEC - 1).dep_007C7D48;
    with F34.F1C do
    begin
      dep_00749CEC(dep_00425DDC - 1).F3C := Self.F34;
      L10 := dep_00749CEC(dep_00425DDC - 1);
    end;
    dep_00745A98(L10, False);
    if F6A then
    begin
      Q98 := Q88;
      dep_004A3AC4(Q98, dep_008F4AB4, Pi * F6C / 180);
      if dep_00745584(dep_00745268) <> nil then
        dep_00745584(dep_00745268).dep_004CA3D4(Q98);
    end;
    Flag35 := True;
    dep_004A2188(V54, V60.X, 0, V60.Z);
    with F34.F1C do
      dep_00749CEC(dep_00425DDC - 1);
    F58 := 0;
    dep_00745AE0;
    F68 := True;
  end;
  if Flag35 then
  begin
    F30.dep_0074A508(F20);
    dep_004A35D4(V6C, -1);
  end;
  if not Flag35 and not P1 then Exit;
  if dep_00745340 then Exit;
  W := F30.dep_0074A508(F24);
  LC := F30.dep_0074A508(F20);
  if (LC = nil) or (W = nil) then Exit;
  V6C := dep_004A3308(dep_004A2504(F8, F14));
  V6C.Y := 0;
  dep_004A328C(V6C);
  D28 := dep_004A31FC(dep_004A2504(dep_00745AF4(F14), dep_00745AF4(F8)));
  D30 := W.F34 / 2;
  D24 := D28 - LC.F34 / 2 - W.F34 / 2;
  N20 := dep_00439FBC(D24 / F4C.F34);
  D2C := N20 * F4C.F34;
  D34 := D30 - (D2C - D24) * D30 / (D28 - D24);
  V78 := dep_004A2338(F14, dep_004A368C(V6C, D34));
  V78.Y := dep_004A6B7C(F14.Y, F8.Y);
  if not (Flag35 or P1) then Exit;
  if F78 then D24 := 0.5 * F4C.F34 else D24 := 0;
  for I := 0 to N20 - 1 do
  begin
    dep_004A21B4(V60, dep_004A2338(V78, dep_004A368C(V6C, D24)));
    if F78 then
      dep_004A23F8(V60, dep_004A368C(V6C, 0 * LC.F34 / 2))
    else
      dep_004A23F8(V60, dep_004A368C(V6C, F4C.F34 / 2));
    F34.F1C.dep_00749EC4(F4C);
    with F34.F1C do
      if I = 0 then
        L14 := dep_00749CEC(dep_00425DDC - 1)
      else if I = N20 - 1 then
        L18 := dep_00749CEC(dep_00425DDC - 1);
    dep_00745654(It, It.F8.F10, F4C.F10, V60, Q88);
    It.dep_0078E3E8(It.dep_0078EDEC - 1).dep_004CA3D4(Q88);
    F34.dep_0074A008(F34.F1C.dep_00425DDC - 1).F2C := It.dep_0078E3E8(It.dep_0078EDEC - 1).dep_007C7D48;
    with F34.F1C do
    begin
      dep_00749CEC(dep_00425DDC - 1).F3C := Self.F34;
      L10 := dep_00749CEC(dep_00425DDC - 1);
    end;
    dep_00745A98(L10, False);
    if (W <> nil) and not W.F30 and not dep_00745268.F30 then
    begin
      W.F44 := dep_00745268;
      dep_00745268.F40 := W;
    end;
    W := dep_00745268;
    D24 := D24 + F4C.F34;
  end;
  dep_00748254(L14, L18);
end;
end.
