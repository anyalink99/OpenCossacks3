unit GB007D383C;
interface
{$G+}
uses GC007D383C;
type
TVec3 = record X, Y, Z: Single; end;
TSet8 = set of 0..7;
TPosObj = class(TObject)
  function dep_00890D28: TVec3;
end;
TCC = class(TObject)
  F4: array[0..60] of Integer;
  FF8: Single;
  FFC, F100, F104, F108: Integer;
  F10C: Single;
  function dep_007D1CF8: Boolean;
end;
TFA4 = class(TObject)
  F4: array[0..60] of Integer;
  FF8: Single;
end;
TF76A8 = class(TObject)
  F4: array[0..61] of Integer;
  FFC: Integer;
end;
TF198 = class(TObject)
  F4, F8, FC: Integer;
  F10: Single;
  procedure dep_0082BC70;
end;
TP = class;
TF8B = class(TObject)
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
  procedure VA4(P: TPosObj); virtual;
end;
TF8 = class(TF8B)
  F4: array[0..15] of Integer;
  F44: TPosObj;
  F48, F4C, F50: Integer;
  F54: TSet8;
  F58: array[0..18] of Integer;
  FA4: TFA4;
  FA8: Integer;
  FAC: TP;
  FB0: array[0..6] of Integer;
  FCC: TCC;
  FD0: array[0..49] of Integer;
  F198: TF198;
  F19C: Boolean;
  function dep_007C770C: Integer;
  function dep_007C772C: Integer;
  function dep_007C76A8: TF76A8;
end;
TP = class(TObject)
  F4: array[0..33] of Integer;
  F8C: Single;
  F90: array[0..6] of Integer;
  FAC: Pointer;
  FB0: array[0..44] of Integer;
  F164: TF8;
  F168: array[0..6] of Integer;
  F184: Boolean;
  F188, F18C: TF8;
end;
TItem = class(TObject)
  F4, F8, FC: Integer;
  F10: Pointer;
end;
TL89 = class(TObject)
  F4, F8, FC: Integer;
  function dep_0089DF30(I: Integer): TItem;
end;
T872 = class(TObject)
  F4, F8: Integer;
  FC: Single;
end;
TFEC = class(TObject)
  F4: array[0..5] of Integer;
  F1C, F20, F24: Single;
  function dep_00872130(I: Integer): T872;
end;
TX = class(TObject)
  F4: Integer;
  F8: TF8;
  FC: TL89;
  F10, F14, F18: Integer;
  F1C: Byte;
  F20: TVec3;
  F2C: Integer;
  F30: Single;
  F34, F38: Integer;
  F3C: Single;
  F40: Integer;
  F44: Integer;
  F48: Boolean;
  F4C: array[0..37] of Integer;
  FE4: Single;
  FE8: Integer;
  FEC: TFEC;
  FF0: Integer;
  FF4, FF8: Single;
  FFC, FFD, FFE: Byte;
  FFF: Byte;
  F100, F104: Integer;
  F108: Boolean;
  F10C: Single;
  F110: Single;
  F114, F115: Boolean;
  procedure dep_007D1618(var D: Double);
  procedure dep_007D0CE0(var D: Double);
  procedure dep_007D14A0(var D: Double);
  procedure dep_007D2998;
  function dep_007D1E2C: Integer;
  procedure dep_007D3D98;
  procedure dep_007D5B88(V: Single);
  procedure sub_007D383C(DT: Double);
end;
procedure dep_004A21B4(var D: TVec3; const S: TVec3);
function dep_005103E0(const A, B: TVec3): Single;
implementation
function TPosObj.dep_00890D28: TVec3; begin end;
function TCC.dep_007D1CF8: Boolean; begin Result := False; end;
procedure TF198.dep_0082BC70; begin end;
procedure TF8B.V00; begin end; procedure TF8B.V01; begin end; procedure TF8B.V02; begin end; procedure TF8B.V03; begin end;
procedure TF8B.V04; begin end; procedure TF8B.V05; begin end; procedure TF8B.V06; begin end; procedure TF8B.V07; begin end;
procedure TF8B.V08; begin end; procedure TF8B.V09; begin end; procedure TF8B.V10; begin end; procedure TF8B.V11; begin end;
procedure TF8B.V12; begin end; procedure TF8B.V13; begin end; procedure TF8B.V14; begin end; procedure TF8B.V15; begin end;
procedure TF8B.V16; begin end; procedure TF8B.V17; begin end; procedure TF8B.V18; begin end; procedure TF8B.V19; begin end;
procedure TF8B.V20; begin end; procedure TF8B.V21; begin end; procedure TF8B.V22; begin end; procedure TF8B.V23; begin end;
procedure TF8B.V24; begin end; procedure TF8B.V25; begin end; procedure TF8B.V26; begin end; procedure TF8B.V27; begin end;
procedure TF8B.V28; begin end; procedure TF8B.V29; begin end; procedure TF8B.V30; begin end; procedure TF8B.V31; begin end;
procedure TF8B.V32; begin end; procedure TF8B.V33; begin end; procedure TF8B.V34; begin end; procedure TF8B.V35; begin end;
procedure TF8B.V36; begin end; procedure TF8B.V37; begin end; procedure TF8B.V38; begin end; procedure TF8B.V39; begin end;
procedure TF8B.V40; begin end;
procedure TF8B.VA4(P: TPosObj); begin end;
function TF8.dep_007C770C: Integer; begin Result := 0; end;
function TF8.dep_007C772C: Integer; begin Result := 0; end;
function TF8.dep_007C76A8: TF76A8; begin Result := nil; end;
function TL89.dep_0089DF30(I: Integer): TItem; begin Result := nil; end;
function TFEC.dep_00872130(I: Integer): T872; begin Result := nil; end;
procedure TX.dep_007D1618(var D: Double); begin end;
procedure TX.dep_007D0CE0(var D: Double); begin end;
procedure TX.dep_007D14A0(var D: Double); begin end;
procedure TX.dep_007D2998; begin end;
function TX.dep_007D1E2C: Integer; begin Result := 0; end;
procedure TX.dep_007D3D98; begin end;
procedure TX.dep_007D5B88(V: Single); begin end;
procedure dep_004A21B4(var D: TVec3; const S: TVec3); begin end;
function dep_005103E0(const A, B: TVec3): Single; begin Result := 0; end;
procedure TX.sub_007D383C(DT: Double);
var
  L4, L8: Single;
  L10: Double;
  V1C, V28: TVec3;
  B: Boolean;
  P: TP;
