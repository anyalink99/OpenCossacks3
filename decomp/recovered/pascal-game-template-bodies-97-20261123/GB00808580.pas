unit GB00808580;
interface
type
TVec3 = record X, Y, Z: Single; end;
PSingle = ^Single;
TSeg = class;
TSegBox = record S: TSeg; end;
{$A1}
TSegT = class(TObject)
  Pad0: array[0..$B4-$4-1] of Byte;
  FB4: Single;
end;
TSeg = class(TObject)
  F4: Integer;
  F8: TSegT;
  Pad0: array[0..$24-$C-1] of Byte;
  F24: Single;
  Pad1: array[0..$2C-$28-1] of Byte;
  F2C: Single;
  F30: Single;
  F34: Single;
  F38: Boolean;
  function dep_00806830(B: Boolean): Single;
  function dep_008067FC(B: Boolean): Single;
  function dep_008068C8(B: Boolean): Single;
  function dep_008068B0(B: Boolean): Single;
  function dep_00806818(B: Boolean): Single;
  function dep_008067E0(B: Boolean): Single;
  function dep_00806898(B: Boolean): Single;
  function dep_00806864(B: Boolean): Single;
  function dep_00806880(B: Boolean): Single;
  function dep_00806848(B: Boolean): Single;
end;
TCnt = class(TObject)
  Pad0: array[0..$C-$4-1] of Byte;
  FC: Integer;
end;
TInfo = class(TObject)
  F4: Integer;
  F8: Single;
  FC: Single;
  F10: Single;
  F14: Single;
  Pad0: array[0..$2C-$18-1] of Byte;
  F2C: TCnt;
  F30: TSeg;
end;
TVH = class(TObject)
  procedure dep_00890D00(const V: TVec3);
  function dep_00890D28: TVec3;
end;
TDec = class(TObject)
  Pad0: array[0..$44-$4-1] of Byte;
  F44: TVH;
  F48: TVH;
  procedure dep_0080B208(const V: TVec3);
  procedure dep_0080A294(A: Single);
  function dep_0080A2D4: Single;
end;
TA3 = class(TObject)
  function dep_0080C680(I: Integer): TDec;
end;
TA2 = class(TObject)
  Pad0: array[0..$20-$4-1] of Byte;
  F20: TA3;
end;
TA1 = class(TObject)
  Pad0: array[0..$5C-$4-1] of Byte;
  F5C: TA2;
end;
TVL = class(TObject)
  procedure V000; virtual; abstract;
  procedure V004; virtual; abstract;
  procedure V008; virtual; abstract;
  procedure V00C; virtual; abstract;
  procedure V010; virtual; abstract;
  procedure V014; virtual; abstract;
  procedure V018; virtual; abstract;
  procedure V01C; virtual; abstract;
  procedure V020; virtual; abstract;
  procedure V024; virtual; abstract;
  procedure V028; virtual; abstract;
  procedure V02C; virtual; abstract;
  procedure V030; virtual; abstract;
  procedure V034; virtual; abstract;
  procedure V038; virtual; abstract;
  procedure V03C; virtual; abstract;
  procedure V040; virtual; abstract;
  procedure V044; virtual; abstract;
  procedure V048; virtual; abstract;
  procedure dep_0089DD90(P: TObject);
end;
TBL = class(TObject)
  procedure dep_004A96C4;
  procedure dep_004AA56C(I: Integer);
end;
TPL = class(TObject)
  Pad0: array[0..$8-$4-1] of Byte;
  F8: Integer;
  function dep_004A9D98(I: Integer): TVec3;
  procedure dep_004A96E8(I: Integer);
end;
TMgr = class(TObject)
  function dep_00806D40(const S: AnsiString): TInfo;
