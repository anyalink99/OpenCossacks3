unit GB0073DC30;
interface
type
TV3 = record X, Y, Z: Single; end;
TS8 = set of 0..7;
TB9 = record B: array[0..8] of Byte; end;
TR196 = record Pad0: array[0..$87] of Byte; A: TV3; Pad1: array[0..$B8-$94-1] of Byte; B: TV3; end;
TR18 = record X, Y: Single; S: AnsiString; FC, F10, F14: Integer; end;
TF4 = class(TObject)
  Pad0: array[0..$8C-5] of Byte;
  F8C: Integer;
  F90: Integer;
  Pad1: array[0..$98-$94-1] of Byte;
  F98: Integer;
  Pad2: array[0..$A0-$9C-1] of Byte;
  FA0: Integer;
  FA4: Single;
  Pad3: array[0..$AC-$A8-1] of Byte;
  FAC: Single;
  Pad4: array[0..$B4-$B0-1] of Byte;
  FB4: Single;
  Pad5: array[0..$BC-$B8-1] of Byte;
  FBC: Single;
  Pad6: array[0..$C4-$C0-1] of Byte;
  FC4: Single;
  FC8: Single;
  FCC: Single;
end;
TOb = class(TObject)
  Pad0: array[0..$14C-5] of Byte;
  F14C: TR196;
  function dep_00742EA0(A, B: Integer): Boolean;
end;
TO3 = class(TObject)
  function dep_007A5CDC: Single;
  function dep_007A5CF4: Single;
end;
TO2 = class(TObject)
  Pad0: array[0..$11C-5] of Byte;
  F11C: TO3;
end;
TO4 = class(TObject)
  procedure dep_0080EF04(var V: TV3; I: Integer);
end;
TQ44 = class(TObject)
  Pad0: array[0..$1C-5] of Byte;
  F1C: Single;
  F20: Single;
  F24: Single;
end;
TItm = class(TObject)
  Pad0: array[0..$44-5] of Byte;
  F44: TQ44;
end;
TC007C3160 = class(TItm) end;
TC0080973C = class(TItm) end;
TL = class(TObject)
  function dep_0075E0F4: Integer;
  function dep_0075DF14(I: Integer): TItm;
end;
TX = class(TObject)
  F4: TF4;
  Pad0: array[0..3] of Byte;
  FC: Byte;
  Pad1: array[0..102] of Byte;
  F74: TV3;
  Pad2: array[0..31] of Byte;
  FA0: Single;
  FA4: Single;
  FA8: TV3;
  FB4x: Single;
  FB8: Single;
  FBC: Single;
  FC0: TV3;
  Pad3: array[0..47] of Byte;
  FFC: Integer;
  F100: Single;
  F104: Byte;
  Pad4: array[0..10] of Byte;
  F110: Single;
  F114: Byte;
  F115: Byte;
  Pad5: array[0..1] of Byte;
  F118: TR18;
  F130: TR18;
  Pad6: array[0..27] of Byte;
  F164: TL;
  F168: TV3;
  Pad7: array[0..3] of Byte;
  F178: TV3;
  Pad8: array[0..3] of Byte;
  F188: Boolean;
  F189: Boolean;
  F18A: Boolean;
  Pad9: array[0..0] of Byte;
  F18C: TB9;
  F195: Byte;
  F196: Byte;
  Pad10: array[0..8] of Byte;
  F1A0: Byte;
  Pad11: array[0..2] of Byte;
  F1A4: AnsiString;
  F1A8: Integer;
  F1AC: Integer;
  F1B0: Integer;
  F1B4: AnsiString;
  F1B8: Byte;
  F1B9: Boolean;
  Pad12: array[0..13] of Byte;
  F1C8: Single;
  F1CC: Single;
  F1D0: Byte;
  F1D1: Byte;
  F1D2: Boolean;
  F1D3: TS8;
  Pad13: array[0..27] of Byte;
  F1F0: TR196;
  F2B4: Integer;
  F2B8: Integer;
  F2BC: Integer;
  F2C0: Integer;
  F2C4: TV3;
  F2D0: TV3;
  F2DC: Byte;
  Pad14: array[0..2] of Byte;
  F2E0: TV3;
  function dep_0073DC1C(B: Byte): Boolean;
  procedure dep_0073DBDC(B: Byte);
  function dep_0073E6C4: TOb;
  procedure dep_0073EB6C(A, B: Single);
  function dep_0073EA68: Byte;
  procedure dep_0073EABC;
  procedure dep_0073EA6C(B: Byte);
  procedure dep_0073EA80;
  procedure dep_0073EB28(A: Single);
  function dep_0073EA54: TO2;
  procedure dep_0073EAF8(var V: TV3);
  procedure dep_0073EE34(R: TB9; B: Byte; X, Z: Single; F: Boolean);
  function dep_0073EA00(A, B: Single): TO4;
  procedure dep_0073EF78(var R: Byte; B: Byte; X, Z: Single; C: Integer; S: Single);
  procedure dep_0073EE94(A: Byte; B, C: Integer; D: Byte; E: Integer; F: Single; G: Boolean);
  procedure dep_0073EEEC(A: Integer; B: Byte; X, Z, W: Single);
  procedure dep_0073EF30(A, B: Byte; X, Z, W: Single);
  procedure sub_0073DC30(P1: Pointer; P2: TS8; A1, A2: Integer);
