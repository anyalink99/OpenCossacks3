unit GB007C3DC0a3;
interface
type
TV4 = array[0..3] of Single; PV4 = ^TV4;
TR16 = record A: Double; B: Double; end;
TSt8 = set of 0..7;
TSt32 = set of 0..31;
TSt = class Pad0: array[0..$2B] of Byte; F30: Boolean;
  function dep_0085AAE4: Boolean;
  procedure dep_0085B184(I: Integer);
  function dep_0085AF74(I: Integer): Integer; end;
TO90 = class procedure dep_0085A694(X: TObject); end;
TO1A0 = class Pad0: array[0..$8B] of Byte; F90: TO90; end;
TGS = class Pad0: array[0..$103] of Byte; F108: TSt32;
  procedure dep_0088F1B8(St: TSt; var P; S: TObject);
  procedure dep_0088F244(St: TSt; var P);
  procedure dep_0088F148(E: Byte);
  procedure dep_0088F0F0(E: Byte);
  procedure dep_0088F9FC;
  function dep_0088F1A0: TO1A0; end;
TG = class;
TRC = record Pad0: array[0..7] of Byte; F8: TV4; Pad1: array[0..$2F] of Byte; F48: TG; Pad2: array[0..$17] of Byte; F64: TGS; Pad3: array[0..$99] of Byte; F102: Boolean; end;
TG18 = class Pad0: array[0..$1B] of Byte; F20: Byte; end;
TG80 = class procedure dep_004EEC6C(var P: TRC);
  procedure dep_004EECC8(var P: TRC); end;
TG = class Pad0: array[0..$13] of Byte; F18: TG18; Pad1: array[0..$63] of Byte; F80: TG80;
  procedure dep_004F00DC(var P: TRC);
  procedure dep_004F025C(var P: TRC); end;
TE = class F4: Integer; Pad0: array[0..3] of Byte; FC: Integer; Pad1: Byte; F11: Boolean; end;
TL14_4 = class Pad0: array[0..$24] of Byte; F29: Boolean; Pad1: array[0..5] of Byte; F30: Single; end;
TL14 = class F4: TL14_4;
  function dep_0054762C(S: Single): TE;
  function dep_00547640(S: Single): TE;
  function dep_00547668: TG; end;
TL10_8 = class procedure dep_0055DC74(var P: TRC; X: PV4; const V: TV4; S: Single); end;
TL10 = class F4: Integer; F8: TL10_8; Pad0: array[0..7] of Byte; F14: Single; end;
TLP17C = class procedure dep_0055B948;
  procedure dep_0055B954(var P: TRC);
  procedure dep_0055B988(var P: TRC); end;
TLP8 = class Pad0: array[0..$177] of Byte; F17C: TLP17C;
  procedure dep_00566078(var P: TRC; B: Integer);
  procedure dep_00566E78(var P: TRC); end;
TLP = class F4: Integer; F8: TLP8; FC: TG; Pad0: array[0..3] of Byte; F14: Single; Pad1: array[0..3] of Byte; F1C: Single; F20: Single; F24: Single; end;
TR56 = class function dep_00562394: Integer; end;
TA0 = class Pad0: array[0..$15F] of Byte; F164: Single; Pad1: array[0..$27] of Byte; F190: Single;
  function dep_005658F4(X: TObject; S: Single): TR56;
  procedure dep_005524C0(var D: Double);
  procedure dep_005661A0(var P: TRC; X: Pointer); end;
TS18 = class Pad0: array[0..$9B] of Byte; FA0: TA0; FA4: TObject; FA8: Integer; Pad1: array[0..$5B] of Byte; F108: Double; F110: Double; F118: Double;
  procedure dep_00568A78;
  procedure dep_00568920;
  procedure dep_00569104(var P: TRC; S: Single); end;
TF50 = class function dep_00890BF0: Single; end;
TY = class Pad0: array[0..$18B] of Byte; F190: TSt; end;
TX = class Pad0: array[0..$53] of Byte; F58: TY; end;
TF68 = class procedure dep_0050B6D4(var R: TR16); end;
TF5C = class Pad0: array[0..$4B] of Byte; F50: TObject; Pad1: array[0..$13] of Byte; F68: TF68; end;
TF98 = class Pad0: array[0..$4F] of Byte; F54: TLP; F58: TL10; F5C: TL14; end;
TFC83C = class Pad0: array[0..$C] of Byte; F11: Byte; end;
TFC8 = class Pad0: array[0..$37] of Byte; F3C: TFC83C; end;
TCC = class procedure dep_004CCF70(var P: TRC);
  procedure dep_004CCFBC(var P: TRC);
  procedure dep_004CCD2C(X: TObject; var P: TRC);
  procedure dep_004CCD80(X: TObject; var P: TRC); end;
