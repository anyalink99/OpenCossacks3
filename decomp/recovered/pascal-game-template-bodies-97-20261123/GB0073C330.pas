unit GB0073C330;
interface
type
TV3 = record X, Y, Z: Single; end;
TV4 = record X, Y, Z, W: Single; end;
TPt = record X, Y: Integer; end;
PV3 = ^TV3;
TAx = (axX, axY, axZ);
TAxes = set of TAx;
TR1F0 = record Mode: Byte; Axes: TAxes; Pad: array[0..13] of Byte; end;
TRC0 = record A: array[0..4] of Integer; end;
TR154 = record A: array[0..3] of Integer; end;
TEv1 = procedure(Sender: TObject) of object;
TEv2 = procedure(Sender: TObject; K: Byte) of object;
TGiz = class(TObject)
  procedure dep_00744A0C(const R: TR1F0);
  procedure dep_00744BFC(const R: TR1F0; V: TV3; A: Single);
  procedure dep_00744B50(const R: TR1F0; const V: TV3);
  procedure dep_00744AF8(const R: TR1F0);
end;
TVis = class(TObject)
  Pad0: array[0..$A8-5] of Byte;
  FA8: TEv1;
  procedure v0; virtual; abstract;
  procedure v1; virtual; abstract;
  procedure v2; virtual; abstract;
  procedure v3; virtual; abstract;
  procedure v4; virtual; abstract;
  procedure v5; virtual; abstract;
  procedure v6; virtual; abstract;
  procedure v7; virtual; abstract;
  procedure v8; virtual; abstract;
  procedure v9; virtual; abstract;
  procedure v10; virtual; abstract;
  procedure v11; virtual; abstract;
  procedure v12; virtual; abstract;
  procedure v13; virtual; abstract;
  procedure V38(B: Boolean); virtual; abstract;
end;
TGrid = class(TObject)
  Pad0: array[0..$AC-5] of Byte;
  FAC: TV3;
  FB8: TV3;
  procedure dep_00765AF0(const V: TV3; var P: TPt);
  procedure dep_00764E04(A, B: Integer; C: Integer);
  procedure dep_00764F38(X, Z: Single);
end;
TTer = class(TObject)
  procedure dep_0080EF04(const R: TRC0; B: Boolean; X, Y: Single);
  procedure dep_0080EE48(A, B: Byte; C, D: Single; const E: TR154; F, G: Byte; H: Single);
  procedure dep_0080F5DC(A, B: Integer; C, D: Byte; E: Single);
  procedure dep_0080F4A8(A, B: Integer; C, D: Byte; E: Single);
  procedure dep_0080F848(A, B: Integer; C, D: Byte);
  procedure dep_0080F978(A, B: Integer; C, D: Byte; E: Single);
  procedure dep_0080F710(A, B: Integer; C, D, E: Byte);
end;
TMap = class(TObject)
  F4: Integer;
  F8: Integer;
  procedure dep_007D9374(const V: TV3; var P: TPt);
  procedure dep_007D77BC(A, B: Integer; C: Integer);
end;
TCam = class(TObject)
  function dep_004CA428: TV4;
  procedure dep_007A5C58(S: Single);
  procedure dep_007A5C98(S: Single);
  procedure dep_007A5D0C(S: Single);
  procedure dep_004CE7FC(S: Single);
  procedure dep_004CE6A4(A, B: Single);
end;
TE = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: string;
  Pad1: array[0..$2C-$10-1] of Byte;
  F2C: Boolean;
  F2D: Boolean;
  procedure dep_0078E444(B: Boolean);
end;
TS = class(TObject)
  Pad0: array[0..$1C-5] of Byte;
  F1C: Integer;
  F20: Integer;
  Pad1: array[0..$70-$24-1] of Byte;
  F70: Single;
  procedure dep_0075C31C(E: TE; B: Boolean; S: Single);
  procedure dep_0075C228(E: TE; B: Boolean; S: Single);
end;
TO168 = class(TObject)
  function dep_0075D11C(Id: Integer): TS;
end;
TO50 = class(TObject)
  Pad0: array[0..$168-5] of Byte;
  F168: TO168;
