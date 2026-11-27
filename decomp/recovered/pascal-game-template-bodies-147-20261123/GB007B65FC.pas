unit GB007B65FC;
interface
type
TVec3 = record X, Y, Z: Single; end;
TRA = class(TObject)
  F4: TVec3;
end;
T160 = class(TObject)
  Pad0: array[0..$10-5] of Byte;
  F10: TVec3;
end;
TCC = class(TObject)
  Pad0: array[0..$E8-5] of Byte;
  FE8: Integer;
  Pad1: array[0..$12C-$EC-1] of Byte;
  F12C: Integer;
  Pad2: array[0..$160-$130-1] of Byte;
  F160: T160;
  procedure dep_007D5AC0;
  procedure dep_007D1D34(A: Integer);
  procedure dep_007D1AA0(A: Integer);
  procedure dep_007D5A40(const V: TVec3);
  procedure dep_007D223C;
  function dep_007D1E20: Integer;
  function dep_007D5A2C(N: Integer): TRA;
  procedure dep_007D5A8C(N: Integer);
  function dep_007D1CF8: Boolean;
  function dep_007D5D78(N: Integer): TVec3;
end;
T44 = class(TObject)
  Pad0: array[0..$1C-5] of Byte;
  F1C: Single;
  F20: Single;
  F24: Single;
  procedure dep_00890D34(A: Integer; V: Single);
  procedure dep_00890D00(const V: TVec3);
end;
TG0 = class(TObject)
  procedure V00; virtual;
  procedure V01; virtual;
  procedure V02; virtual;
  procedure V03; virtual;
  procedure V04; virtual;
  procedure V05; virtual;
  procedure V06; virtual;
  procedure V07; virtual;
  procedure V08; virtual;
  procedure V09; virtual;
  procedure V10; virtual;
  procedure V11; virtual;
  procedure V12; virtual;
  procedure V13; virtual;
  procedure V14; virtual;
  procedure V15; virtual;
  procedure V16; virtual;
  procedure V17; virtual;
  procedure V18; virtual;
  procedure V19; virtual;
  procedure V20; virtual;
  procedure V21; virtual;
  procedure V22; virtual;
  procedure V23; virtual;
  procedure V24; virtual;
  procedure V25; virtual;
  procedure V26; virtual;
  procedure V27; virtual;
  procedure V28; virtual;
  procedure V29; virtual;
  procedure V30; virtual;
  procedure V31; virtual;
  procedure V32; virtual;
  procedure V33; virtual;
  procedure V34; virtual;
  procedure V35; virtual;
  procedure V36; virtual;
  procedure V37; virtual;
  procedure V38; virtual;
  procedure V39; virtual;
  procedure V40; virtual;
  procedure VA4(A: T44); virtual;
end;
TG = class(TG0)
  Pad0: array[0..$44-5] of Byte;
  F44: T44;
  Pad1: array[0..$CC-$48-1] of Byte;
  FCC: TCC;
  Pad2: array[0..$10C-$D0-1] of Byte;
  F10C: Boolean;
  Pad3: array[0..$15C-$10D-1] of Byte;
  F15C: Boolean;
  procedure dep_007CFD1C(const V: TVec3);
  function dep_007C7E80: Integer;
  procedure dep_007CBA68(B: Boolean);
end;
TItems = array[0..1000] of TG;
PItems = ^TItems;
TL = class(TObject)
  F4: Integer;
  F8: PItems;
end;
T190 = class(TObject)
  F4: Integer;
  F8: PItems;
  FC: Integer;
  procedure W0; virtual;
  procedure W1; virtual;
  procedure W2(A: TL); virtual;
  procedure dep_0089DEC0(I, J: Integer);
end;
T18 = class(TObject)
  function dep_0078EE24: Single;
end;
T4 = class(TObject)
  Pad0: array[0..$18-5] of Byte;
  F18: T18;
end;
T14 = class(TObject)
  Pad0: array[0..$3C-5] of Byte;
  F3C, F40, F44, F48: Integer;
  function dep_007C126C(Y, X: Integer): TG;
end;
TX = class;
T6C = class(TObject)
  function dep_00732A2C(X: TX): Boolean;
end;
TGame = class(TObject)
  Pad0: array[0..$6C-5] of Byte;
  F6C: T6C;
