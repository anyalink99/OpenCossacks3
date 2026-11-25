unit GB007C6E28;
interface
{$G+}
uses GC007C6E28;
type
TNE = procedure(Sender: TObject) of object;
TV = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  procedure V3; virtual;
  procedure V4; virtual;
  procedure V5; virtual;
  procedure V6; virtual;
  procedure V7; virtual;
  procedure V8; virtual;
  procedure V9; virtual;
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
  procedure V41(O: TObject); virtual;
end;
T3C = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: Integer;
  F10: Byte;
  Pad1: array[0..2] of Byte;
  F14: AnsiString;
  F18: Integer;
  F1C: Byte;
  F1D: Byte;
end;
T28 = class(TObject)
  Pad0: array[0..15] of Byte;
  F14: AnsiString;
  Pad1: array[0..3] of Byte;
  F1C: AnsiString;
end;
TD4 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: TObject;
  procedure dep_0086FB08(const S: AnsiString; A: Byte; B: Byte);
end;
TC8 = class(TObject)
  Pad0: array[0..27] of Byte;
  F20: TObject;
  F24: TD4;
  F28: T28;
  Pad1: array[0..15] of Byte;
  F3C: T3C;
  F40: TObject;
  F44: TObject;
  F48: TObject;
  Pad2: array[0..3] of Byte;
  F50: TObject;
  Pad3: array[0..3] of Byte;
  F58: TObject;
  function dep_00846754(A: T3C): Boolean;
end;
T44 = class(TObject)
  procedure dep_00890C7C(const V: TVec3);
end;
T98 = class(TObject)
  Pad0: array[0..99] of Byte;
  FEv: TNE;
  procedure dep_0081FAA0(B: Boolean);
end;
TC0081EC58 = class(T98) end;
TC007C3160 = class(TObject) end;
TA4 = class(TObject)
  Pad0: array[0..183] of Byte;
  FBC: Integer;
  Pad1: array[0..7] of Byte;
  FC8: Integer;
  FCC: Integer;
  Pad2: array[0..91] of Byte;
  F12C: Integer;
end;
TA8 = class(TObject)
  function dep_0078E2EC: Byte;
end;
T32EC = class(TObject)
  procedure dep_00863A64;
end;
TX = class(TV)
  Pad0: array[0..63] of Byte;
  F44: T44;
  Pad1: array[0..15] of Byte;
  F58: TObject;
  Pad2: array[0..59] of Byte;
  F98: T98;
  Pad3: array[0..3] of Byte;
  FA0: Boolean;
  Pad4: array[0..2] of Byte;
  FA4: TA4;
  FA8: TA8;
  Pad5: array[0..27] of Byte;
  FC8: TC8;
  Pad6: array[0..7] of Byte;
  FD4: TD4;
  Pad7: array[0..51] of Byte;
  F10C: Boolean;
  Pad8: array[0..58] of Byte;
  F148: TR8;
  procedure dep_004C9E38(B: Boolean);
  procedure dep_007C7170(P: TC8);
  procedure dep_007C65A4(O: TObject);
  procedure dep_007C7794(B: Byte);
  procedure dep_007C804C(A: Integer; B: Boolean; C: Integer);
  function dep_007C3328: Boolean;
  function dep_007C32EC: T32EC;
  procedure dep_007CA310(const S: AnsiString);
  procedure dep_007CED34;
  procedure dep_007CEF24(Sender: TObject);
  procedure sub_007C6E28(P: TC8; V: TVec3; A1: TObject; A2: TD4; A3, A4, A5, A6, A7: TObject);