end;
TO44 = class(TObject)
  function dep_00890D28: TV3;
  procedure dep_00890D00(const V: TV3);
end;
TO80 = class(TObject)
  Pad0: array[0..$44-5] of Byte;
  F44: TO44;
end;
TO20 = class(TObject)
  function dep_0080C680(Id: Integer): TO80;
end;
TO5C = class(TObject)
  Pad0: array[0..$20-5] of Byte;
  F20: TO20;
end;
TO60 = class(TObject)
  function dep_0078F90C(const S: string): TE;
  function dep_0078FE38: TE;
end;
TO144 = class(TObject)
  Pad0: array[0..$104-5] of Byte;
  F104: Boolean;
  procedure dep_00778268;
end;
TO71 = class(TObject)
  Pad0: array[0..$144-5] of Byte;
  F144: TO144;
end;
TOw = class(TObject)
  Pad0: array[0..$48-5] of Byte;
  F48: string;
  Pad1: array[0..3] of Byte;
  F50: TO50;
  Pad2: array[0..$5C-$54-1] of Byte;
  F5C: TO5C;
  F60: TO60;
  function dep_00710280: TCam;
  function dep_007101F0: TO71;
end;
TG = class(TObject)
  F4: TOw;
  Pad0: array[0..3] of Byte;
  FC: Byte;
  Pad1: array[0..$50-$D-1] of Byte;
  F50: Byte;
  Pad2: array[0..2] of Byte;
  F54: Single;
  F58: Single;
  F5C: Single;
  F60: Single;
  F64: Single;
  F68: Single;
  Pad3: array[0..$B8-$6C-1] of Byte;
  FB8: Single;
  FBC: Single;
  FC0: TRC0;
  FD4: Byte;
  FD5: Boolean;
  Pad4: array[0..1] of Byte;
  FD8: Byte;
  Pad5: array[0..2] of Byte;
  FDC: Integer;
  FE0: Integer;
  FE4: Byte;
  Pad6: array[0..2] of Byte;
  FE8: Byte;
  Pad7: array[0..2] of Byte;
  FEC: Single;
  FF0: Byte;
  PadK: array[0..2] of Byte;
  FF4: Single;
  FF8: Single;
  FFC: Integer;
  F100: Single;
  F104: Boolean;
  Pad8: array[0..2] of Byte;
  F108: Single;
  F10C: Single;
  F110: Single;
  F114: Boolean;
  F115: Boolean;
  Pad9: array[0..1] of Byte;
  F118: Single;
  F11C: Single;
  F120: Integer;
  PadA: array[0..$130-$124-1] of Byte;
  F130: Single;
  F134: Single;
  F138: Integer;
  F13C: Single;
  F140: Single;
  F144: Byte;
  PadB: array[0..2] of Byte;
  F148: Byte;
  PadC: array[0..2] of Byte;
  F14C: Single;
  F150: Byte;
  F151: Byte;
  PadD: array[0..1] of Byte;
  F154: TR154;
  PadE: array[0..$1D0-$164-1] of Byte;
  F1D0: Byte;
  F1D1: Byte;
  PadF: array[0..$1D8-$1D2-1] of Byte;
  F1D8: TEv2;
  PadG: array[0..$1E8-$1E0-1] of Byte;
  F1E8: TEv1;
  F1F0: TR1F0;
  PadH: array[0..$278-$200-1] of Byte;
  F278: TV3;
  F284: TV3;
  F290: TV3;
  F29C: TV3;
  PadI: array[0..$2D0-$2A8-1] of Byte;
  F2D0: TV3;
  F2DC: Byte;
  PadJ: array[0..2] of Byte;
  F2E0: TV3;
  function dep_0073DC1C(F: Byte): Boolean;
  procedure dep_0073DBF4(F: Byte);
  function dep_0073E6C4: TGiz;
  procedure dep_0073ECE0;
  procedure dep_0073EDBC;
  procedure dep_0073DC0C;
  function dep_0073EA34: TVis;
  procedure dep_0073E954;
  procedure dep_0073E750;
  procedure dep_0073E8E4;
  procedure dep_0073E6C0(B: Boolean);
  procedure dep_0073E674;
  procedure dep_0073E8C0(Sender: TObject);
  function dep_0073EA20: TGrid;
  procedure dep_0073EB8C;
  function dep_0073EA00: TTer;
  function dep_0073EA14: TMap;
  procedure sub_0073C330(Sender: TObject; const DeltaTime, NewTime: Double);