end;
PGame = ^TGame;
TX = class(TObject)
  F4: T4;
  Pad0: array[0..$10-8-1] of Byte;
  F10: TL;
  F14: T14;
  Pad1: array[0..$61-$18-1] of Byte;
  F61: Boolean;
  Pad2: array[0..$64-$62-1] of Byte;
  F64: TVec3;
  F70: TVec3;
  Pad3: array[0..$88-$7C-1] of Byte;
  F88, F8C, F90, F94: Single;
  F98: Boolean;
  Pad4: array[0..$9C-$99-1] of Byte;
  F9C: Single;
  Pad5: array[0..$A3-$A0-1] of Byte;
  FA3, FA4: Boolean;
  Pad6: array[0..$A8-$A5-1] of Byte;
  FA8: Integer;
  Pad7: array[0..$BD-$AC-1] of Byte;
  FBD: Boolean;
  Pad8: array[0..$110-$BE-1] of Byte;
  F110, F114: Integer;
  Pad9: array[0..$164-$118-1] of Byte;
  F164: TG;
  Pad10: array[0..$190-$168-1] of Byte;
  F190: T190;
  Pad11: array[0..$1A0-$194-1] of Byte;
  F1A0: Boolean;
  function dep_007B1F4C: Integer;
  procedure dep_007BDCFC(var V: TVec3);
  function dep_007B55D0(const A, B: TVec3; S: Single): Boolean;
  procedure dep_007B3C28;
  procedure sub_007B65FC;
end;
var
  dep_008FC414: PGame;
  dep_008FA5B4: TVec3;
function dep_004A698C(S: Single): Integer;
function dep_004A3C30(const V: TVec3; Angle: Single): TVec3;
function dep_004A368C(const A: TVec3; S: Single): TVec3;
function dep_004A2338(const A, B: TVec3): TVec3;
function dep_004A2144(X, Y, Z: Single): TVec3;
procedure dep_004A2188(var V: TVec3; X, Y, Z: Single);
function dep_004A64B8(X: Extended): Extended;
procedure dep_004A328C(var V: TVec3);
function dep_004A3528(const A, B: TVec3): Single;
function dep_004A67B8(X: Single): Single;
function dep_004A2A60(const A, B: TVec3): TVec3;
procedure dep_004A6624(A: Extended; var S, C: Extended);
implementation
procedure TCC.dep_007D5AC0; begin end;
procedure TCC.dep_007D1D34(A: Integer); begin end;
procedure TCC.dep_007D1AA0(A: Integer); begin end;
procedure TCC.dep_007D5A40(const V: TVec3); begin end;
procedure TCC.dep_007D223C; begin end;
function TCC.dep_007D1E20: Integer; begin Result := 0; end;
function TCC.dep_007D5A2C(N: Integer): TRA; begin Result := nil; end;
procedure TCC.dep_007D5A8C(N: Integer); begin end;
function TCC.dep_007D1CF8: Boolean; begin Result := False; end;
function TCC.dep_007D5D78(N: Integer): TVec3; begin end;
procedure T44.dep_00890D34(A: Integer; V: Single); begin end;
procedure T44.dep_00890D00(const V: TVec3); begin end;
procedure TG0.V00; begin end;
procedure TG0.V01; begin end;
procedure TG0.V02; begin end;
procedure TG0.V03; begin end;
procedure TG0.V04; begin end;
procedure TG0.V05; begin end;
procedure TG0.V06; begin end;
procedure TG0.V07; begin end;
procedure TG0.V08; begin end;
procedure TG0.V09; begin end;
procedure TG0.V10; begin end;
procedure TG0.V11; begin end;
procedure TG0.V12; begin end;
procedure TG0.V13; begin end;
procedure TG0.V14; begin end;
procedure TG0.V15; begin end;
procedure TG0.V16; begin end;
procedure TG0.V17; begin end;
procedure TG0.V18; begin end;
procedure TG0.V19; begin end;
procedure TG0.V20; begin end;
procedure TG0.V21; begin end;
procedure TG0.V22; begin end;
procedure TG0.V23; begin end;
procedure TG0.V24; begin end;
procedure TG0.V25; begin end;
procedure TG0.V26; begin end;
procedure TG0.V27; begin end;
procedure TG0.V28; begin end;
procedure TG0.V29; begin end;
procedure TG0.V30; begin end;
procedure TG0.V31; begin end;
procedure TG0.V32; begin end;
procedure TG0.V33; begin end;
procedure TG0.V34; begin end;
procedure TG0.V35; begin end;
procedure TG0.V36; begin end;
procedure TG0.V37; begin end;
procedure TG0.V38; begin end;
procedure TG0.V39; begin end;
procedure TG0.V40; begin end;
procedure TG0.VA4(A: T44); begin end;
procedure TG.dep_007CFD1C(const V: TVec3); begin end;
function TG.dep_007C7E80: Integer; begin Result := 0; end;
procedure TG.dep_007CBA68(B: Boolean); begin end;
procedure T190.W0; begin end;
procedure T190.W1; begin end;
procedure T190.W2(A: TL); begin end;
procedure T190.dep_0089DEC0(I, J: Integer); begin end;
function T18.dep_0078EE24: Single; begin Result := 0; end;
function T14.dep_007C126C(Y, X: Integer): TG; begin Result := nil; end;
function T6C.dep_00732A2C(X: TX): Boolean; begin Result := False; end;
function TX.dep_007B1F4C: Integer; begin Result := 0; end;
procedure TX.dep_007BDCFC(var V: TVec3); begin end;
function TX.dep_007B55D0(const A, B: TVec3; S: Single): Boolean; begin Result := False; end;
procedure TX.dep_007B3C28; begin end;
function dep_004A698C(S: Single): Integer; begin Result := 0; end;
function dep_004A3C30(const V: TVec3; Angle: Single): TVec3; begin end;
function dep_004A368C(const A: TVec3; S: Single): TVec3; begin end;
function dep_004A2338(const A, B: TVec3): TVec3; begin end;
function dep_004A2144(X, Y, Z: Single): TVec3; begin end;
procedure dep_004A2188(var V: TVec3; X, Y, Z: Single); begin end;
function dep_004A64B8(X: Extended): Extended; begin Result := 0; end;
procedure dep_004A328C(var V: TVec3); begin end;
function dep_004A3528(const A, B: TVec3): Single; begin Result := 0; end;
function dep_004A67B8(X: Single): Single; begin Result := 0; end;
function dep_004A2A60(const A, B: TVec3): TVec3; begin end;
procedure dep_004A6624(A: Extended; var S, C: Extended); begin end;
procedure TX.sub_007B65FC;
var X0, X1, Y0, Y1: Integer; XC: Single; D14: Integer; J, K, N: Integer; PX, PZ, Ang, R: Single; D34: Integer;
  S, C: Extended; O, P: TVec3;
  G: TG; Q1: TCC; Cnt, J2, I, I2, M, Z0: Integer;