end;
function dep_004A6A5C(X: Single): Integer;
function dep_004A2144(X, Y, Z: Single): TV3;
procedure dep_004A229C(var A: TV3; const B: TV3);
function dep_004A2504(const A, B: TV3): TV3;
function dep_004A3930(const A, B: TV3): Single;
procedure dep_004A21A0(var A: TV3; const B: TV3);
implementation
function TOb.dep_00742EA0(A, B: Integer): Boolean; begin Result := False; end;
function TO3.dep_007A5CDC: Single; begin Result := 0; end;
function TO3.dep_007A5CF4: Single; begin Result := 0; end;
procedure TO4.dep_0080EF04(var V: TV3; I: Integer); begin end;
function TL.dep_0075E0F4: Integer; begin Result := 0; end;
function TL.dep_0075DF14(I: Integer): TItm; begin Result := nil; end;
function TX.dep_0073DC1C(B: Byte): Boolean; begin Result := False; end;
procedure TX.dep_0073DBDC(B: Byte); begin end;
function TX.dep_0073E6C4: TOb; begin Result := nil; end;
procedure TX.dep_0073EB6C(A, B: Single); begin end;
function TX.dep_0073EA68: Byte; begin Result := 0; end;
procedure TX.dep_0073EABC; begin end;
procedure TX.dep_0073EA6C(B: Byte); begin end;
procedure TX.dep_0073EA80; begin end;
procedure TX.dep_0073EB28(A: Single); begin end;
function TX.dep_0073EA54: TO2; begin Result := nil; end;
procedure TX.dep_0073EAF8(var V: TV3); begin end;
procedure TX.dep_0073EE34(R: TB9; B: Byte; X, Z: Single; F: Boolean); begin end;
function TX.dep_0073EA00(A, B: Single): TO4; begin Result := nil; end;
procedure TX.dep_0073EF78(var R: Byte; B: Byte; X, Z: Single; C: Integer; S: Single); begin end;
procedure TX.dep_0073EE94(A: Byte; B, C: Integer; D: Byte; E: Integer; F: Single; G: Boolean); begin end;
procedure TX.dep_0073EEEC(A: Integer; B: Byte; X, Z, W: Single); begin end;
procedure TX.dep_0073EF30(A, B: Byte; X, Z, W: Single); begin end;
function dep_004A6A5C(X: Single): Integer; begin Result := 0; end;
function dep_004A2144(X, Y, Z: Single): TV3; begin end;
procedure dep_004A229C(var A: TV3; const B: TV3); begin end;
function dep_004A2504(const A, B: TV3): TV3; begin end;
function dep_004A3930(const A, B: TV3): Single; begin Result := 0; end;
procedure dep_004A21A0(var A: TV3; const B: TV3); begin end;
procedure TX.sub_0073DC30(P1: Pointer; P2: TS8; A1, A2: Integer);
var
  PA: Pointer absolute P1;
  LC, L10: Integer;
  L14: Single;
  L15: TS8;
  V: TV3;