end;
var
  dep_008FCB58: ^Single;
function dep_004A572C(const P, N: TV3): TV4;
function dep_004A215C(const V: TV4): TV3;
function dep_00510528(const A, B: TV3): TV3;
function dep_004A7C6C(const A, B: TV3; const Pl: TV4; var R: TV3): Integer;
function dep_004A3308(const V: TV3): TV3;
function dep_004A3528(const A, B: TV3): Single;
function dep_004A67B8(S: Single): Single;
function dep_004A2A60(const A, B: TV3): TV3;
function dep_004A29D0(const A, B: TV3): Single;
function dep_004A2338(const A, B: TV3): TV3;
procedure dep_004A5784(const A, B, C: TV3; var Pl: TV4);
procedure dep_004A7890(const A, B, C: TV4; var R: TV3);
function dep_004A368C(const V: TV3; S: Single): TV3;
function dep_004A6A5C(S: Single): Integer;
function dep_004A64E4(A, B, C: Single): Single;
function dep_004A2144(X, Y, Z: Single): TV3;
implementation
function dep_004A572C(const P, N: TV3): TV4; begin end;
function dep_004A215C(const V: TV4): TV3; begin end;
function dep_00510528(const A, B: TV3): TV3; begin end;
function dep_004A7C6C(const A, B: TV3; const Pl: TV4; var R: TV3): Integer; begin Result := 0; end;
function dep_004A3308(const V: TV3): TV3; begin end;
function dep_004A3528(const A, B: TV3): Single; begin Result := 0; end;
function dep_004A67B8(S: Single): Single; begin Result := 0; end;
function dep_004A2A60(const A, B: TV3): TV3; begin end;
function dep_004A29D0(const A, B: TV3): Single; begin Result := 0; end;
function dep_004A2338(const A, B: TV3): TV3; begin end;
procedure dep_004A5784(const A, B, C: TV3; var Pl: TV4); begin end;
procedure dep_004A7890(const A, B, C: TV4; var R: TV3); begin end;
function dep_004A368C(const V: TV3; S: Single): TV3; begin end;
function dep_004A6A5C(S: Single): Integer; begin Result := 0; end;
function dep_004A64E4(A, B, C: Single): Single; begin Result := 0; end;
function dep_004A2144(X, Y, Z: Single): TV3; begin end;
procedure TGiz.dep_00744A0C(const R: TR1F0); begin end;
procedure TGiz.dep_00744BFC(const R: TR1F0; V: TV3; A: Single); begin end;
procedure TGiz.dep_00744B50(const R: TR1F0; const V: TV3); begin end;
procedure TGiz.dep_00744AF8(const R: TR1F0); begin end;
procedure TGrid.dep_00765AF0(const V: TV3; var P: TPt); begin end;
procedure TGrid.dep_00764E04(A, B: Integer; C: Integer); begin end;
procedure TGrid.dep_00764F38(X, Z: Single); begin end;
procedure TTer.dep_0080EF04(const R: TRC0; B: Boolean; X, Y: Single); begin end;
procedure TTer.dep_0080EE48(A, B: Byte; C, D: Single; const E: TR154; F, G: Byte; H: Single); begin end;
procedure TTer.dep_0080F5DC(A, B: Integer; C, D: Byte; E: Single); begin end;
procedure TTer.dep_0080F4A8(A, B: Integer; C, D: Byte; E: Single); begin end;
procedure TTer.dep_0080F848(A, B: Integer; C, D: Byte); begin end;
procedure TTer.dep_0080F978(A, B: Integer; C, D: Byte; E: Single); begin end;
procedure TTer.dep_0080F710(A, B: Integer; C, D, E: Byte); begin end;
procedure TMap.dep_007D9374(const V: TV3; var P: TPt); begin end;
procedure TMap.dep_007D77BC(A, B: Integer; C: Integer); begin end;
function TCam.dep_004CA428: TV4; begin end;
procedure TCam.dep_007A5C58(S: Single); begin end;
procedure TCam.dep_007A5C98(S: Single); begin end;
procedure TCam.dep_007A5D0C(S: Single); begin end;
procedure TCam.dep_004CE7FC(S: Single); begin end;
procedure TCam.dep_004CE6A4(A, B: Single); begin end;
procedure TE.dep_0078E444(B: Boolean); begin end;
procedure TS.dep_0075C31C(E: TE; B: Boolean; S: Single); begin end;
procedure TS.dep_0075C228(E: TE; B: Boolean; S: Single); begin end;
function TO168.dep_0075D11C(Id: Integer): TS; begin Result := nil; end;
function TO44.dep_00890D28: TV3; begin end;
procedure TO44.dep_00890D00(const V: TV3); begin end;
function TO20.dep_0080C680(Id: Integer): TO80; begin Result := nil; end;
function TO60.dep_0078F90C(const S: string): TE; begin Result := nil; end;
function TO60.dep_0078FE38: TE; begin Result := nil; end;
procedure TO144.dep_00778268; begin end;
function TOw.dep_00710280: TCam; begin Result := nil; end;
function TOw.dep_007101F0: TO71; begin Result := nil; end;
function TG.dep_0073DC1C(F: Byte): Boolean; begin Result := False; end;
procedure TG.dep_0073DBF4(F: Byte); begin end;
function TG.dep_0073E6C4: TGiz; begin Result := nil; end;
procedure TG.dep_0073ECE0; begin end;
procedure TG.dep_0073EDBC; begin end;
procedure TG.dep_0073DC0C; begin end;
function TG.dep_0073EA34: TVis; begin Result := nil; end;
procedure TG.dep_0073E954; begin end;
procedure TG.dep_0073E750; begin end;
procedure TG.dep_0073E8E4; begin end;
procedure TG.dep_0073E6C0(B: Boolean); begin end;
procedure TG.dep_0073E674; begin end;
procedure TG.dep_0073E8C0(Sender: TObject); begin end;
function TG.dep_0073EA20: TGrid; begin Result := nil; end;
procedure TG.dep_0073EB8C; begin end;
function TG.dep_0073EA00: TTer; begin Result := nil; end;
function TG.dep_0073EA14: TMap; begin Result := nil; end;
procedure TG.sub_0073C330(Sender: TObject; const DeltaTime, NewTime: Double);
var
  P: TPt;
  I: Integer;
  PA: TPt absolute P;
  IA: Integer absolute I;
  S10: Single;
  S14: Single;
  V24: TV3;
  V30: TV3;
  Pl40: TV4;
  Pl50: TV4;
  Pl60: TV4;
  Pl70: TV4;
  V7C: TV3;
  V88: TV3;
  V94: TV3;
  VA0: TV3;
  J: Integer;
  O: TO80;
  E: TE;
  S: TS;