begin
  
  if dep_008FC414^.F6C.dep_00732A2C(Self) then begin
    FA8 := 0;
    if F1A0 then begin
      for N := 0 to dep_007B1F4C - 1 do begin
        G := F10.F8^[N];
        P := G.FCC.F160.F10;
        if F61 then begin
          G.dep_007CFD1C(P);
          G.FCC.dep_007D5AC0;
          G.FCC.dep_007D1D34(0);
          G.FCC.FE8 := 0;
          G.FCC.dep_007D1AA0(0);
          G.FCC.dep_007D5A40(P);
          G.F15C := False;
          G.VA4(G.F44);
        end else
        begin
          Q1 := G.FCC;
          Q1.dep_007D5A2C(Q1.dep_007D1E20 - 1).F4 := P;
        end;
        G.FCC.dep_007D223C;
        G.F10C := True;
      end;
      if F61 then dep_007BDCFC(F70);
    end else begin
      FA4 := FA3;
      if FA4 then begin
        Cnt := 1;
        N := 0;
        while dep_007B1F4C > N do begin
          Inc(Cnt);
          N := N + dep_004A698C(2 * Pi * F8C * Cnt / F88);
        end;
        R := Cnt * F8C;
        N := dep_004A698C(2 * Pi * R / F88);
        for K := 0 to N - 1 do begin
          P := dep_004A2338(dep_004A368C(dep_004A3C30(F70, K * (2 * Pi) / N), R), F64);
          if not dep_007B55D0(F64, P, 0.5) then begin
            FA4 := False;
            Break;
          end;
        end;
      end;
      if not FA4 then begin
        O := F64;
        if FBD then dep_004A2188(F70, Cos(dep_004A64B8(F9C + 90.0)), 0, -Sin(dep_004A64B8(F9C + 90.0)));
        dep_004A328C(F70);
        Ang := dep_004A67B8(dep_004A3528(dep_008FA5B4, F70));
        if dep_004A2A60(dep_008FA5B4, F70).Y < 0.0 then Ang := -Ang;
        dep_004A6624(Ang, S, C);
        X0 := T14(Integer(F14) * 1).F3C;
        X1 := T14(Integer(F14) * 1).F40;
        Y0 := T14(Integer(F14) * 1).F48;
        Y1 := F14.F44;
        XC := (X0 + X1) / 2.0;
        for M := Y0 to Y1 do
          for J2 := X0 to X1 do
            if F14.dep_007C126C(M, J2) <> nil then begin
              
              PX := (J2 - XC) * F88;
              PZ := M * F8C;
              if F98 then begin
                PX := (F4.F18.dep_0078EE24 - 0.5) * 2.0 * F90 + PX;
                PZ := (F4.F18.dep_0078EE24 - 0.5) * 2.0 * F94 + PZ;
              end;
              with F14.dep_007C126C(M, J2) do
              if F61 then begin
                F44.dep_00890D34(0, C * PX + S * PZ + O.X);
                F44.dep_00890D34(2, C * PZ - S * PX + O.Z);
                FCC.dep_007D5AC0;
                FCC.dep_007D1D34(0);
                FCC.FE8 := 0;
                FCC.dep_007D1AA0(0);
                FCC.dep_007D5A40(dep_004A2144(F44.F1C, 0, F44.F24));
                FCC.dep_007D223C;
                F10C := True;
                F15C := False;
                VA4(F44);
              end else begin
                if FCC.dep_007D1E20 > 0 then FCC.dep_007D5A8C(FCC.dep_007D1E20 - 1);
                FCC.dep_007D5A40(dep_004A2144(C * PX + S * PZ + O.X, 0, C * PZ - S * PX + O.Z));
                if not FCC.dep_007D1CF8 then FCC.dep_007D1D34(FCC.FE8);
                FCC.dep_007D223C;
              end;
            end;
        if F61 then dep_007BDCFC(F70);
      end else begin
        F190.W2(F10);
        for I := 0 to F190.FC - 2 do
          for J2 := I + 1 to F190.FC - 1 do begin
            
            if F190.F8^[I].dep_007C7E80 >= 500 then begin
              if F190.F8^[J2].dep_007C7E80 < F190.F8^[I].dep_007C7E80 then F190.dep_0089DEC0(I, J2);
            end else if F190.F8^[J2].dep_007C7E80 < 500 then
              if F190.F8^[J2].dep_007C7E80 > F190.F8^[I].dep_007C7E80 then F190.dep_0089DEC0(I, J2);
          end;
        M := dep_007B1F4C - 1;
        if (M >= 1) and (F190.F8^[M].dep_007C7E80 >= 500) then Dec(M);
        Cnt := 1;
        N := 0;
        while M > N do begin
          Inc(Cnt);
          N := N + dep_004A698C(2 * Pi * F8C * Cnt / F88);
        end;
        for J := 1 to Cnt do begin
          R := J * F8C;
          N := dep_004A698C(2 * Pi * R / F88);
          for K := 0 to N - 1 do begin
            P := dep_004A2338(dep_004A368C(dep_004A3C30(F70, K * (2 * Pi) / N), R), F64);
            if F98 then dep_004A2188(P, (F4.F18.dep_0078EE24 - 0.5) * 2.0 * F90 + P.X, P.Y, (F4.F18.dep_0078EE24 - 0.5) * 2.0 * F94 + P.Z);
            
            with F190.F8^[M] do
            if F61 then begin
              F44.dep_00890D00(P);
              FCC.dep_007D5AC0;
              FCC.dep_007D1D34(0);
              FCC.FE8 := 0;
              FCC.dep_007D1AA0(0);
              FCC.dep_007D5A40(dep_004A2144(F44.F1C, 0, F44.F24));
              FCC.dep_007D223C;
              F10C := True;
              F15C := False;
              VA4(F44);
            end else begin
              P.Y := 0;
              if FCC.dep_007D1E20 > 0 then FCC.dep_007D5A8C(FCC.dep_007D1E20 - 1);
              FCC.dep_007D5A40(P);
              FCC.dep_007D223C;
            end;
            Dec(M);
            M := M;
            if M < 0 then Break;
          end;
          if M < 0 then Break;
        end;
        if F190.F8^[dep_007B1F4C - 1].dep_007C7E80 >= 500 then begin
          P := F64;
          if F98 then dep_004A2188(P, (F4.F18.dep_0078EE24 - 0.5) * 2.0 * F90 + P.X, P.Y, (F4.F18.dep_0078EE24 - 0.5) * 2.0 * F94 + P.Z);
          if F61 then begin
            with F190.F8^[dep_007B1F4C - 1] do begin
            F44.dep_00890D00(P);
            FCC.dep_007D5AC0;
            FCC.dep_007D1D34(0);
            FCC.FE8 := 0;
            FCC.dep_007D1AA0(0);
            FCC.dep_007D5A40(dep_004A2144(F44.F1C, 0, F44.F24));
            FCC.dep_007D223C;
            end;
          end else begin
            with F190.F8^[dep_007B1F4C - 1].FCC do begin
            P.Y := 0;
            if dep_007D1E20 > 0 then dep_007D5A8C(dep_007D1E20 - 1);
            dep_007D5A40(P);
            dep_007D223C;
            end;
          end;
        end;
      end;
    end;
    if F61 and (F164 <> nil) then
      for I2 := 0 to dep_007B1F4C - 1 do begin
        G := F10.F8^[I2];
        if G.FCC.F12C >= 0 then begin
          G.F44.dep_00890D00(F164.FCC.dep_007D5D78(G.FCC.F12C));
          G.F15C := False;
          G.dep_007CBA68(True);
        end;
      end;
    Z0 := 0;
    F110 := Z0;
    F114 := Z0;
    dep_007B3C28;
  end;
end;
end.