TC94 = class procedure V00; virtual; abstract;
  procedure V04; virtual; abstract;
  procedure V08; virtual; abstract;
  procedure V0C; virtual; abstract;
  procedure V10; virtual; abstract;
  procedure V14; virtual; abstract;
  procedure V18; virtual; abstract;
  procedure V1C; virtual; abstract;
  procedure V20; virtual; abstract;
  procedure V24; virtual; abstract;
  procedure V28; virtual; abstract;
  procedure V2C; virtual; abstract;
  procedure V30; virtual; abstract;
  procedure V34; virtual; abstract;
  procedure V38; virtual; abstract;
  procedure V3C; virtual; abstract;
  procedure V40; virtual; abstract;
  procedure V44; virtual; abstract;
  procedure V48; virtual; abstract;
  procedure V4C; virtual; abstract;
  procedure V50; virtual; abstract;
  procedure V54; virtual; abstract;
  procedure V58; virtual; abstract;
  procedure V5C; virtual; abstract;
  procedure V60; virtual; abstract;
  procedure V64; virtual; abstract;
  procedure V68; virtual; abstract;
  procedure V6C; virtual; abstract;
  procedure V70; virtual; abstract;
  procedure V74; virtual; abstract;
  procedure V78; virtual; abstract;
  procedure V7C; virtual; abstract;
  procedure V80; virtual; abstract;
  procedure V84; virtual; abstract;
  procedure V88; virtual; abstract;
  procedure V8C; virtual; abstract;
  procedure V90; virtual; abstract;
  procedure V94(var P: TRC); virtual; abstract; end;
TS = class Pad0: array[0..$37] of Byte; F3C: TSt8; Pad1: array[0..$12] of Byte; F50: TF50; Pad2: array[0..3] of Byte; F58: TX; F5C: TF5C; Pad3: array[0..$37] of Byte; F98: TF98; Pad4: array[0..3] of Byte; FA0: Boolean; Pad5: array[0..2] of Byte; FA4: TS18; Pad6: array[0..$1F] of Byte; FC8: TFC8; Pad7: array[0..$7B] of Byte; F148: Double; Pad8: array[0..$2F] of Byte; F180: TLP; F184: TL14; Pad9: array[0..$B] of Byte; F194: TObject;
  function dep_007CFD08: TS;
  function dep_004CA480: PV4;
  function dep_004CA154: Pointer;
  function dep_004CC458: Boolean;
  function dep_004CC430: TCC;
  procedure dep_007CBFE4;
  procedure dep_004CBB74(var R: TR16);
  function dep_004C9D90: Integer;
  function dep_004C9D70(I: Integer): TC94;
  procedure sub_007C3DC0(var P1: TRC); end;