begin
  if F108 then
    F8.FA4.FF8 := 1;
  B := False;
  L10 := DT + FE4;
  FE4 := 0;
  P := F8.FAC;
  if F48 then
  begin
    if (FFE = 5) and (FFC = 5) and (F10C <> F30) then
    begin
      L4 := F8.dep_007C770C - F8.dep_007C772C;
      L4 := F8.dep_007C76A8.FFC / 1000 * L4;
      if L4 < L10 then
      begin
        FE4 := L4 - L10;
        L10 := L4;
      end;
    end;
    while F48 and (L10 > dep_008F5CC4) and ((Cardinal(F44) < FC.FC) or (F1C = 1)) do
    begin
      B := True;
      P := P;
      dep_004A21B4(V1C, F8.F44.dep_00890D28);
      V1C.Y := 0;
      V28 := F20;
      V28.Y := 0;
      if (FFD = 1) and (FFE = FFC) then
        case FFC of
          1..4: dep_007D1618(L10);
          5: dep_007D0CE0(L10);
          6, 7: dep_007D14A0(L10);
        else
          L10 := 0;
        end
      else
        L10 := 0;
      dep_007D2998;
      dep_004A21B4(V1C, F8.F44.dep_00890D28);
      V1C.Y := 0;
      V28 := F20;
      V28.Y := 0;
      L4 := dep_005103E0(V28, V1C);
      if F8.F19C and (4 in F8.F54) then
        L8 := F8.F198.F10 + dep_008F5CC4
      else if (P = nil) or (FC.FC <= F44) or (FC.dep_0089DF30(F44).F10 = P.FAC) or (dep_007D1E2C = F44) then
        L8 := dep_008F5CC4
      else
        L8 := F3C;
      if L4 < L8 then
      begin
        if (F1C = 0) and (P <> nil) then
          if not ((Cardinal(F44) < FC.FC) and (FC.dep_0089DF30(F44).F10 <> P.FAC) and (dep_007D1E2C <> F44)) then
            Continue;
        if (F1C <> 0) or (P = nil) then
          dep_007D3D98
        else if (Cardinal(F44) < FC.FC) and (FC.dep_0089DF30(F44).F10 <> P.FAC) then
          dep_007D3D98;
      end;
    end;
    if B then
    begin
      FE4 := L10;
      if FEC <> nil then
        if (P <> nil) and (P.F164 = F8) then
        begin
          if (FEC.F24 > dep_008F5CC4) and (FF4 <= FEC.F24) then
            dep_007D5B88(FEC.dep_00872130(0).FC)
          else
            dep_007D5B88(F110);
        end
        else if (P <> nil) and (P.F164 <> nil) then
        begin
          if F114 or P.F184 then
          begin
            if not P.F164.FCC.dep_007D1CF8 then
            begin
              if FF8 > FEC.F24 then
              begin
                F115 := True;
                dep_007D5B88(FEC.F1C);
              end
              else
              begin
                F115 := False;
                dep_007D5B88(F110);
              end;
            end
            else if FF8 > P.F8C then
              if (P.F164.FCC.FF8 > P.F8C) and (P.F164.FCC.F10C > dep_008F5CC4) then
            begin
              F115 := True;
              dep_007D5B88(FF8 * P.F164.FCC.F10C / P.F164.FCC.FF8);
            end;
          end
          else if F115 then
          begin
            dep_007D5B88(F110);
            F115 := False;
          end;
        end;
    end;
  end;
  if B or (4 in F8.F54) then
    with F8 do
    begin
      if F19C then
        F198.dep_0082BC70;
      VA4(F44);
    end;
  if P <> nil then
  begin
    if (P.F188 = nil) or (P.F188.FCC.FF8 > FF8) then
      P.F188 := F8;
    if (P.F18C = nil) or (P.F18C.FCC.FF8 < FF8) then
      P.F18C := F8;
  end;
end;
end.