end;
TXD = class(TObject)
  F4: TA1;
  F8: TSeg;
  FC: Boolean;
  Pad0: array[0..$10-$D-1] of Byte;
  F10: TVL;
  F14: TVL;
  Pad1: array[0..$1C-$18-1] of Byte;
  F1C: TBL;
  F20: TMgr;
  procedure dep_00808370(Info: TInfo; var L: TPL);
  function dep_0080827C(Info: TInfo): TSeg;
  function dep_00809634: Single;
  procedure sub_00808580(P1: AnsiString; P2: TPL; A1: TDec; A2: TSeg; A3: Boolean; A4: Integer);
end;
{$A8}
var
  dep_008FC428: PSingle;
function dep_004A2504(const A, B: TVec3): TVec3;
function dep_004A2338(const A, B: TVec3): TVec3;
function dep_004A2A60(const A, B: TVec3): TVec3;
procedure dep_004A328C(var A: TVec3);
procedure dep_004A359C(var A: TVec3);
function dep_004A3C30(const A: TVec3; Ang: Single): TVec3;
function dep_004A368C(const A: TVec3; S: Single): TVec3;
procedure dep_004A3B9C(var A: TVec3; Ang: Single);
function dep_004A27D0(const A, B: TVec3; S1, S2: Single): TVec3;
function dep_004A2144(X, Y, Z: Single): TVec3;
function dep_005103E0(const A, B: TVec3): Single;
function dep_00510BBC(const A, B: TVec3): Single;
function dep_004A64E4(X: Single): Single;
function dep_004A67D4(X: Extended): Single;
function dep_004A64F4(X: Extended): Single;
function dep_004A6B30(V, A, B: Single): Boolean;
function dep_0050E24C(var X, Y: Single; A1, A2, A3, A4, A5, A6, A7, A8: Single): Boolean;
implementation
function TSeg.dep_00806830(B: Boolean): Single; begin Result := 0; end;
function TSeg.dep_008067FC(B: Boolean): Single; begin Result := 0; end;
function TSeg.dep_008068C8(B: Boolean): Single; begin Result := 0; end;
function TSeg.dep_008068B0(B: Boolean): Single; begin Result := 0; end;
function TSeg.dep_00806818(B: Boolean): Single; begin Result := 0; end;
function TSeg.dep_008067E0(B: Boolean): Single; begin Result := 0; end;
function TSeg.dep_00806898(B: Boolean): Single; begin Result := 0; end;
function TSeg.dep_00806864(B: Boolean): Single; begin Result := 0; end;
function TSeg.dep_00806880(B: Boolean): Single; begin Result := 0; end;
function TSeg.dep_00806848(B: Boolean): Single; begin Result := 0; end;
procedure TVH.dep_00890D00(const V: TVec3); begin end;
function TVH.dep_00890D28: TVec3; begin end;
procedure TDec.dep_0080B208(const V: TVec3); begin end;
procedure TDec.dep_0080A294(A: Single); begin end;
function TDec.dep_0080A2D4: Single; begin Result := 0; end;
function TA3.dep_0080C680(I: Integer): TDec; begin Result := nil; end;
procedure TVL.dep_0089DD90(P: TObject); begin end;
procedure TBL.dep_004A96C4; begin end;
procedure TBL.dep_004AA56C(I: Integer); begin end;
function TPL.dep_004A9D98(I: Integer): TVec3; begin end;
procedure TPL.dep_004A96E8(I: Integer); begin end;
function TMgr.dep_00806D40(const S: AnsiString): TInfo; begin Result := nil; end;
procedure TXD.dep_00808370(Info: TInfo; var L: TPL); begin end;
function TXD.dep_0080827C(Info: TInfo): TSeg; begin Result := nil; end;
function TXD.dep_00809634: Single; begin Result := 0; end;
function dep_004A2504(const A, B: TVec3): TVec3; begin end;
function dep_004A2338(const A, B: TVec3): TVec3; begin end;
function dep_004A2A60(const A, B: TVec3): TVec3; begin end;
procedure dep_004A328C(var A: TVec3); begin end;
procedure dep_004A359C(var A: TVec3); begin end;
function dep_004A3C30(const A: TVec3; Ang: Single): TVec3; begin end;
function dep_004A368C(const A: TVec3; S: Single): TVec3; begin end;
procedure dep_004A3B9C(var A: TVec3; Ang: Single); begin end;
function dep_004A27D0(const A, B: TVec3; S1, S2: Single): TVec3; begin end;
function dep_004A2144(X, Y, Z: Single): TVec3; begin end;
function dep_005103E0(const A, B: TVec3): Single; begin Result := 0; end;
function dep_00510BBC(const A, B: TVec3): Single; begin Result := 0; end;
function dep_004A64E4(X: Single): Single; begin Result := 0; end;
function dep_004A67D4(X: Extended): Single; begin Result := 0; end;
function dep_004A64F4(X: Extended): Single; begin Result := 0; end;
function dep_004A6B30(V, A, B: Single): Boolean; begin Result := False; end;
function dep_0050E24C(var X, Y: Single; A1, A2, A3, A4, A5, A6, A7, A8: Single): Boolean; begin Result := False; end;