function dep_004A396C(const A, B: TV4): Single;
procedure dep_004A257C(const A, B: TV4; var R: TV4);
procedure dep_004AFDCC; stdcall;
procedure dep_004AFD7C(P: Pointer); stdcall;
procedure dep_004AFDBC; stdcall;
implementation
function dep_004A396C(const A, B: TV4): Single; begin Result := 0; end;
procedure dep_004A257C(const A, B: TV4; var R: TV4); begin end;
procedure dep_004AFDCC; stdcall; begin end;
procedure dep_004AFD7C(P: Pointer); stdcall; begin end;
procedure dep_004AFDBC; stdcall; begin end;
function TSt.dep_0085AAE4: Boolean; begin end;
procedure TSt.dep_0085B184(I: Integer); begin end;
function TSt.dep_0085AF74(I: Integer): Integer; begin end;
procedure TO90.dep_0085A694(X: TObject); begin end;
procedure TGS.dep_0088F1B8(St: TSt; var P; S: TObject); begin end;
procedure TGS.dep_0088F244(St: TSt; var P); begin end;
procedure TGS.dep_0088F148(E: Byte); begin end;
procedure TGS.dep_0088F0F0(E: Byte); begin end;
procedure TGS.dep_0088F9FC; begin end;
function TGS.dep_0088F1A0: TO1A0; begin end;
procedure TG80.dep_004EEC6C(var P: TRC); begin end;
procedure TG80.dep_004EECC8(var P: TRC); begin end;
procedure TG.dep_004F00DC(var P: TRC); begin end;
procedure TG.dep_004F025C(var P: TRC); begin end;
function TL14.dep_0054762C(S: Single): TE; begin end;
function TL14.dep_00547640(S: Single): TE; begin end;
function TL14.dep_00547668: TG; begin end;
procedure TL10_8.dep_0055DC74(var P: TRC; X: PV4; const V: TV4; S: Single); begin end;
procedure TLP17C.dep_0055B948; begin end;
procedure TLP17C.dep_0055B954(var P: TRC); begin end;
procedure TLP17C.dep_0055B988(var P: TRC); begin end;
procedure TLP8.dep_00566078(var P: TRC; B: Integer); begin end;
procedure TLP8.dep_00566E78(var P: TRC); begin end;
function TR56.dep_00562394: Integer; begin end;
function TA0.dep_005658F4(X: TObject; S: Single): TR56; begin end;
procedure TA0.dep_005524C0(var D: Double); begin end;
procedure TA0.dep_005661A0(var P: TRC; X: Pointer); begin end;
procedure TS18.dep_00568A78; begin end;
procedure TS18.dep_00568920; begin end;
procedure TS18.dep_00569104(var P: TRC; S: Single); begin end;
function TF50.dep_00890BF0: Single; begin end;
procedure TF68.dep_0050B6D4(var R: TR16); begin end;
procedure TCC.dep_004CCF70(var P: TRC); begin end;
procedure TCC.dep_004CCFBC(var P: TRC); begin end;
procedure TCC.dep_004CCD2C(X: TObject; var P: TRC); begin end;
procedure TCC.dep_004CCD80(X: TObject; var P: TRC); begin end;
function TS.dep_007CFD08: TS; begin end;
function TS.dep_004CA480: PV4; begin end;
function TS.dep_004CA154: Pointer; begin end;
function TS.dep_004CC458: Boolean; begin end;
function TS.dep_004CC430: TCC; begin end;
procedure TS.dep_007CBFE4; begin end;
procedure TS.dep_004CBB74(var R: TR16); begin end;
function TS.dep_004C9D90: Integer; begin end;
function TS.dep_004C9D70(I: Integer): TC94; begin end;
procedure TS.sub_007C3DC0(var P1: TRC);
var
  Dist: Single;
  LM: Integer;
  Old: TA0;
  Flag, Flag2: Boolean;
  L10: TL10;
  L14: TL14;
  S18: TS18;
  R20: TR16;
  V30: TV4;
  G: TG;
  X: TX;
  St: TSt;
  LP: TLP;
  E: TE;
  R: Integer;
  I: Integer;
