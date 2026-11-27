unit GB007B3C28;
interface
type
TV3 = record X, Y, Z: Single; end;
PV3 = ^TV3;
TC44 = class(TObject) Pad: array[0..$1C-5] of Byte; F1C, F20, F24: Single; end;
TCell = class(TObject) Pad: array[0..$44-5] of Byte; F44: TC44;
  function dep_007CC1B8: TV3; end;
TGrid = class(TObject) Pad: array[0..$C-5] of Byte; FC, F10, F14, F18: Integer;
  function dep_007C126C(X, Y: Integer): TCell; end;
TGlob = class(TObject) Pad: array[0..$E0-5] of Byte; FE0: Double; end;
PGlob = ^TGlob;
TX = class(TObject)
  Pad: array[0..$14-5] of Byte; F14: TGrid; Pad2: array[0..$48-$18-1] of Byte; F48, F54: TV3;
  Pad3: array[0..$70-$60-1] of Byte; F70: TV3; Pad4: array[0..$110-$7C-1] of Byte; F110: Double;
  procedure dep_007B3A80;
  procedure sub_007B3C28;
end;
var dep_008FC414: PGlob; dep_008FC308: PV3;
procedure dep_004A2188(var R: TV3; X, Y, Z: Single);
function dep_004A3910(const A, B: TV3): Single;
function dep_004A27D0(const A, B: TV3; S, T: Single): TV3;
procedure dep_004A35D4(var V: TV3; S: Single);
procedure dep_004A23F8(var A: TV3; const B: TV3);
function dep_0050FD4C(const A: TV3; var B: TV3): Boolean;
procedure dep_004A328C(var V: TV3);
implementation
function TCell.dep_007CC1B8: TV3; begin end;
function TGrid.dep_007C126C(X, Y: Integer): TCell; begin Result := nil; end;
procedure TX.dep_007B3A80; begin end;
procedure dep_004A2188(var R: TV3; X, Y, Z: Single); begin end;
function dep_004A3910(const A, B: TV3): Single; begin Result := 0; end;
function dep_004A27D0(const A, B: TV3; S, T: Single): TV3; begin end;
procedure dep_004A35D4(var V: TV3; S: Single); begin end;
procedure dep_004A23F8(var A: TV3; const B: TV3); begin end;
function dep_0050FD4C(const A: TV3; var B: TV3): Boolean; begin Result := False; end;
procedure dep_004A328C(var V: TV3); begin end;
procedure TX.sub_007B3C28;
var J, N: Integer; BestD: Single; Unique: Boolean; Pts: array[1..3] of TV3; XS, YS: array[1..4] of Integer;
  W, H, I, K: Integer;
  procedure dep_007B3BA8(X, Y, DX, DY: Integer; var A, B: Integer);
  begin
    if F14 = nil then Exit;
  end;
begin
  if F14.FC <= 0 then Exit;
  if F110 = dep_008FC414^.FE0 then Exit;
  W := F14.F10;
  H := F14.F18;
  dep_004A2188(F48, 0, 0, 0);
  if H > 2 then begin
    dep_007B3BA8(1, 0, 1, 1, XS[1], YS[1]);
    dep_007B3BA8(H - 2, 0, -1, 1, XS[2], YS[2]);
    dep_007B3BA8(1, W - 1, 1, -1, XS[3], YS[3]);
    dep_007B3BA8(H - 2, W - 1, -1, -1, XS[4], YS[4]);
  end else begin
    dep_007B3BA8(0, 0, 1, 1, XS[1], YS[1]);
    dep_007B3BA8(H - 1, 0, -1, 1, XS[2], YS[2]);
    dep_007B3BA8(0, W - 1, 1, -1, XS[3], YS[3]);
    dep_007B3BA8(H - 1, W - 1, -1, -1, XS[4], YS[4]);
  end;
  N := 4;
  I := 1;
  while I <= N do begin
    Unique := True;
    for K := 1 to I - 1 do
      if (XS[I] = XS[K]) and (YS[I] = YS[K]) then Unique := False;
    if not Unique then begin
      for J := I to 3 do begin
        XS[J] := XS[J + 1];
        YS[J] := YS[J + 1];
      end;
      Dec(N);
      Dec(I);
    end;
    Inc(I);
    if I > N then Break;
  end;
  F48 := dep_008FC308^;
  for I := N downto 1 do
    if F14.dep_007C126C(XS[I], YS[I]) = nil then begin
      for J := I to N - 1 do begin
        XS[J] := XS[J + 1];
        YS[J] := YS[J + 1];
      end;
      Dec(N);
    end;
  if N = 3 then begin
    for I := 1 to 3 do
      dep_004A2188(Pts[I], F14.dep_007C126C(XS[I], YS[I]).F44.F1C, 0, F14.dep_007C126C(XS[I], YS[I]).F44.F24);
    BestD := 0;
    for I := 1 to 3 do
      if dep_004A3910(Pts[I], Pts[I mod 3 + 1]) > BestD then begin
        BestD := dep_004A3910(Pts[I], Pts[I mod 3 + 1]);
        F48 := dep_004A27D0(Pts[I], Pts[I mod 3 + 1], 0.5, 0.5);
      end;
  end else if N > 0 then begin
    for I := 1 to N do begin
      F48.X := F14.dep_007C126C(XS[I], YS[I]).F44.F1C + F48.X;
      F48.Z := F14.dep_007C126C(XS[I], YS[I]).F44.F24 + F48.Z;
    end;
    dep_004A35D4(F48, 1 / N);
  end else begin
    dep_007B3A80;
    F110 := dep_008FC414^.FE0;
    Exit;
  end;
  F54 := dep_008FC308^;
  for I := 1 to N do
    dep_004A23F8(F54, F14.dep_007C126C(XS[I], YS[I]).dep_007CC1B8);
  F54.Y := 0;
  if dep_0050FD4C(F54, dep_008FC308^) then F54 := F70
  else dep_004A328C(F54);
  F110 := dep_008FC414^.FE0;
end;
end.