begin
  L15 := F1D3;
  F1D3 := P2;
  if P2 = [] then
  begin
    F188 := True;
    F189 := True;
  end;
  F168.X := F4.FC4;
  F168.Y := 0;
  F168.Z := -F4.FC8;
  LC := dep_004A6A5C(F4.FC4);
  L10 := dep_004A6A5C(F4.FC8);
  if dep_0073DC1C(1) then
  begin
    F2BC := A1;
    F2C0 := A2;
    F2D0 := dep_004A2144(F4.FC4, F4.FCC, -F4.FC8);
    if (3 in P2) = False then
    begin
      dep_0073E6C4.dep_00742EA0(A1, A2);
      F2DC := 3;
    end;
    Exit;
  end;
  if dep_0073E6C4.dep_00742EA0(A1, A2) and (3 in P2) and ((3 in L15) = False) then
  begin
    dep_0073DBDC(1);
    F1F0 := dep_0073E6C4.F14C;
    F2DC := 1;
    F2B4 := A1;
    F2B8 := A2;
    F2BC := A1;
    F2C0 := A2;
    with F4 do F2C4 := dep_004A2144(FC4, FCC, -FC8);
    with F4 do F2D0 := dep_004A2144(FC4, FCC, -FC8);
    F2E0 := dep_004A2504(F1F0.A, F1F0.B);
    Exit;
  end;
  if (2 in P2) and (3 in P2) and not dep_0073DC1C(2) then
  begin
    if 3 in P2 then F1D2 := False;
    if F164.dep_0075E0F4 > 0 then
    begin
      if F164.dep_0075DF14(F164.dep_0075E0F4 - 1) is TC007C3160 then
      begin
        dep_004A229C(FA8, F168);
        FA0 := (FA8.X - F164.dep_0075DF14(F164.dep_0075E0F4 - 1).F44.F1C) / 2;
        FA4 := (FA8.Z - F164.dep_0075DF14(F164.dep_0075E0F4 - 1).F44.F24) / 2;
        if not F1D2 then dep_0073DBDC(8) else dep_0073DBDC(9);
        Exit;
      end
      else if F164.dep_0075DF14(F164.dep_0075E0F4 - 1) is TC0080973C then
      begin
        dep_004A229C(FA8, F168);
        FA0 := (FA8.X - F164.dep_0075DF14(F164.dep_0075E0F4 - 1).F44.F1C) / 2;
        FA4 := (FA8.Z - F164.dep_0075DF14(F164.dep_0075E0F4 - 1).F44.F24) / 2;
        if not F1D2 then dep_0073DBDC(8) else dep_0073DBDC(9);
        Exit;
      end;
    end;
  end;
  if 5 in P2 then dep_0073EB6C(F4.F8C * 0.5, F4.F90 * 0.5);
  if 4 in P2 then
  begin
    if dep_0073EA68 <> 0 then
    begin
      dep_0073EABC;
      dep_0073EA6C(3);
    end;
    if 3 in P2 then
    begin
      dep_0073EB28((F4.FA0 - F4.F98) / 10);
      Exit;
    end;
    V.X := dep_0073EA54.F11C.dep_007A5CDC + (F4.FB4 - F4.FA4);
    V.Z := dep_0073EA54.F11C.dep_007A5CF4 + (F4.FBC - F4.FAC);
    dep_0073EAF8(V);
    Exit;
  end;
  if 3 in P2 then
  begin
    case FC of
      4:
        if dep_004A3930(F178, F168) > 0.5 then
        begin
          dep_004A21A0(F74, F168);
          dep_0073DBDC(7);
          dep_004A229C(F178, F168);
          F18A := True;
        end;
      2:
        begin
          if F189 then
          begin
            dep_0073EE34(F18C, 1, F4.FC4, F4.FC8, F189);
            dep_0073EA00(FB8, FBC).dep_0080EF04(FC0, 0);
            F189 := False;
            F18A := True;
          end
          else
            dep_0073EE34(F18C, 1, F4.FC4, F4.FC8, F189);
          if F1B9 then
            dep_0073EF78(F1B8, F196, F4.FC4, F4.FC8, F195, ((F1CC - 0.01) * 0.5 + 1) * F1C8);
        end;
      11:
        begin
          dep_0073EF78(F1B8, F196, F4.FC4, F4.FC8, F195, ((F1CC - 0.01) * 0.5 + 1) * F1C8);
          F18A := True;
        end;
      1:
        if (F1A0 = 2) or (F1A0 = 1) or (F1A0 = 3) or (F1A0 = 5) then
        begin
          dep_0073EE94(F1A0, LC, L10, F196, F195, F1CC, False);
          F18A := True;
        end
        else if F1A0 = 4 then
        begin
          F18A := True;
          if F188 then
          begin
            dep_0073EE94(F1A0, LC, L10, F196, F195, F1CC, False);
            F188 := False;
          end
          else
            dep_0073EE94(F1A0, LC, L10, F196, F195, F1CC, True);
        end;
      6:
        begin
          if F1D0 = 1 then dep_0073EEEC(FFC, F104, F4.FC4, -F4.FC8, F100);
          if F1D0 = 2 then dep_0073EEEC(FFC, F104, F4.FC4, -F4.FC8, F100);
        end;
      10:
        begin
          if F1D1 = 1 then dep_0073EF30(F114, F115, F4.FC4, -F4.FC8, F110);
          if F1D1 = 2 then dep_0073EF30(F114, F115, F4.FC4, -F4.FC8, F110);
          if F1D1 = 3 then dep_0073EF30(F114, F115, F4.FC4, -F4.FC8, F110);
        end;
      5:
        begin
          dep_0073DBDC(12);
          with F118 do
          begin
            S := F1A4;
            FC := F1A8;
            F10 := F1AC;
            F14 := F1B0;
            X := F4.FC4;
            Y := -F4.FC8;
          end;
        end;
      9:
        with F130 do
        begin
          L14 := Sqrt(Sqr(F4.FC4 - X) + Sqr(F4.FC8 + Y));
          if (X = 0) and (Y = 0) or (L14 > 0.2) then
          begin
            dep_0073DBDC(14);
            S := F1B4;
            X := F4.FC4;
            Y := -F4.FC8;
          end;
        end;
      0, 7, 8:
        if dep_0073EA68 = 0 then
        begin
          dep_0073EA80;
          dep_0073EABC;
          dep_0073EA6C(1);
        end
        else if dep_0073EA68 = 2 then
          dep_0073EABC;
    end;
  end
  else if dep_0073EA68 <> 0 then
  begin
    dep_0073EABC;
    dep_0073EA6C(3);
  end;
end;
end.