begin
  if FA0 then
  begin
    X := F58;
    L10 := F98.F58;
    LP := F98.F54;
    L14 := F98.F5C;
  end
  else
  begin
    X := dep_007CFD08.F58;
    L10 := nil;
    LP := F180;
    L14 := F184;
  end;
  St := X.F58.F190;
  Flag := St.F30 and St.dep_0085AAE4;
  Dist := dep_004A396C(P1.F8, dep_004CA480^);
  if (L10 <> nil) and not P1.F102 and (Dist >= L10.F14) then
  begin
    if Flag then
    begin
      St.dep_0085B184(-7);
      P1.F64.dep_0088F1B8(St, P1, Self);
    end;
    dep_004A257C(P1.F8, dep_004CA480^, V30);
    L10.F8.dep_0055DC74(P1, dep_004CA480, V30, F50.dep_00890BF0);
    if Flag then
      P1.F64.dep_0088F244(St, P1);
  end
  else if (LP <> nil) and ((not P1.F102 and (Dist >= LP.F14)) or (P1.F102 and (Dist >= LP.F20))) then
  begin
    if (not P1.F102 and (Dist < LP.F1C)) or (P1.F102 and (Dist < LP.F24)) then
    begin
      if Flag then
      begin
        St.dep_0085B184(-7);
        P1.F64.dep_0088F1B8(St, P1, Self);
      end;
      LP.FC.dep_004F00DC(P1);
      LP.F8.F17C.dep_0055B948;
      LP.F8.dep_00566078(P1, 1);
      S18 := FA4;
      if not P1.F102 then
      begin
        S18.FA0.F164 := Dist;
        S18.FA8 := S18.FA0.dep_005658F4(S18.FA4, Dist).dep_00562394;
      end
      else
      begin
        S18.FA0.F164 := S18.FA0.F190;
        S18.FA8 := S18.FA0.dep_005658F4(S18.FA4, S18.FA0.F190).dep_00562394;
      end;
      Old := S18.FA0;
      if not FA0 then
        dep_007CBFE4;
      S18.dep_00568A78;
      if (S18.F110 > S18.F118) and (FA0 or (FC8.F3C.F11 = 2)) then
      begin
        S18.FA0.dep_005524C0(S18.F108);
        S18.F118 := S18.F110;
      end;
      if S18.FA0 = Old then
      begin
        if dep_004CC458 then
        begin
          dep_004CC430.dep_004CCF70(P1);
          S18.FA0.dep_005661A0(P1, dep_004CA154);
          dep_004CC430.dep_004CCFBC(P1);
        end
        else
          S18.FA0.dep_005661A0(P1, dep_004CA154);
      end;
      S18.dep_00568920;
      LP.F8.F17C.dep_0055B954(P1);
      LP.F8.dep_00566E78(P1);
      LP.F8.F17C.dep_0055B988(P1);
      LP.FC.dep_004F025C(P1);
      if Flag then
        P1.F64.dep_0088F244(St, P1);
    end;
  end
  else if L14 <> nil then
  begin
    if not P1.F102 then
      E := L14.dep_0054762C(Dist)
    else
      E := L14.dep_00547640(Dist);
    if E <> nil then
    begin
      if P1.F102 then
      begin
        if E.F11 then
          R := 0
        else
        begin
          LM := E.FC;
          R := St.dep_0085AF74(LM);
        end;
      end
      else
      begin
        LM := E.F4;
        R := St.dep_0085AF74(LM);
      end;
      if Flag then
        if R <> 0 then
        begin
          St.dep_0085B184(LM);
          P1.F64.dep_0088F1B8(St, P1, Self);
        end
        else
        begin
          St.dep_0085B184(-7);
          P1.F64.dep_0088F1B8(St, P1, Self);
        end;
      P1.F48 := L14.dep_00547668;
      if P1.F48 <> nil then
      begin
        if P1.F102 then
        begin
          if (P1.F48.F18.F20 = 3) or (P1.F48.F18.F20 = 4) then
          begin
            Flag2 := True;
            P1.F48.dep_004F00DC(P1);
          end
          else
          begin
            Flag2 := False;
            P1.F64.dep_0088F148(0);
          end;
        end
        else
        begin
          Flag2 := True;
          P1.F48.dep_004F00DC(P1);
          if 2 in P1.F64.F108 then
            P1.F48.F80.dep_004EEC6C(P1);
        end;
      end
      else
        Flag2 := False;
      if not FA0 then
      begin
        F5C.F68.dep_0050B6D4(R20);
        if R20.B > F148 then
        begin
          dep_004CBB74(R20);
          F148 := R20.B;
        end;
        dep_007CBFE4;
      end;
      dep_004AFDCC;
      dep_004AFD7C(dep_004CA154);
      if (F194 <> nil) and (3 in P1.F64.F108) then
        P1.F64.dep_0088F1A0.F90.dep_0085A694(F194);
      if dep_004CC458 then
        dep_004CC430.dep_004CCD2C(F5C.F50, P1);
      if 2 in F3C then
        P1.F64.dep_0088F148(5);
      FA4.dep_00569104(P1, Dist);
      if 2 in F3C then
        P1.F64.dep_0088F0F0(5);
      if 1 in F3C then
        P1.F64.dep_0088F9FC;
      if dep_004CC458 then
        dep_004CC430.dep_004CCD80(F5C.F50, P1);
      dep_004AFDBC;
      if Flag2 then
      begin
        if 2 in P1.F64.F108 then
          P1.F48.F80.dep_004EECC8(P1);
        P1.F48.dep_004F025C(P1);
      end;
      P1.F48 := nil;
      if Flag then
        P1.F64.dep_0088F244(St, P1);
      if (dep_004C9D90 > 1) and ((L14 = nil) or ((Dist < L14.F4.F30) and L14.F4.F29)) then
          for I := 1 to dep_004C9D90 - 1 do
            dep_004C9D70(I).V94(P1);
    end;
  end;
end;

end.