procedure TXD.sub_00808580(P1: AnsiString; P2: TPL; A1: TDec; A2: TSeg; A3: Boolean; A4: Integer);
var
  LC: TDec;
  B10: TSegBox;
  L14, L18: Integer;
  L1C: Integer;
  L20, L24, L28, L2C, L30, L34, L38, L3C, L40, L44, L48, L4C: Single;
  L4D, L4E, L4F: Boolean;
  I: Integer;
  L64, L70, L7C, L88, L94, LA0, LAC, LB8, LC4, LD0, LDC, LE8: TVec3;
  Info: TInfo;
begin
  for I := P2.F8 - 1 downto 1 do
    if dep_005103E0(P2.dep_004A9D98(I), P2.dep_004A9D98(I - 1)) < dep_008FC428^ then
      P2.dep_004A96E8(I);
  if P2.F8 < 2 then Exit;
  Info := F20.dep_00806D40(P1);
  if Info = nil then Exit;
  if Info.F2C.FC = 0 then Exit;
  dep_00808370(Info, P2);
  if (A1 = nil) or (A2 = nil) then
  begin
    LB8 := dep_004A2504(P2.dep_004A9D98(1), P2.dep_004A9D98(0));
    dep_004A328C(LB8);
    LDC := dep_004A3C30(LB8, Pi / 2);
    if Info.F30.F8 <> nil then
      B10.S := Info.F30
    else
      B10.S := dep_0080827C(Info);
    LC := F4.F5C.F20.dep_0080C680(B10.S.F4);
    LAC := dep_004A2338(P2.dep_004A9D98(0), dep_004A368C(LB8, Info.F14 * B10.S.F8.FB4 / 2));
    LC4 := LAC;
    LC.dep_0080B208(dep_004A2144(Info.F14, Info.F14, 0));
    LC.F44.dep_00890D00(LC4);
    LC.dep_0080A294(dep_00510BBC(LB8, LC.F48.dep_00890D28));
  end
  else
  begin
    B10.S := A2;
    LC := A1;
    LC4 := LC.F44.dep_00890D28;
    LAC := LC4;
    LB8 := dep_004A3C30(LC.F48.dep_00890D28, dep_004A64E4(A1.dep_0080A2D4));
    if A3 then dep_004A359C(LB8);
    dep_004A328C(LB8);
    LDC := dep_004A3C30(LB8, Pi / 2);
  end;
  F10.V048;
  F14.V048;
  F1C.dep_004A96C4;
  F10.dep_0089DD90(LC);
  F14.dep_0089DD90(B10.S);
  F1C.dep_004AA56C(Ord(A3));
  F8 := B10.S;
  L4D := False;
  L4E := False;
  for I := 0 to P2.F8 - 2 do
  begin
    L4F := False;
    L1C := 0;
    L70 := P2.dep_004A9D98(I + 1);
    L70.Y := 0;
    L4C := 3.4E38;
    if I > 0 then
    begin
      L7C := dep_004A27D0(LC4, L70, 0.5, 0.5);
      LA0 := dep_004A2504(LC4, L70);
      dep_004A3B9C(LA0, Pi / 2);
      L88 := dep_004A2504(LC4, dep_004A368C(LB8, (F8.F8.FB4 / 2 - F8.F24) * Info.F14));
      if dep_0050E24C(L30, L34, L7C.X, L7C.Z, L7C.X + LA0.X, L7C.Z + LA0.Z, L88.X, L88.Z, L88.X + LB8.Z, L88.Z - LB8.X) then
      begin
        L28 := Sqrt(Sqr(LC4.X - L30) + Sqr(LC4.Z - L34));
        L2C := dep_004A64F4(dep_004A67D4((F8.F8.FB4 / 2 - F8.F24) * Info.F14 / L28) * 2);
        if not (L2C > Info.FC) then L2C := Info.FC;
      end
      else
        L2C := Info.FC;
    end
    else
      L2C := 0;
    if (I = P2.F8 - 2) or ((L2C <= Info.F10) and (dep_005103E0(LC4, P2.dep_004A9D98(I + 1)) < dep_005103E0(LC4, P2.dep_004A9D98(I + 2)))) then
    begin
    if (I = 0) and (A1 = nil) then FC := False else FC := True;
    while L4F or (Info.F14 * F8.F8.FB4 < dep_005103E0(LC4, L70)) do
    begin

      LD0 := LB8;
      if L4F then B10.S := Info.F30 else B10.S := dep_0080827C(Info);
      L4D := False;
      if B10.S.F8 = nil then Continue;
      if not FC then
      begin
        LE8 := dep_004A2504(L70, LC4);
        if (I = P2.F8 - 2) and L4F then
          L4D := True
        else if B10.S.F38 then
        begin
          if dep_004A2A60(LB8, LE8).Y > 0 then
            L4D := B10.S.F2C >= B10.S.F30
          else
            L4D := B10.S.F2C < B10.S.F30;
        end
        else
          L4D := False;
        LAC := dep_004A2338(LC4, dep_004A368C(LB8, (F8.F8.FB4 / 2 - F8.dep_00806830(L4E)) * Info.F14));
        LDC := dep_004A3C30(LB8, Pi / 2);
        LAC := dep_004A2338(LAC, dep_004A368C(LDC, F8.dep_008067FC(L4E) * -Info.F14));
        L20 := F8.dep_008068C8(L4E) - B10.S.dep_008068B0(L4D);
        L24 := dep_00510BBC(LB8, LE8) + L20;
        L38 := -B10.S.F34;
        L3C := B10.S.F34;
        L40 := L24 - dep_004A64F4(dep_004A67D4(Info.F8 / dep_005103E0(L70, LB8)));
        L44 := L24 + dep_004A64F4(dep_004A67D4(Info.F8 / dep_005103E0(L70, LB8)));
        L48 := L24;
        if dep_004A6B30(L48, L38, L3C) then
          L20 := dep_00809634 * 2 * B10.S.F34 + (L20 - B10.S.F34)
        else if L48 < L38 then
          L20 := L20 + B10.S.F34
        else
          L20 := L20 - B10.S.F34;
        L20 := dep_004A64E4(L20);
        LA0 := LB8;
        dep_004A3B9C(LA0, L20);
        LB8 := LA0;
        LDC := dep_004A3C30(LB8, Pi / 2);
        LAC := dep_004A2338(LAC, dep_004A368C(LB8, (B10.S.F8.FB4 / 2 - B10.S.dep_00806818(L4D)) * Info.F14));
        LAC := dep_004A2338(LAC, dep_004A368C(LDC, B10.S.dep_008067E0(L4D) * Info.F14));
      end
      else
      begin
        if B10.S.F38 then
        begin
          if dep_004A2A60(LB8, LE8).Y > 0 then
            L4D := B10.S.F2C >= B10.S.F30
          else
            L4D := B10.S.F2C < B10.S.F30;
        end
        else if (I = P2.F8 - 2) and L4F then
          L4D := True
        else
          L4D := False;
        L7C := dep_004A27D0(LC4, L70, 0.5, 0.5);
        LA0 := dep_004A2504(LC4, L70);
        dep_004A3B9C(LA0, Pi / 2);
        L88 := dep_004A2504(LC4, dep_004A368C(LB8, (F8.F8.FB4 / 2 - F8.F24) * Info.F14));
        if dep_0050E24C(L30, L34, L7C.X, L7C.Z, L7C.X + LA0.X, L7C.Z + LA0.Z, L88.X, L88.Z, L88.X + LB8.Z, L88.Z - LB8.X) then
        begin
          L28 := Sqrt(Sqr(LC4.X - L30) + Sqr(LC4.Z - L34));
          L2C := dep_004A64F4(dep_004A67D4((F8.F8.FB4 / 2 - F8.F24) * Info.F14 / L28) * 2);
          if not (L2C > Info.FC) then L2C := Info.FC;
        end
        else
          L2C := Info.FC;
        L94 := dep_004A2338(LC4, dep_004A368C(LB8, (F8.F8.FB4 / 2 - F8.dep_00806898(L4E)) * Info.F14));
        L94 := dep_004A2338(L94, dep_004A368C(LDC, F8.dep_00806864(L4E) * -Info.F14));
        LE8 := dep_004A2504(L70, L94);
        dep_004A328C(LE8);
        L20 := dep_00510BBC(LB8, LE8);
        L20 := Abs(L20);
        if Abs(L4C - L20) < L2C / 8 then Break;
        L4C := L20;
        if L20 > dep_008FC428^ then
        begin
          if L20 > L2C then
            L24 := L2C
          else
          begin
            L24 := L20;
            FC := False;
          end;
          if dep_004A2A60(LE8, LB8).Y > 0 then L24 := -L24;
          L24 := F8.dep_008068C8(L4E) + L24 - B10.S.dep_008068B0(L4D);
          L64 := dep_004A368C(LB8, (B10.S.F8.FB4 / 2 - B10.S.dep_00806880(L4D)) * Info.F14);
          dep_004A3B9C(L64, dep_004A64E4(L24));
          LAC := dep_004A2338(L94, L64);
          LB8 := L64;
          dep_004A328C(LB8);
          LDC := dep_004A3C30(LB8, Pi / 2);
          LAC := dep_004A2338(LAC, dep_004A368C(LDC, B10.S.dep_00806848(L4D) * Info.F14));
        end
        else
          FC := False;
      end;
      LC := F4.F5C.F20.dep_0080C680(B10.S.F4);
      LC.dep_0080B208(dep_004A2144(Info.F14, Info.F14, 0));
      LC.F44.dep_00890D00(LAC);
      Inc(L1C);
      LA0 := LB8;
      if L4D then dep_004A3B9C(LA0, Pi);
      LC.dep_0080A294(dep_00510BBC(LA0, LC.F48.dep_00890D28));
      F8 := B10.S;
      L4E := L4D;
      if L1C > dep_005103E0(P2.dep_004A9D98(I), P2.dep_004A9D98(I + 1)) * (8 * Pi) then Exit;
      LC4 := LAC;
      with Info.F30 do
        if (I = P2.F8 - 2) and (F8 <> nil) then
        begin
          L4F := (Info.F8 + F8.FB4) * Info.F14 > dep_005103E0(LAC, L70);
          L4F := L4F or (Info.F14 * Self.F8.F8.FB4 > dep_005103E0(LC4, L70));
        end;
      if L4F and (B10.S = Info.F30) then Break;
      if (Info.F14 * Info.F8 > dep_005103E0(LAC, L70)) then
        with Info.F30 do
          if (I = P2.F8 - 2) and (F8 <> nil) then Break;
    end;
    end;
    F10.dep_0089DD90(LC);
    F14.dep_0089DD90(B10.S);
    F1C.dep_004AA56C(Ord(L4D));
  end;
end;
end.