end;
implementation
procedure TV.V0; begin end;
procedure TV.V1; begin end;
procedure TV.V2; begin end;
procedure TV.V3; begin end;
procedure TV.V4; begin end;
procedure TV.V5; begin end;
procedure TV.V6; begin end;
procedure TV.V7; begin end;
procedure TV.V8; begin end;
procedure TV.V9; begin end;
procedure TV.V10; begin end;
procedure TV.V11; begin end;
procedure TV.V12; begin end;
procedure TV.V13; begin end;
procedure TV.V14; begin end;
procedure TV.V15; begin end;
procedure TV.V16; begin end;
procedure TV.V17; begin end;
procedure TV.V18; begin end;
procedure TV.V19; begin end;
procedure TV.V20; begin end;
procedure TV.V21; begin end;
procedure TV.V22; begin end;
procedure TV.V23; begin end;
procedure TV.V24; begin end;
procedure TV.V25; begin end;
procedure TV.V26; begin end;
procedure TV.V27; begin end;
procedure TV.V28; begin end;
procedure TV.V29; begin end;
procedure TV.V30; begin end;
procedure TV.V31; begin end;
procedure TV.V32; begin end;
procedure TV.V33; begin end;
procedure TV.V34; begin end;
procedure TV.V35; begin end;
procedure TV.V36; begin end;
procedure TV.V37; begin end;
procedure TV.V38; begin end;
procedure TV.V39; begin end;
procedure TV.V40; begin end;
procedure TV.V41(O: TObject); begin end;
function TC8.dep_00846754(A: T3C): Boolean; begin Result := False; end;
procedure T44.dep_00890C7C(const V: TVec3); begin end;
procedure T98.dep_0081FAA0(B: Boolean); begin end;
function TA8.dep_0078E2EC: Byte; begin Result := 0; end;
procedure TD4.dep_0086FB08(const S: AnsiString; A: Byte; B: Byte); begin end;
procedure T32EC.dep_00863A64; begin end;
procedure TX.dep_004C9E38(B: Boolean); begin end;
procedure TX.dep_007C7170(P: TC8); begin end;
procedure TX.dep_007C65A4(O: TObject); begin end;
procedure TX.dep_007C7794(B: Byte); begin end;
procedure TX.dep_007C804C(A: Integer; B: Boolean; C: Integer); begin end;
function TX.dep_007C3328: Boolean; begin Result := False; end;
function TX.dep_007C32EC: T32EC; begin Result := nil; end;
procedure TX.dep_007CA310(const S: AnsiString); begin end;
procedure TX.dep_007CED34; begin end;
procedure TX.dep_007CEF24(Sender: TObject); begin end;
procedure TX.sub_007C6E28(P: TC8; V: TVec3; A1: TObject; A2: TD4; A3, A4, A5, A6, A7: TObject);
begin
  if FA8 <> nil then begin
    F148 := dep_008FA508.FE0;
    if F58 is TC007C3160 then
      FA0 := False
    else begin
      FA0 := True;
      if F98 is TC0081EC58 then F98.FEv := dep_007CEF24;
      dep_004C9E38(True);
    end;
    F44.dep_00890C7C(V);
    if P <> FC8 then dep_007C7170(P);
    if A1 = nil then A1 := FC8.F20;
    dep_007C65A4(A1);
    if A2 = nil then A2 := FC8.F24;
    dep_007C65A4(A2);
    if A3 = nil then A3 := FC8.F40;
    dep_007C65A4(A3);
    if A4 = nil then A4 := FC8.F44;
    dep_007C65A4(A4);
    if A5 = nil then A5 := FC8.F48;
    dep_007C65A4(A5);
    if A6 = nil then A6 := FC8.F50;
    dep_007C65A4(A6);
    if A7 = nil then A7 := FC8.F58;
    dep_007C65A4(A7);
    if FC8.dep_00846754(FC8.F3C) then begin
      dep_007C7794(FC8.F3C.F10);
      dep_007C804C(FC8.F3C.FC, FC8.F3C.F1D = 2, 1);
      A1 := dep_008FA508.F50.F154.dep_00870094(FC8.F3C.F18);
      A2 := FD4;
      A2.FC := A1;
      if A1 = nil then A2.FC := dep_008FA508.F50.F154.FC;
      if Length(FC8.F3C.F14) > 0 then
        FD4.dep_0086FB08(FC8.F3C.F14, FC8.F3C.F1C, FC8.F3C.F1D);
    end;
    if FD4.FC = nil then FD4.FC := dep_008FA508.F50.F154.FC;
    if dep_007C3328 then begin
      if dep_007C32EC <> nil then dep_007C32EC.dep_00863A64;
      if (FA8.dep_0078E2EC = 1) and (Length(FC8.F28.F1C) > 0) then
        dep_007CA310(FC8.F28.F1C)
      else if Length(FC8.F28.F14) > 0 then
        dep_007CA310(FC8.F28.F14);
    end;
    if FA0 then F98.dep_0081FAA0(True);
    F10C := True;
    if FA0 then V41(F44);
    dep_007CED34;
    FA4.FBC := -1;
    FA4.FC8 := -1;
    FA4.FCC := -1;
    FA4.F12C := -1;
  end;
end;
end.
