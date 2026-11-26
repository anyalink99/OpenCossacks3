unit GB007BEDC0;
interface
type
TV3 = record X, Y, Z: Single; end;
TQuad = array[0..3] of TV3;
PSingle = ^Single;
TInfo = record Pad0: array[0..$F] of Byte; F10: Integer; F14: Integer; F18: Integer; end;
PInfo = ^TInfo;
TG = class(TObject)
  Pad0: array[0..$14-5] of Byte;
  F14: PInfo;
  Pad1: array[0..$88-$18-1] of Byte;
  F88: Single;
  F8C: Single;
  Pad2: array[0..$A4-$90-1] of Byte;
  FA4: Boolean;
  Pad3: array[0..$168-$A5-1] of Byte;
  F168: Single;
  procedure dep_007B3C28;
  function dep_007BED44: Single;
  function sub_007BEDC0(B, C, D, E: TV3; P6: TG): Boolean;
end;
procedure dep_004A3A84(var V: TV3; const Axis; A: Single);
function dep_005103E0(const A, B: TV3): Single;
function dep_004A368C(const V: TV3; S: Single): TV3;
function dep_004A2338(const A, B: TV3): TV3;
function dep_004A27D0(const A, B: TV3; S, T: Single): TV3;
function dep_004A2504(const A, B: TV3): TV3;
function dep_00510088(const A, B: TQuad): Single;
function dep_0050EF78(const A, B, C, D: TV3; X, Z: Single): Integer;
function dep_004A5AD4(const P, A, B: TV3): Single;
var dep_008FC6BC: ^TV3; dep_008FC428: PSingle;
implementation
procedure TG.dep_007B3C28; begin end;
function TG.dep_007BED44: Single; begin Result := 0; end;
procedure dep_004A3A84(var V: TV3; const Axis; A: Single); begin end;
function dep_005103E0(const A, B: TV3): Single; begin Result := 0; end;
function dep_004A368C(const V: TV3; S: Single): TV3; begin end;
function dep_004A2338(const A, B: TV3): TV3; begin end;
function dep_004A27D0(const A, B: TV3; S, T: Single): TV3; begin end;
function dep_004A2504(const A, B: TV3): TV3; begin end;
function dep_00510088(const A, B: TQuad): Single; begin Result := 0; end;
function dep_0050EF78(const A, B, C, D: TV3; X, Z: Single): Integer; begin Result := 0; end;
function dep_004A5AD4(const P, A, B: TV3): Single; begin Result := 0; end;
function TG.sub_007BEDC0(B, C, D, E: TV3; P6: TG): Boolean;
var
  LC, L10, L14, L18, L1C, L20, L24: Single;
  I, J: Integer;
  QQ, RR: array[0..1] of TQuad;
  RD, Dif, Ctr, RE: TV3;
begin
  dep_007B3C28;
  P6.dep_007B3C28;
  RD := D;
  dep_004A3A84(RD, dep_008FC6BC^, Pi / 2);
  RE := E;
  dep_004A3A84(RE, dep_008FC6BC^, Pi / 2);
  if FA4 and P6.FA4 then
  begin
    L20 := dep_007BED44 * F168;
    L24 := P6.dep_007BED44 * P6.F168;
    if L20 + L24 > dep_005103E0(B, C) then Result := True else Result := False;
    Exit;
  end;
  if not FA4 and not P6.FA4 then
  begin
    with P6.F14^ do
    begin
      LC := F10 * P6.F88;
      L10 := F18 * P6.F8C;
    end;
    with F14^ do
    begin
      L14 := F10 * F88;
      L18 := F18 * F8C;
    end;
    QQ[1][0] := dep_004A2338(B, dep_004A368C(RD, L14 / 2));
    QQ[1][1] := dep_004A2338(QQ[1][0], dep_004A368C(D, -L18));
    QQ[1][2] := dep_004A2338(QQ[1][1], dep_004A368C(RD, -L14));
    QQ[1][3] := dep_004A2338(QQ[1][2], dep_004A368C(D, L18));
    Ctr := dep_004A27D0(QQ[1][0], QQ[1][2], 0.5, 0.5);
    for J := 0 to 3 do
    begin
      Dif := dep_004A2504(QQ[1][J], Ctr);
      RR[1][J] := dep_004A2338(Ctr, dep_004A368C(Dif, Self.F168));
    end;
    QQ[0][0] := dep_004A2338(C, dep_004A368C(RE, LC / 2));
    QQ[0][1] := dep_004A2338(QQ[0][0], dep_004A368C(E, -L10));
    QQ[0][2] := dep_004A2338(QQ[0][1], dep_004A368C(RE, -LC));
    QQ[0][3] := dep_004A2338(QQ[0][2], dep_004A368C(E, L10));
    Ctr := dep_004A27D0(QQ[0][0], QQ[0][2], 0.5, 0.5);
    for J := 0 to 3 do
    begin
      Dif := dep_004A2504(QQ[0][J], Ctr);
      RR[0][J] := dep_004A2338(Ctr, dep_004A368C(Dif, P6.F168));
    end;
    if dep_00510088(RR[1], RR[0]) < dep_008FC428^ then Result := True else Result := False;
    Exit;
  end
  else if FA4 then
  begin
    L20 := dep_007BED44 * F168;
    with P6.F14^ do
    begin
      LC := F10 * P6.F88;
      L10 := F18 * P6.F8C;
    end;
    QQ[1][0] := dep_004A2338(C, dep_004A368C(RE, LC / 2));
    QQ[1][1] := dep_004A2338(QQ[1][0], dep_004A368C(E, -L10));
    QQ[1][2] := dep_004A2338(QQ[1][1], dep_004A368C(RE, -LC));
    QQ[1][3] := dep_004A2338(QQ[1][2], dep_004A368C(E, L10));
    Ctr := dep_004A27D0(QQ[1][0], QQ[1][2], 0.5, 0.5);
    for I := 0 to 3 do
    begin
      Dif := dep_004A2504(QQ[1][I], Ctr);
      RR[1][I] := dep_004A2338(Ctr, dep_004A368C(Dif, P6.F168));
    end;
    Ctr := B;
  end
  else if P6.FA4 then
  begin
    L20 := P6.dep_007BED44 * P6.F168;
    with F14^ do
    begin
      L14 := F10 * F88;
      L18 := F18 * F8C;
    end;
    QQ[1][0] := dep_004A2338(B, dep_004A368C(RD, L14 / 2));
    QQ[1][1] := dep_004A2338(QQ[1][0], dep_004A368C(D, -L18));
    QQ[1][2] := dep_004A2338(QQ[1][1], dep_004A368C(RD, -L14));
    QQ[1][3] := dep_004A2338(QQ[1][2], dep_004A368C(D, L18));
    Ctr := dep_004A27D0(QQ[1][0], QQ[1][2], 0.5, 0.5);
    for I := 0 to 3 do
    begin
      Dif := dep_004A2504(QQ[1][I], Ctr);
      RR[1][I] := dep_004A2338(Ctr, dep_004A368C(Dif, Self.F168));
    end;
    Ctr := C;
  end;
  Result := False;
  if dep_0050EF78(QQ[1][0], QQ[1][1], QQ[1][2], QQ[1][3], Ctr.X, Ctr.Z) = 1 then Result := True;
  if not Result then
    for I := 0 to 3 do
    begin
      L1C := dep_004A5AD4(Ctr, QQ[1][I], QQ[1][(I + 1) mod 4]);
      if L1C < L20 then
      begin
        Result := True;
        Exit;
      end;
    end;
end;
end.