begin
  if dep_0073DC1C(1) then begin
    if F2DC = 1 then begin
      F2DC := 2;
      dep_0073E6C4.dep_00744A0C(F1F0);
    end;
    if F2DC = 2 then begin
      Pl50 := dep_004A572C(F278, F284);
      Pl60 := dep_004A572C(F278, F290);
      Pl70 := dep_004A572C(F278, F29C);
      V7C := dep_004A215C(F4.dep_00710280.dep_004CA428);
      V88 := dep_00510528(V7C, F2D0);
      if F1F0.Mode = 2 then begin
        if [axX] = F1F0.Axes then begin
          if dep_004A7C6C(V7C, V88, Pl50, V30) = 1 then begin
            V94 := dep_00510528(V30, F278);
            VA0 := dep_004A3308(F2E0);
            S14 := dep_004A67B8(dep_004A3528(V94, VA0));
            if dep_004A29D0(dep_004A2A60(V94, VA0), F284) < 0 then
              S14 := dep_008FCB58^ * 2 - S14;
            dep_0073E6C4.dep_00744BFC(F1F0, F284, S14);
          end;
        end else if [axY] = F1F0.Axes then begin
          if dep_004A7C6C(V7C, V88, Pl60, V30) = 1 then begin
            V94 := dep_00510528(V30, F278);
            VA0 := dep_004A3308(F2E0);
            S14 := dep_004A67B8(dep_004A3528(V94, VA0));
            if dep_004A29D0(dep_004A2A60(V94, VA0), F290) < 0 then
              S14 := dep_008FCB58^ * 2 - S14;
            dep_0073E6C4.dep_00744BFC(F1F0, F290, S14);
          end;
        end else if [axZ] = F1F0.Axes then begin
          if dep_004A7C6C(V7C, V88, Pl70, V30) = 1 then begin
            V94 := dep_00510528(V30, F278);
            VA0 := dep_004A3308(F2E0);
            S14 := dep_004A67B8(dep_004A3528(V94, VA0));
            if dep_004A29D0(dep_004A2A60(V94, VA0), F29C) < 0 then
              S14 := dep_008FCB58^ * 2 - S14;
            dep_0073E6C4.dep_00744BFC(F1F0, F29C, S14);
          end;
        end;
      end else if F1F0.Mode = 1 then begin
        if [axX] = F1F0.Axes then begin
          if Abs(dep_004A29D0(F290, V88)) > Abs(dep_004A29D0(F29C, V88)) then
            dep_004A5784(F2D0, V7C, dep_004A2338(V7C, F29C), Pl40)
          else
            dep_004A5784(F2D0, V7C, dep_004A2338(V7C, F290), Pl40);
          dep_004A7890(Pl60, Pl70, Pl40, V30);
          S10 := dep_004A29D0(F2E0, F284);
          dep_0073E6C4.dep_00744B50(F1F0, dep_004A2338(V30, dep_004A368C(F284, S10)));
        end else if [axY] = F1F0.Axes then begin
          if Abs(dep_004A29D0(F284, V88)) > Abs(dep_004A29D0(F29C, V88)) then
            dep_004A5784(F2D0, V7C, dep_004A2338(V7C, F29C), Pl40)
          else
            dep_004A5784(F2D0, V7C, dep_004A2338(V7C, F284), Pl40);
          dep_004A7890(Pl50, Pl70, Pl40, V30);
          S10 := dep_004A29D0(F2E0, F290);
          dep_0073E6C4.dep_00744B50(F1F0, dep_004A2338(V30, dep_004A368C(F290, S10)));
        end else if [axZ] = F1F0.Axes then begin
          if Abs(dep_004A29D0(F290, V88)) > Abs(dep_004A29D0(F284, V88)) then
            dep_004A5784(F2D0, V7C, dep_004A2338(V7C, F284), Pl40)
          else
            dep_004A5784(F2D0, V7C, dep_004A2338(V7C, F290), Pl40);
          dep_004A7890(Pl50, Pl60, Pl40, V30);
          S10 := dep_004A29D0(F2E0, F29C);
          dep_0073E6C4.dep_00744B50(F1F0, dep_004A2338(V30, dep_004A368C(F29C, S10)));
        end else if [axX, axY] = F1F0.Axes then begin
          if dep_004A7C6C(V7C, V88, Pl70, V30) = 1 then
            dep_0073E6C4.dep_00744B50(F1F0, dep_004A2338(V30, F2E0));
        end else if [axX, axZ] = F1F0.Axes then begin
          if dep_004A7C6C(V7C, V88, Pl60, V30) = 1 then
            dep_0073E6C4.dep_00744B50(F1F0, dep_004A2338(V30, F2E0));
        end else if [axY, axZ] = F1F0.Axes then begin
          if dep_004A7C6C(V7C, V88, Pl50, V30) = 1 then
            dep_0073E6C4.dep_00744B50(F1F0, dep_004A2338(V30, F2E0));
        end else if [axX, axY, axZ] = F1F0.Axes then
          dep_0073E6C4.dep_00744B50(F1F0, dep_004A2338(F2D0, F2E0));
      end;
    end else if F2DC = 3 then begin
      F2DC := 0;
      dep_0073DBF4(1);
      dep_0073E6C4.dep_00744AF8(F1F0);
    end;
  end else if dep_0073DC1C(8) then begin
    dep_0073ECE0;
    dep_0073DC0C;
  end else if dep_0073DC1C(9) then begin
    dep_0073EDBC;
    dep_0073DC0C;
  end else if dep_0073DC1C(2) then begin
    if F50 = 1 then begin
      dep_0073EA34.V38(True);
      dep_0073EA34.FA8 := dep_0073E8C0;
      dep_0073E954;
      F50 := 2;
      dep_0073E750;
    end else if F50 = 2 then begin
      dep_0073E954;
      dep_0073E8E4;
    end else if F50 = 3 then begin
      F50 := 0;
      dep_0073E954;
      dep_0073E8E4;
    end else if F50 = 0 then begin
      dep_0073EA34.V38(False);
      dep_0073DBF4(2);
      if FC = 8 then begin
        if Assigned(F1E8) then F1E8(Self);
        dep_0073E6C0(False);
      end else begin
        if Assigned(F1D8) then F1D8(Self, 3);
        dep_0073E750;
      end;
      dep_0073E674;
    end;
  end else if dep_0073DC1C(12) then begin
    O := F4.F5C.F20.dep_0080C680(F120);
    if O <> nil then begin
      V24 := O.F44.dep_00890D28;
      V24.X := F118;
      V24.Z := F11C;
      O.F44.dep_00890D00(V24);
    end;
    dep_0073DBF4(12);
  end else if dep_0073DC1C(14) then begin
    E := F4.F60.dep_0078F90C(F4.F48);
    if E = nil then begin
      E := F4.F60.dep_0078FE38;
      E.FC := F4.F48;
      E.dep_0078E444(False);
      E.F2C := False;
      E.F2D := False;
    end;
    S := F4.F50.F168.dep_0075D11C(F138);
    if S <> nil then begin
      if F115 then
        S.dep_0075C31C(E, True, dep_004A64E4(F130, F134, S.F70))
      else
        S.dep_0075C228(E, True, dep_004A64E4(F130, F134, S.F70));
      dep_0073EA20.FAC := dep_004A2144(dep_004A6A5C(F130 - S.F1C / 2), 0, -dep_004A6A5C(F134 - S.F20 / 2));
      dep_0073EA20.FB8 := dep_004A2144(dep_0073EA20.FAC.X + S.F1C - 2, 0, dep_0073EA20.FAC.Z - S.F20 + 2);
    end;
    if F4.dep_007101F0.F144.F104 then
      F4.dep_007101F0.F144.dep_00778268;
    dep_0073DBF4(14);
  end else begin
    if dep_0073DC1C(3) then begin
      F4.dep_00710280.dep_007A5C58(F54);
      F4.dep_00710280.dep_007A5C98(F5C);
      dep_0073DBF4(3);
    end;
    if dep_0073DC1C(4) then begin
      F4.dep_00710280.dep_007A5D0C(F58);
      dep_0073DBF4(4);
    end;
    if dep_0073DC1C(5) then begin
      F4.dep_00710280.dep_004CE7FC(F60);
      dep_0073DBF4(5);
    end;
    if dep_0073DC1C(6) then begin
      F4.dep_00710280.dep_004CE6A4(-F68 * 0.5, F64 * 0.5);
      dep_0073DBF4(6);
    end;
    if dep_0073DC1C(7) then begin
      dep_0073EB8C;
      dep_0073DBF4(7);
    end;
    if dep_0073DC1C(10) then begin
      if FD5 then begin
        dep_0073EA00.dep_0080EF04(FC0, False, FB8, FBC);
        dep_0073EA00.dep_0080EF04(FC0, True, FB8, FBC);
      end else
        dep_0073EA00.dep_0080EF04(FC0, True, FB8, FBC);
      dep_0073DBF4(10);
    end;
    if dep_0073DC1C(16) then begin
      dep_0073EA00.dep_0080EE48(F151, F150, F13C, F140, F154, F144, F148, F14C);
      dep_0073DBF4(16);
    end;
    if dep_0073DC1C(11) then begin
      if FD8 = 2 then dep_0073EA00.dep_0080F5DC(FDC, FE0, FE4, FE8, FEC)
      else if FD8 = 1 then dep_0073EA00.dep_0080F4A8(FDC, FE0, FE4, FE8, FEC)
      else if FD8 = 3 then dep_0073EA00.dep_0080F848(FDC, FE0, FE4, FE8)
      else if FD8 = 5 then dep_0073EA00.dep_0080F978(FDC, FE0, FE4, FE8, FEC * 100)
      else if FD8 = 4 then dep_0073EA00.dep_0080F710(FDC, FE0, FE4, FE8, FF0);
      dep_0073DBF4(11);
    end;
    if dep_0073DC1C(15) then begin
      V24.X := F108;
      V24.Y := 0;
      V24.Z := F10C;
      dep_0073EA20.dep_00765AF0(V24, P);
      if F1D1 = 1 then begin
        if F114 then begin
          for I := -dep_004A6A5C(F110) to dep_004A6A5C(F110) do
            for J := -dep_004A6A5C(F110) to dep_004A6A5C(F110) do
              if (I * I + J * J < F110 * F110) then
                dep_0073EA20.dep_00764E04(P.Y + I, P.X + J, 1);
        end else
          for I := -dep_004A6A5C(F110) to dep_004A6A5C(F110) do
            for J := -dep_004A6A5C(F110) to dep_004A6A5C(F110) do
              dep_0073EA20.dep_00764E04(P.Y + I, P.X + J, 1);
      end else if F1D1 = 2 then begin
        if F114 then begin
          for I := -dep_004A6A5C(F110) to dep_004A6A5C(F110) do
            for J := -dep_004A6A5C(F110) to dep_004A6A5C(F110) do
              if (I * I + J * J < F110 * F110) then
                dep_0073EA20.dep_00764E04(P.Y + I, P.X + J, 0);
        end else
          for I := -dep_004A6A5C(F110) to dep_004A6A5C(F110) do
            for J := -dep_004A6A5C(F110) to dep_004A6A5C(F110) do
              dep_0073EA20.dep_00764E04(P.Y + I, P.X + J, 0);
      end else
        dep_0073EA20.dep_00764F38(V24.X, V24.Z);
      dep_0073DBF4(15);
    end;
    if dep_0073DC1C(13) then begin
      V24.X := FF4;
      V24.Y := 0;
      V24.Z := FF8;
      dep_0073EA14.dep_007D9374(V24, P);
      if F1D0 = 1 then begin
        if F104 then begin
          for I := -dep_004A6A5C(F100) to dep_004A6A5C(F100) do
            for J := -dep_004A6A5C(F100) to dep_004A6A5C(F100) do
              if (P.Y + I >= 0) and (dep_0073EA14.F8 > P.Y + I) and (P.X + J >= 0) and (dep_0073EA14.F4 > P.X + J) and (I * I + J * J < F100 * F100) then
                dep_0073EA14.dep_007D77BC(P.Y + I, P.X + J, FFC);
        end else
          for I := -dep_004A6A5C(F100) to dep_004A6A5C(F100) do
            for J := -dep_004A6A5C(F100) to dep_004A6A5C(F100) do
              if (P.Y + I >= 0) and (dep_0073EA14.F8 > P.Y + I) and (P.X + J >= 0) and (dep_0073EA14.F4 > P.X + J) then
                dep_0073EA14.dep_007D77BC(P.Y + I, P.X + J, FFC);
      end else if F1D0 = 2 then begin
        if F104 then begin
          for I := -dep_004A6A5C(F100) to dep_004A6A5C(F100) do
            for J := -dep_004A6A5C(F100) to dep_004A6A5C(F100) do
              if (P.Y + I >= 0) and (dep_0073EA14.F8 > P.Y + I) and (P.X + J >= 0) and (dep_0073EA14.F4 > P.X + J) and (I * I + J * J < F100 * F100) then
                dep_0073EA14.dep_007D77BC(P.Y + I, P.X + J, 0);
        end else
          for I := -dep_004A6A5C(F100) to dep_004A6A5C(F100) do
            for J := -dep_004A6A5C(F100) to dep_004A6A5C(F100) do
              if (P.Y + I >= 0) and (dep_0073EA14.F8 > P.Y + I) and (P.X + J >= 0) and (dep_0073EA14.F4 > P.X + J) then
                dep_0073EA14.dep_007D77BC(P.Y + I, P.X + J, 0);
      end;
      dep_0073DBF4(13);
    end;
  end;
end;
end.
