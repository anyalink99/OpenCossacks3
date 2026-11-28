unit GB007130A0;
interface
uses SysUtils, GC007130A0;
type
TEvt = procedure(Sender: TObject) of object;
TV16 = record A, B, C, D: Single; end;
TPt = record X, Y: Integer; end;
TRec16 = record D: Double; P: TPt; end;
TR264 = record
  P0: Pointer;
  Pad04: Integer;
  V08: TV16;
  V18: TV16;
  Pad28: array[0..3] of Integer;
  P38: Pointer;
  I3C: Integer;
  I40: Integer;
  I44: Integer;
  Pad48: array[0..5] of Integer;
  B60: Byte;
  B61: Byte;
  B62: Byte;
  Pad63: Byte;
  P64: Integer;
  V68: TV16;
  V78: TV16;
  S88: Single;
  S8C: Single;
  Pad90: array[0..23] of Integer;
  VF0: TV16;
  B100: Byte;
  B101: Byte;
  B102: Byte;
  Pad103: array[0..4] of Byte;
end;
TR264P = ^TR264;
TCnt = class(TObject)
  function dep_00425DDC: Integer;
  procedure dep_00425D38;
end;
T863 = class(TObject)
  procedure dep_00863A64;
  procedure dep_008638E0(const S: string);
  procedure dep_00862854(const S: string);
end;
TL871 = class(TObject)
  procedure dep_008710C8;
  procedure dep_00871118;
end;
TV30 = class(TObject)
  procedure TV30V0; virtual;
  procedure TV30V4; virtual;
  procedure TV30V8; virtual;
  procedure TV30VC; virtual;
  procedure TV30V10; virtual;
  procedure TV30V14; virtual;
  procedure TV30V18; virtual;
  procedure TV30V1C; virtual;
  procedure TV30V20; virtual;
  procedure TV30V24; virtual;
  procedure TV30V28; virtual;
  procedure TV30V2C; virtual;
  procedure V30(var R: TRec16); virtual;
end;
T4C0 = class(TObject)
  procedure dep_004C0464;
  procedure dep_004C04C8;
end;
T11C = class(TObject)
  Pad0: array[0..19] of Byte;
  F18: TV16;
end;
T070_50 = class(TObject)
  Pad0: array[0..19] of Byte;
  F18: Integer;
  Pad1: array[0..3] of Byte;
  F20: T4C0;
  Pad2: array[0..67] of Byte;
  F68: Integer;
  Pad3: array[0..155] of Byte;
  F108: Integer;
  F10C: Integer;
  F110: Byte;
  Pad4: array[0..10] of Byte;
  F11C: T11C;
end;
T070 = class(TObject)
  Pad0: array[0..75] of Byte;
  F50: T070_50;
  F54: Byte;
  F55: Byte;
end;
T544 = class(TObject)
  procedure dep_00544A54;
end;
T50_5C = class(TObject)
  Pad0: array[0..23] of Byte;
  F1C: TL871;
end;
T50_68 = class(TObject)
  Pad0: array[0..23] of Byte;
  F1C: TL871;
end;
T514 = class(TObject)
  Pad0: array[0..64] of Byte;
  F45: Boolean;
  procedure dep_00514BE8(B: Boolean);
end;
T514L = class(TCnt)
  function dep_00514CE0(I: Integer): T514;
end;
T861C = class(TObject)
  Pad0: array[0..43] of Byte;
  F30: T514L;
end;
T861 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: T861C;
end;
T50_78 = class(TCnt)
  procedure dep_0086224C;
  function dep_00861F00(I: Integer): T861;
end;
T88 = class(TObject)
  procedure dep_00760CB8;
end;
T8714 = class(TObject)
  Pad0: array[0..15] of Byte;
  F14: TL871;
end;
T50_98 = class(TCnt)
  procedure dep_00871848;
  function dep_008714CC(I: Integer): T8714;
end;
T565 = class(TObject)
  procedure dep_00565BB0(var R: TR264);
end;
T567 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: T565;
  Pad1: array[0..4] of Byte;
  F15: Boolean;
  procedure dep_00567A88(B: Boolean);
  function dep_00567AB4: Boolean;
end;
T50_A0 = class(TCnt)
  procedure dep_005682C0;
  procedure dep_005682EC;
  function dep_00567E34(I: Integer): T567;
end;
T5DC = class(TObject)
  function dep_005DCBEC(I: Integer): string;
end;
T50 = class(TObject)
  Pad0: array[0..27] of Byte;
  F20: T544;
  Pad1: array[0..55] of Byte;
  F5C: T50_5C;
  Pad2: array[0..7] of Byte;
  F68: T50_68;
  Pad3: array[0..11] of Byte;
  F78: T50_78;
  Pad4: array[0..11] of Byte;
  F88: T88;
  Pad5: array[0..11] of Byte;
  F98: T50_98;
  Pad6: array[0..3] of Byte;
  FA0: T50_A0;
  Pad7: array[0..99] of Byte;
  F108: T5DC;
  Pad8: array[0..83] of Byte;
  F160: TL871;
end;
T54 = class(TObject)
  procedure dep_0057D060;
end;
T58DD = class(TObject)
  procedure dep_0058DD30;
end;
T34B8 = class(TObject)
  Pad0: array[0..167] of Byte;
  FAC: T58DD;
end;
T58_34 = class(TObject)
  Pad0: array[0..179] of Byte;
  FB8: T34B8;
  Pad1: array[0..21] of Byte;
  FD2: Boolean;
end;
T58 = class(TObject)
  Pad0: array[0..47] of Byte;
  F34: T58_34;
end;
T5C4 = class(TObject)
  procedure dep_007D74F4;
  procedure dep_007D750C;
end;
T5C28 = class(TObject)
  procedure dep_00851C5C(P: Integer);
end;
T5C34 = class(TObject)
  procedure dep_00861330(const S: string);
end;
T5C40 = class(TObject)
  procedure dep_008363F4(P: Pointer);
end;
T5C88 = class(TObject)
  procedure dep_00898270(P: Pointer; X: Integer);
end;
T834 = class(TObject)
  procedure dep_00834A90(const S: string);
end;
T739C44 = class(TObject)
  Pad0: array[0..699] of Byte;
  F2C0: T863;
  procedure dep_0076EBE8(const S: string);
end;
T5C = class(TObject)
  F4: T5C4;
  Pad0: array[0..31] of Byte;
  F28: T5C28;
  Pad1: array[0..7] of Byte;
  F34: T5C34;
  Pad2: array[0..7] of Byte;
  F40: T5C40;
  F44: string;
  Pad3: array[0..15] of Byte;
  F58: T863;
  F5C: Integer;
  Pad4: array[0..39] of Byte;
  F88: T5C88;
  procedure dep_00739268(P: Integer);
  procedure dep_00739B6C(A, B, C: Integer);
  function dep_00739C28: T834;
  function dep_00739C44: T739C44;
end;
T78E = class(TObject)
  procedure dep_0078E444(P: Integer);
  procedure dep_0078E320(P: Integer);
end;
T78F8 = class(TObject)
  Pad0: array[0..31] of Byte;
  F24: T863;
  F28: T863;
end;
T60_44 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: T863;
end;
T60 = class(TObject)
  Pad0: array[0..63] of Byte;
  F44: T60_44;
  procedure dep_0078FFB0;
  function dep_0078F90C(I: Integer): T78E;
  function dep_0078FFF4: Integer;
  function dep_0078F8E4(I: Integer): T78F8;
end;
T64 = class(TObject)
  procedure dep_0073D864;
end;
T76C = class(TObject)
  procedure dep_0076CAC4;
end;
T68 = class(TObject)
  procedure dep_00740878(P: Integer);
  procedure dep_00741258;
  function dep_007406D0: T76C;
end;
T6C = class(TObject)
  procedure dep_00735BF0;
  procedure dep_00735B6C;
  procedure dep_00735BE0;
end;
T168 = class(TObject)
  Pad0: array[0..43] of Byte;
  F30: TCnt;
end;
T1A8_4 = class(TObject)
  Pad0: array[0..23] of Byte;
  F1C: Integer;
  Pad1: array[0..19] of Byte;
  F34: Integer;
  F38: Integer;
  Pad2: array[0..15] of Byte;
  F4C: Boolean;
end;
T730 = class(TObject)
  procedure dep_00730DC4(P: Integer);
end;
T7313 = class(TObject)
  Pad0: array[0..23] of Byte;
  F1C: T730;
end;
T731 = class(TObject)
  function dep_00731414(P: Integer): Integer;
  procedure dep_00731388(P: Integer);
  function dep_007313E8: T7313;
end;
T1A8_5C = class(TObject)
  Pad0: array[0..171] of Byte;
  FB0: string;
end;
T1A8 = class(TObject)
  F4: T1A8_4;
  Pad0: array[0..15] of Byte;
  F18: Integer;
  F1C: Integer;
  Pad1: array[0..39] of Byte;
  F48: T731;
  Pad2: array[0..15] of Byte;
  F5C: T1A8_5C;
  Pad3: array[0..7] of Byte;
  F68: TEvt;
  procedure dep_0071DE84;
  procedure dep_0071DA24;
  procedure dep_0071DCC4;
  procedure dep_007215EC;
  procedure dep_00721850(const S: string; P: Integer);
end;
TBE8 = class(TObject)
  procedure dep_005D8460;
end;
TBEC = class(TObject)
  procedure dep_005D9E14;
end;
TB11C = class(TV30)
  Pad0: array[0..395] of Byte;
  F190: Boolean;
  procedure dep_00773848;
end;
TB13C = class(TObject)
  procedure TB13CV0; virtual;
  procedure TB13CV4; virtual;
  procedure TB13CV8; virtual;
  procedure TB13CVC; virtual;
  procedure TB13CV10; virtual;
  procedure TB13CV14; virtual;
  procedure TB13CV18; virtual;
  procedure TB13CV1C; virtual;
  procedure TB13CV20; virtual;
  procedure TB13CV24; virtual;
  procedure TB13CV28; virtual;
  procedure TB13CV2C; virtual;
  procedure TB13CV30; virtual;
  procedure TB13CV34; virtual;
  procedure TB13CV38; virtual;
  procedure TB13CV3C; virtual;
  procedure TB13CV40; virtual;
  procedure TB13CV44; virtual;
  procedure TB13CV48; virtual;
  procedure TB13CV4C; virtual;
  procedure TB13CV50; virtual;
  procedure TB13CV54; virtual;
  procedure TB13CV58; virtual;
  procedure TB13CV5C; virtual;
  procedure TB13CV60; virtual;
  procedure TB13CV64; virtual;
  procedure TB13CV68; virtual;
  procedure TB13CV6C; virtual;
  procedure TB13CV70; virtual;
  procedure TB13CV74; virtual;
  procedure TB13CV78; virtual;
  procedure TB13CV7C; virtual;
  procedure TB13CV80; virtual;
  procedure TB13CV84; virtual;
  procedure TB13CV88; virtual;
  procedure TB13CV8C; virtual;
  procedure TB13CV90; virtual;
  procedure TB13CV94; virtual;
  procedure TB13CV98; virtual;
  procedure TB13CV9C; virtual;
  procedure TB13CVA0; virtual;
  procedure TB13CVA4; virtual;
  procedure TB13CVA8; virtual;
  procedure TB13CVAC; virtual;
  procedure TB13CVB0; virtual;
  procedure TB13CVB4; virtual;
  procedure TB13CVB8; virtual;
  procedure TB13CVBC; virtual;
  procedure TB13CVC0; virtual;
  procedure TB13CVC4; virtual;
  procedure TB13CVC8; virtual;
  procedure TB13CVCC; virtual;
  procedure TB13CVD0; virtual;
  procedure TB13CVD4; virtual;
  procedure TB13CVD8; virtual;
  procedure TB13CVDC; virtual;
  procedure TB13CVE0; virtual;
  procedure TB13CVE4; virtual;
  procedure TB13CVE8; virtual;
  procedure TB13CVEC; virtual;
  procedure TB13CVF0; virtual;
  procedure TB13CVF4; virtual;
  procedure TB13CVF8; virtual;
  procedure TB13CVFC; virtual;
  procedure TB13CV100; virtual;
  procedure TB13CV104; virtual;
  procedure TB13CV108; virtual;
  procedure TB13CV10C; virtual;
  procedure TB13CV110; virtual;
  procedure TB13CV114; virtual;
  procedure TB13CV118; virtual;
  procedure TB13CV11C; virtual;
  procedure TB13CV120; virtual;
  procedure TB13CV124; virtual;
  procedure TB13CV128; virtual;
  procedure TB13CV12C; virtual;
  procedure TB13CV130; virtual;
  procedure TB13CV134; virtual;
  procedure TB13CV138; virtual;
  procedure TB13CV13C; virtual;
  procedure TB13CV140; virtual;
  procedure TB13CV144; virtual;
  procedure TB13CV148; virtual;
  procedure TB13CV14C; virtual;
  procedure TB13CV150; virtual;
  procedure TB13CV154; virtual;
  procedure TB13CV158; virtual;
  procedure TB13CV15C; virtual;
  procedure TB13CV160; virtual;
  procedure TB13CV164; virtual;
  procedure TB13CV168; virtual;
  procedure TB13CV16C; virtual;
  procedure V170(const S: string); virtual;
  procedure dep_0076AF78;
  procedure dep_0076AF20(P: Integer);
  procedure dep_00769E24;
  function dep_00769D0C(K: Integer; P: Integer): Boolean;
  procedure dep_00769E60;
end;
TB148 = class(TObject)
  procedure dep_005D1EE8;
end;
TB150 = class(TObject)
  procedure TB150V0; virtual;
  procedure TB150V4; virtual;
  procedure TB150V8; virtual;
  procedure TB150VC; virtual;
  procedure TB150V10; virtual;
  procedure TB150V14; virtual;
  procedure TB150V18; virtual;
  procedure TB150V1C; virtual;
  procedure TB150V20; virtual;
  procedure TB150V24; virtual;
  procedure TB150V28; virtual;
  procedure TB150V2C; virtual;
  procedure TB150V30; virtual;
  procedure TB150V34; virtual;
  procedure V38(B: Boolean); virtual;
  procedure dep_007790E4(B: Boolean);
end;
TB5C = class(TObject)
  Pad0: array[0..75] of Byte;
  F50: Pointer;
  procedure dep_004CFEDC;
  procedure dep_004CFEF4;
  procedure dep_004CFEF8;
  procedure dep_004CFEE0;
end;
TB = class(TV30)
  Pad0: array[0..87] of Byte;
  F5C: TB5C;
  Pad1: array[0..87] of Byte;
  FB8: TV30;
  Pad2: array[0..21] of Byte;
  FD2: Boolean;
  Pad3: array[0..20] of Byte;
  FE8: TBE8;
  FEC: TBEC;
  Pad4: array[0..43] of Byte;
  F11C: TB11C;
  Pad5: array[0..27] of Byte;
  F13C: TB13C;
  Pad6: array[0..7] of Byte;
  F148: TB148;
  Pad7: array[0..3] of Byte;
  F150: TB150;
end;
T1F8CC = class(TObject)
  Pad0: array[0..303] of Byte;
  F134: Integer;
  F138: Integer;
  procedure dep_008185E8;
  procedure dep_0081805C;
  procedure dep_008177F0(I, J: Integer);
end;
T1F8E8 = class(TObject)
  Pad0: array[0..95] of Byte;
  F64: Boolean;
  Pad1: array[0..246] of Byte;
  F15C: Boolean;
  procedure dep_007829A4(var R: TR264);
end;
T1F8 = class(TObject)
  Pad0: array[0..199] of Byte;
  FCC: T1F8CC;
  Pad1: array[0..23] of Byte;
  FE8: T1F8E8;
end;
T260 = class(TObject)
  Pad0: array[0..47] of Byte;
  F34: TCnt;
end;
T068 = class(TObject)
  procedure dep_005733F0;
  function dep_00572DF0(P: Integer): Integer;
end;
T238 = class(TObject)
  procedure T238V0; virtual;
  procedure T238V4; virtual;
  procedure T238V8; virtual;
  procedure T238VC; virtual;
  procedure T238V10; virtual;
  procedure T238V14; virtual;
  procedure T238V18; virtual;
  procedure T238V1C; virtual;
  procedure T238V20; virtual;
  procedure T238V24; virtual;
  procedure T238V28; virtual;
  procedure T238V2C; virtual;
  procedure T238V30; virtual;
  procedure T238V34; virtual;
  procedure T238V38; virtual;
  procedure T238V3C; virtual;
  procedure T238V40; virtual;
  procedure T238V44; virtual;
  procedure T238V48; virtual;
  procedure T238V4C; virtual;
  procedure T238V50; virtual;
  procedure T238V54; virtual;
  procedure T238V58; virtual;
  procedure T238V5C; virtual;
  procedure T238V60; virtual;
  procedure T238V64; virtual;
  procedure T238V68; virtual;
  procedure T238V6C; virtual;
  procedure T238V70; virtual;
  procedure T238V74; virtual;
  procedure V78; virtual;
  procedure dep_00828630;
  procedure dep_00828450;
  procedure dep_00828254;
end;
T248 = class(TObject)
  Pad0: array[0..699] of Byte;
  F2C0: T863;
  procedure dep_0076CAF4;
end;
T584 = class(TObject)
  procedure dep_00584398;
end;
T228 = class(TObject)
  Pad0: array[0..183] of Byte;
  FBC: T584;
  FC0: T584;
  function dep_0059E024: Boolean;
end;
T280 = class(TObject)
  Pad0: array[0..155] of Byte;
  FA0: Single;
  FA4: Single;
  function dep_004CA428: TV16;
  function dep_004CA360: TV16;
end;
TL = class(TObject)
  constructor dep_008986C0;
  procedure dep_008990CC(const S: string);
  function dep_008990A4(I: Integer): Pointer;
end;
TLC = class of TL;
TX = class(TObject)
  Pad0: array[0..59] of Byte;
  F40: string;
  F44: string;
  Pad1: array[0..7] of Byte;
  F50: T50;
  F54: T54;
  F58: T58;
  F5C: T5C;
  F60: T60;
  F64: T64;
  F68: T68;
  F6C: T6C;
  Pad2: array[0..3] of Byte;
  F74: Byte;
  Pad3: array[0..6] of Byte;
  F7C: string;
  F80: string;
  Pad4: array[0..91] of Byte;
  FE0: TPt;
  Pad5: array[0..1] of Byte;
  FEA: Boolean;
  Pad6: Byte;
  FEC: string;
  Pad7: Byte;
  FF1: Boolean;
  Pad8: array[0..97] of Byte;
  F154: Boolean;
  Pad9: array[0..18] of Byte;
  F168: T168;
  PadA: array[0..43] of Byte;
  F198: Boolean;
  PadB: array[0..14] of Byte;
  F1A8: T1A8;
  procedure dep_00717B7C;
  procedure dep_00717B14;
  function dep_007101F0: TB;
  function dep_00710260: T260;
  function dep_00710068: T068;
  procedure dep_00718044;
  function dep_00710070: T070;
  function dep_00710238: T238;
  function dep_007101F8: T1F8;
  function dep_00710248: T248;
  function dep_00710228: T228;
  function dep_00710280: T280;
  procedure dep_00710080(M: Byte; P: Integer);
  procedure dep_007145C8;
  procedure dep_00717B2C;
  procedure dep_00717534(Sender: TObject);
  procedure sub_007130A0(const P1: string; P2: Integer; A1, A2, A3, A4, A5, A6, A7, A8: Integer; const A9, A10, A11, A12, A13, A14, A15, A16: string; A17, A18: string; A19: Boolean; A20: string; A21: Boolean);
end;
function dep_004BFA1C: Integer;
function dep_004C3618(const S: string): Boolean;
function dep_004A6A5C(S: Single): Integer;
var
  dep_00894E68: TLC;
  dep_008FA504: string;

implementation
function TCnt.dep_00425DDC: Integer; begin Result := 0; end;
procedure TCnt.dep_00425D38; begin end;
procedure T863.dep_00863A64; begin end;
procedure T863.dep_008638E0(const S: string); begin end;
procedure T863.dep_00862854(const S: string); begin end;
procedure TL871.dep_008710C8; begin end;
procedure TL871.dep_00871118; begin end;
procedure TV30.TV30V0; begin end;
procedure TV30.TV30V4; begin end;
procedure TV30.TV30V8; begin end;
procedure TV30.TV30VC; begin end;
procedure TV30.TV30V10; begin end;
procedure TV30.TV30V14; begin end;
procedure TV30.TV30V18; begin end;
procedure TV30.TV30V1C; begin end;
procedure TV30.TV30V20; begin end;
procedure TV30.TV30V24; begin end;
procedure TV30.TV30V28; begin end;
procedure TV30.TV30V2C; begin end;
procedure TV30.V30(var R: TRec16); begin end;
procedure T4C0.dep_004C0464; begin end;
procedure T4C0.dep_004C04C8; begin end;
procedure T544.dep_00544A54; begin end;
procedure T514.dep_00514BE8(B: Boolean); begin end;
function T514L.dep_00514CE0(I: Integer): T514; begin Result := nil; end;
procedure T50_78.dep_0086224C; begin end;
function T50_78.dep_00861F00(I: Integer): T861; begin Result := nil; end;
procedure T88.dep_00760CB8; begin end;
procedure T50_98.dep_00871848; begin end;
function T50_98.dep_008714CC(I: Integer): T8714; begin Result := nil; end;
procedure T565.dep_00565BB0(var R: TR264); begin end;
procedure T567.dep_00567A88(B: Boolean); begin end;
function T567.dep_00567AB4: Boolean; begin Result := False; end;
procedure T50_A0.dep_005682C0; begin end;
procedure T50_A0.dep_005682EC; begin end;
function T50_A0.dep_00567E34(I: Integer): T567; begin Result := nil; end;
function T5DC.dep_005DCBEC(I: Integer): string; begin end;
procedure T54.dep_0057D060; begin end;
procedure T58DD.dep_0058DD30; begin end;
procedure T5C4.dep_007D74F4; begin end;
procedure T5C4.dep_007D750C; begin end;
procedure T5C28.dep_00851C5C(P: Integer); begin end;
procedure T5C34.dep_00861330(const S: string); begin end;
procedure T5C40.dep_008363F4(P: Pointer); begin end;
procedure T5C88.dep_00898270(P: Pointer; X: Integer); begin end;
procedure T834.dep_00834A90(const S: string); begin end;
procedure T739C44.dep_0076EBE8(const S: string); begin end;
procedure T5C.dep_00739268(P: Integer); begin end;
procedure T5C.dep_00739B6C(A, B, C: Integer); begin end;
function T5C.dep_00739C28: T834; begin Result := nil; end;
function T5C.dep_00739C44: T739C44; begin Result := nil; end;
procedure T78E.dep_0078E444(P: Integer); begin end;
procedure T78E.dep_0078E320(P: Integer); begin end;
procedure T60.dep_0078FFB0; begin end;
function T60.dep_0078F90C(I: Integer): T78E; begin Result := nil; end;
function T60.dep_0078FFF4: Integer; begin Result := 0; end;
function T60.dep_0078F8E4(I: Integer): T78F8; begin Result := nil; end;
procedure T64.dep_0073D864; begin end;
procedure T76C.dep_0076CAC4; begin end;
procedure T68.dep_00740878(P: Integer); begin end;
procedure T68.dep_00741258; begin end;
function T68.dep_007406D0: T76C; begin Result := nil; end;
procedure T6C.dep_00735BF0; begin end;
procedure T6C.dep_00735B6C; begin end;
procedure T6C.dep_00735BE0; begin end;
procedure T730.dep_00730DC4(P: Integer); begin end;
function T731.dep_00731414(P: Integer): Integer; begin Result := 0; end;
procedure T731.dep_00731388(P: Integer); begin end;
function T731.dep_007313E8: T7313; begin Result := nil; end;
procedure T1A8.dep_0071DE84; begin end;
procedure T1A8.dep_0071DA24; begin end;
procedure T1A8.dep_0071DCC4; begin end;
procedure T1A8.dep_007215EC; begin end;
procedure T1A8.dep_00721850(const S: string; P: Integer); begin end;
procedure TBE8.dep_005D8460; begin end;
procedure TBEC.dep_005D9E14; begin end;
procedure TB11C.dep_00773848; begin end;
procedure TB13C.dep_0076AF78; begin end;
procedure TB13C.dep_0076AF20(P: Integer); begin end;
procedure TB13C.dep_00769E24; begin end;
function TB13C.dep_00769D0C(K: Integer; P: Integer): Boolean; begin Result := False; end;
procedure TB13C.dep_00769E60; begin end;
procedure TB13C.TB13CV0; begin end;
procedure TB13C.TB13CV4; begin end;
procedure TB13C.TB13CV8; begin end;
procedure TB13C.TB13CVC; begin end;
procedure TB13C.TB13CV10; begin end;
procedure TB13C.TB13CV14; begin end;
procedure TB13C.TB13CV18; begin end;
procedure TB13C.TB13CV1C; begin end;
procedure TB13C.TB13CV20; begin end;
procedure TB13C.TB13CV24; begin end;
procedure TB13C.TB13CV28; begin end;
procedure TB13C.TB13CV2C; begin end;
procedure TB13C.TB13CV30; begin end;
procedure TB13C.TB13CV34; begin end;
procedure TB13C.TB13CV38; begin end;
procedure TB13C.TB13CV3C; begin end;
procedure TB13C.TB13CV40; begin end;
procedure TB13C.TB13CV44; begin end;
procedure TB13C.TB13CV48; begin end;
procedure TB13C.TB13CV4C; begin end;
procedure TB13C.TB13CV50; begin end;
procedure TB13C.TB13CV54; begin end;
procedure TB13C.TB13CV58; begin end;
procedure TB13C.TB13CV5C; begin end;
procedure TB13C.TB13CV60; begin end;
procedure TB13C.TB13CV64; begin end;
procedure TB13C.TB13CV68; begin end;
procedure TB13C.TB13CV6C; begin end;
procedure TB13C.TB13CV70; begin end;
procedure TB13C.TB13CV74; begin end;
procedure TB13C.TB13CV78; begin end;
procedure TB13C.TB13CV7C; begin end;
procedure TB13C.TB13CV80; begin end;
procedure TB13C.TB13CV84; begin end;
procedure TB13C.TB13CV88; begin end;
procedure TB13C.TB13CV8C; begin end;
procedure TB13C.TB13CV90; begin end;
procedure TB13C.TB13CV94; begin end;
procedure TB13C.TB13CV98; begin end;
procedure TB13C.TB13CV9C; begin end;
procedure TB13C.TB13CVA0; begin end;
procedure TB13C.TB13CVA4; begin end;
procedure TB13C.TB13CVA8; begin end;
procedure TB13C.TB13CVAC; begin end;
procedure TB13C.TB13CVB0; begin end;
procedure TB13C.TB13CVB4; begin end;
procedure TB13C.TB13CVB8; begin end;
procedure TB13C.TB13CVBC; begin end;
procedure TB13C.TB13CVC0; begin end;
procedure TB13C.TB13CVC4; begin end;
procedure TB13C.TB13CVC8; begin end;
procedure TB13C.TB13CVCC; begin end;
procedure TB13C.TB13CVD0; begin end;
procedure TB13C.TB13CVD4; begin end;
procedure TB13C.TB13CVD8; begin end;
procedure TB13C.TB13CVDC; begin end;
procedure TB13C.TB13CVE0; begin end;
procedure TB13C.TB13CVE4; begin end;
procedure TB13C.TB13CVE8; begin end;
procedure TB13C.TB13CVEC; begin end;
procedure TB13C.TB13CVF0; begin end;
procedure TB13C.TB13CVF4; begin end;
procedure TB13C.TB13CVF8; begin end;
procedure TB13C.TB13CVFC; begin end;
procedure TB13C.TB13CV100; begin end;
procedure TB13C.TB13CV104; begin end;
procedure TB13C.TB13CV108; begin end;
procedure TB13C.TB13CV10C; begin end;
procedure TB13C.TB13CV110; begin end;
procedure TB13C.TB13CV114; begin end;
procedure TB13C.TB13CV118; begin end;
procedure TB13C.TB13CV11C; begin end;
procedure TB13C.TB13CV120; begin end;
procedure TB13C.TB13CV124; begin end;
procedure TB13C.TB13CV128; begin end;
procedure TB13C.TB13CV12C; begin end;
procedure TB13C.TB13CV130; begin end;
procedure TB13C.TB13CV134; begin end;
procedure TB13C.TB13CV138; begin end;
procedure TB13C.TB13CV13C; begin end;
procedure TB13C.TB13CV140; begin end;
procedure TB13C.TB13CV144; begin end;
procedure TB13C.TB13CV148; begin end;
procedure TB13C.TB13CV14C; begin end;
procedure TB13C.TB13CV150; begin end;
procedure TB13C.TB13CV154; begin end;
procedure TB13C.TB13CV158; begin end;
procedure TB13C.TB13CV15C; begin end;
procedure TB13C.TB13CV160; begin end;
procedure TB13C.TB13CV164; begin end;
procedure TB13C.TB13CV168; begin end;
procedure TB13C.TB13CV16C; begin end;
procedure TB13C.V170(const S: string); begin end;
procedure TB148.dep_005D1EE8; begin end;
procedure TB150.dep_007790E4(B: Boolean); begin end;
procedure TB150.TB150V0; begin end;
procedure TB150.TB150V4; begin end;
procedure TB150.TB150V8; begin end;
procedure TB150.TB150VC; begin end;
procedure TB150.TB150V10; begin end;
procedure TB150.TB150V14; begin end;
procedure TB150.TB150V18; begin end;
procedure TB150.TB150V1C; begin end;
procedure TB150.TB150V20; begin end;
procedure TB150.TB150V24; begin end;
procedure TB150.TB150V28; begin end;
procedure TB150.TB150V2C; begin end;
procedure TB150.TB150V30; begin end;
procedure TB150.TB150V34; begin end;
procedure TB150.V38(B: Boolean); begin end;
procedure TB5C.dep_004CFEDC; begin end;
procedure TB5C.dep_004CFEF4; begin end;
procedure TB5C.dep_004CFEF8; begin end;
procedure TB5C.dep_004CFEE0; begin end;
procedure T1F8CC.dep_008185E8; begin end;
procedure T1F8CC.dep_0081805C; begin end;
procedure T1F8CC.dep_008177F0(I, J: Integer); begin end;
procedure T1F8E8.dep_007829A4(var R: TR264); begin end;
procedure T068.dep_005733F0; begin end;
function T068.dep_00572DF0(P: Integer): Integer; begin Result := 0; end;
procedure T238.dep_00828630; begin end;
procedure T238.dep_00828450; begin end;
procedure T238.dep_00828254; begin end;
procedure T238.T238V0; begin end;
procedure T238.T238V4; begin end;
procedure T238.T238V8; begin end;
procedure T238.T238VC; begin end;
procedure T238.T238V10; begin end;
procedure T238.T238V14; begin end;
procedure T238.T238V18; begin end;
procedure T238.T238V1C; begin end;
procedure T238.T238V20; begin end;
procedure T238.T238V24; begin end;
procedure T238.T238V28; begin end;
procedure T238.T238V2C; begin end;
procedure T238.T238V30; begin end;
procedure T238.T238V34; begin end;
procedure T238.T238V38; begin end;
procedure T238.T238V3C; begin end;
procedure T238.T238V40; begin end;
procedure T238.T238V44; begin end;
procedure T238.T238V48; begin end;
procedure T238.T238V4C; begin end;
procedure T238.T238V50; begin end;
procedure T238.T238V54; begin end;
procedure T238.T238V58; begin end;
procedure T238.T238V5C; begin end;
procedure T238.T238V60; begin end;
procedure T238.T238V64; begin end;
procedure T238.T238V68; begin end;
procedure T238.T238V6C; begin end;
procedure T238.T238V70; begin end;
procedure T238.T238V74; begin end;
procedure T238.V78; begin end;
procedure T248.dep_0076CAF4; begin end;
procedure T584.dep_00584398; begin end;
function T228.dep_0059E024: Boolean; begin Result := False; end;
function T280.dep_004CA428: TV16; begin end;
function T280.dep_004CA360: TV16; begin end;
constructor TL.dep_008986C0; begin end;
procedure TL.dep_008990CC(const S: string); begin end;
function TL.dep_008990A4(I: Integer): Pointer; begin Result := nil; end;

procedure TX.dep_00717B7C; begin end;
procedure TX.dep_00717B14; begin end;
function TX.dep_007101F0: TB; begin Result := nil; end;
function TX.dep_00710260: T260; begin Result := nil; end;
function TX.dep_00710068: T068; begin Result := nil; end;
procedure TX.dep_00718044; begin end;
function TX.dep_00710070: T070; begin Result := nil; end;
function TX.dep_00710238: T238; begin Result := nil; end;
function TX.dep_007101F8: T1F8; begin Result := nil; end;
function TX.dep_00710248: T248; begin Result := nil; end;
function TX.dep_00710228: T228; begin Result := nil; end;
function TX.dep_00710280: T280; begin Result := nil; end;
procedure TX.dep_00710080(M: Byte; P: Integer); begin end;
procedure TX.dep_007145C8; begin end;
procedure TX.dep_00717B2C; begin end;
procedure TX.dep_00717534(Sender: TObject); begin end;
function dep_004BFA1C: Integer; begin Result := 0; end;
function dep_004C3618(const S: string): Boolean; begin Result := False; end;
function dep_004A6A5C(S: Single): Integer; begin Result := 0; end;

procedure TX.sub_007130A0(const P1: string; P2: Integer; A1, A2, A3, A4, A5, A6, A7, A8: Integer; const A9, A10, A11, A12, A13, A14, A15, A16: string; A17, A18: string; A19: Boolean; A20: string; A21: Boolean);
var
  Total, Done: Integer;
  OldMode: Byte;
  Lock: T4C0;
  R: TR264;
  Pos: TRec16;
  NoShow, Save: Boolean;
  L: TL;
  I, J: Integer;
begin
  while False and (@Done = nil) do ;
  FF1 := False;
  dep_00717B7C;
  dep_00717B14;
  OldMode := F74;
  if F74 = 2 then
    F68.dep_007406D0.dep_0076CAC4;
  F74 := 0;
  F50.F88.dep_00760CB8;
  NoShow := not A21;
  if NoShow then
    F198 := False;
  dep_007101F0.FE8.dep_005D8460;
  dep_007101F0.FEC.dep_005D9E14;
  dep_00710260.F34.dep_00425D38;
  F68.dep_00740878(0);
  F68.dep_00741258;
  F64.dep_0073D864;
  F5C.F4.dep_007D74F4;
  F60.dep_0078FFB0;
  F5C.F4.dep_007D750C;
  dep_00710068.dep_005733F0;
  F5C.dep_00739268(A7);
  dep_007101F0.F150.dep_007790E4(A19);
  dep_007101F0.F150.V38(A19);
  F5C.dep_00739B6C(A2, A3, 0);
  F58.F34.FB8.FAC.dep_0058DD30;
  dep_007101F0.F13C.dep_0076AF78;
  dep_007101F0.F13C.dep_0076AF20(65);
  dep_007101F0.F13C.dep_0076AF20(25);
  dep_007101F0.F13C.dep_0076AF20(5);
  dep_007101F0.F13C.dep_0076AF20(5);
  dep_007101F0.F13C.V170(F50.F108.dep_005DCBEC(F5C.F5C));
  dep_007101F0.F13C.dep_00769E24;
  if dep_007101F0.F5C.F50 <> nil then
  begin
    F54.dep_0057D060;
    dep_00718044;
  end;
  F40 := '';
  F44 := '';
  FEA := False;
  FEC := '';
  F154 := False;
  F168.F30.dep_00425D38;
  F7C := '';
  F80 := Format('OSWMap13.Map.Ver[%s]Build.Ver[%s]Core.Ver[%d]', ['0.0', dep_008FA504, 1]);
  if NoShow then
    F6C.dep_00735BF0;
  F1A8.dep_0071DE84;
  if NoShow then
    F6C.dep_00735B6C;
  F7C := P1;
  Lock := nil;
  if dep_00710070.F50 <> nil then
  begin
    if dep_004BFA1C = 0 then
      Lock := dep_00710070.F50.F20;
    if Lock <> nil then
      Lock.dep_004C0464;
  end;
  dep_00710238.dep_00828630;
  dep_00710238.dep_00828450;
  dep_00710238.V78;
  F50.F68.F1C.dep_008710C8;
  F50.F78.dep_0086224C;
  dep_007101F8.FCC.dep_008185E8;
  F50.F20.dep_00544A54;
  F50.F160.dep_008710C8;
  F50.F5C.F1C.dep_008710C8;
  F50.F98.dep_00871848;
  F50.FA0.dep_005682C0;
  F50.FA0.dep_005682EC;
  if Lock <> nil then
    Lock.dep_004C04C8;
  F1A8.F68 := dep_00717534;
  with F1A8.F48 do
  begin
    dep_00731388(dep_00731414(P2));
    dep_007313E8.F1C.dep_00730DC4(A1);
  end;
  if F1A8.F4.F1C <> A4 then
  begin
    F1A8.F4.F1C := A4;
    F1A8.dep_0071DA24;
    F1A8.dep_0071DCC4;
  end;
  F1A8.F5C.FB0 := A18;
  if A18 = '' then
    F1A8.F4.F4C := False
  else
    F1A8.F4.F4C := True;
  with F1A8 do
  begin
    F18 := A6;
    F1C := A5;
  end;
  F1A8.dep_007215EC;
  F1A8.dep_00721850(A17, 0);
  with F1A8.F4 do
    if F60.dep_0078F90C(F34) <> nil then
    begin
      F60.dep_0078F90C(F34).dep_0078E444(0);
      F60.dep_0078F90C(F34).dep_0078E320(dep_00710068.dep_00572DF0(F38));
    end;
  F5C.F28.dep_00851C5C(A8);
  if A9 <> '' then
    if dep_004C3618(A9) then
    begin
      L := dep_00894E68.dep_008986C0;
      L.dep_008990CC(A9);
      if L.dep_008990A4(0) <> nil then
        F5C.F88.dep_00898270(L.dep_008990A4(0), 0);
      L.Destroy;
    end;
  if A10 <> '' then
    if dep_004C3618(A10) then
      F5C.F34.dep_00861330(A10);
  if A11 <> '' then
    if dep_004C3618(A11) then
      F5C.dep_00739C28.dep_00834A90(A11);
  if A12 <> '' then
    if dep_004C3618(A12) then
    begin
      L := dep_00894E68.dep_008986C0;
      L.dep_008990CC(A12);
      if L.dep_008990A4(0) <> nil then
        F5C.F40.dep_008363F4(L.dep_008990A4(0));
      L.Destroy;
    end;
  if A13 <> '' then
    if dep_004C3618(A13) then
      F5C.F58.dep_00862854(A13);
  F5C.F44 := A14;
  if A15 <> '' then
    if dep_004C3618(A15) then
      F5C.dep_00739C44.dep_0076EBE8(A15);
  dep_00710248.F2C0.dep_00863A64;
  F5C.F58.dep_00863A64;
  F60.F44.FC.dep_00863A64;
  for I := F60.dep_0078FFF4 - 1 downto 0 do
  begin
    F60.dep_0078F8E4(I).F24.dep_00863A64;
    F60.dep_0078F8E4(I).F28.dep_00863A64;
  end;
  if A20 <> '' then
    F5C.F58.dep_008638E0(A20);
  if A16 <> '' then
    F5C.dep_00739C44.F2C0.dep_008638E0(A16);
  Lock := nil;
  if dep_00710070.F50 <> nil then
  begin
    if dep_004BFA1C = 0 then
      Lock := dep_00710070.F50.F20;
    if Lock <> nil then
      Lock.dep_004C0464;
    FillChar(R, SizeOf(R), 0);
    R.P0 := dep_00710070;
    R.B61 := dep_00710070.F54;
    R.B62 := dep_00710070.F55;
    R.B100 := dep_00710070.F50.F110;
    R.B60 := 0;
    R.VF0 := dep_00710070.F50.F11C.F18;
    R.V08 := dep_00710280.dep_004CA428;
    R.V18 := dep_00710280.dep_004CA360;
    R.V68 := R.V08;
    R.V78 := R.V18;
    R.S88 := 1;
    R.S8C := dep_00710280.FA0 + dep_00710280.FA4;
    R.I3C := dep_00710070.F50.F108;
    R.I40 := dep_00710070.F50.F10C;
    R.I44 := 96;
    R.P38 := @dep_00710070.F50.F68;
    R.P64 := dep_00710070.F50.F18;
    R.B101 := 0;
    R.B102 := 1;
    dep_007101F8.FCC.dep_0081805C;
    Total := dep_007101F8.FCC.F134 * dep_007101F8.FCC.F138;
    Done := 0;
    for I := dep_007101F8.FCC.F134 - 1 downto 0 do
      for J := dep_007101F8.FCC.F138 - 1 downto 0 do
      begin
        dep_007101F8.FCC.dep_008177F0(I, J);
        Inc(Done);
        if dep_007101F0.F13C.dep_00769D0C(2, dep_004A6A5C(Done / Total * 100)) then
          if dep_007101F0.F5C.F50 <> nil then
          begin
            F54.dep_0057D060;
            dep_00718044;
          end;
      end;
    if dep_007101F8.FE8.F15C then
      if dep_007101F8.FE8.F64 then
        dep_007101F8.FE8.dep_007829A4(R);
  end;
  try
    dep_007101F0.F5C.dep_004CFEDC;
    dep_007101F0.F5C.dep_004CFEF4;
    dep_00710080(OldMode, 0);
  finally
    dep_007101F0.F5C.dep_004CFEF8;
    dep_007101F0.F5C.dep_004CFEE0;
  end;
  if dep_00710070.F50 <> nil then
  begin
    try
      Total := F50.F98.dep_00425DDC;
      for I := 0 to F50.FA0.dep_00425DDC - 1 do
      begin
        if F50.FA0.dep_00567E34(I).F15 then
          F50.FA0.dep_00567E34(I).dep_00567A88(True);
        if F50.FA0.dep_00567E34(I).dep_00567AB4 then
          Inc(Total);
      end;
      Done := 0;
      for I := 0 to F50.FA0.dep_00425DDC - 1 do
        if F50.FA0.dep_00567E34(I).dep_00567AB4 then
        begin
          F50.FA0.dep_00567E34(I).FC.dep_00565BB0(R);
          Inc(Done);
          if dep_007101F0.F13C.dep_00769D0C(1, dep_004A6A5C(Done / Total * 100)) then
            if dep_007101F0.F5C.F50 <> nil then
            begin
              F54.dep_0057D060;
              dep_00718044;
            end;
        end;
      F50.F5C.F1C.dep_00871118;
      F50.F160.dep_00871118;
      for I := 0 to F50.F98.dep_00425DDC - 1 do
      begin
        Inc(Done);
        F50.F98.dep_008714CC(I).F14.dep_00871118;
        if dep_007101F0.F13C.dep_00769D0C(1, dep_004A6A5C(Done / Total * 100)) then
          if dep_007101F0.F5C.F50 <> nil then
          begin
            F54.dep_0057D060;
            dep_00718044;
          end;
      end;
      if dep_00710228.dep_0059E024 then
        dep_00710228.FBC.dep_00584398;
      dep_00710228.FC0.dep_00584398;
      if dep_007101F0.F13C.dep_00769D0C(1, 100) then
        if dep_007101F0.F5C.F50 <> nil then
        begin
          F54.dep_0057D060;
          dep_00718044;
        end;
    finally
    end;
    if dep_007101F0.F13C.dep_00769D0C(2, 100) then
      if dep_007101F0.F5C.F50 <> nil then
      begin
        F54.dep_0057D060;
        dep_00718044;
      end;
    Total := 0;
    for I := F50.F78.dep_00425DDC - 1 downto 0 do
      with F50.F78.dep_00861F00(I).FC.F30 do
        for J := dep_00425DDC - 1 downto 0 do
          if dep_00514CE0(J).F45 then
            Inc(Total);
    Done := 0;
    for I := F50.F78.dep_00425DDC - 1 downto 0 do
      with F50.F78.dep_00861F00(I).FC.F30 do
        for J := dep_00425DDC - 1 downto 0 do
        begin
          dep_00514CE0(J).dep_00514BE8(dep_00514CE0(J).F45);
          if dep_00514CE0(J).F45 then
          begin
            Inc(Done);
            if dep_007101F0.F13C.dep_00769D0C(3, dep_004A6A5C(Done / Total * 100)) then
              if dep_007101F0.F5C.F50 <> nil then
              begin
                F54.dep_0057D060;
                dep_00718044;
              end;
          end;
        end;
    if dep_007101F0.F13C.dep_00769D0C(3, 100) then
      if dep_007101F0.F5C.F50 <> nil then
      begin
        F54.dep_0057D060;
        dep_00718044;
      end;
  end;
  if Lock <> nil then
    Lock.dep_004C04C8;
  if dep_00710070.F50 = nil then
    dep_007101F0.F11C.dep_00773848
  else
  begin
    F54.dep_0057D060;
    dep_00718044;
    Pos.D := dep_008F5CC4;
    Pos.P := FE0;
    dep_007101F0.FB8.V30(Pos);
    dep_007101F0.F11C.F190 := False;
    dep_007101F0.F11C.V30(Pos);
    F54.dep_0057D060;
    dep_00718044;
    Save := F58.F34.FD2;
    dep_007101F0.FD2 := False;
    dep_007101F0.V30(Pos);
    dep_007101F0.FD2 := Save;
    dep_007101F0.F148.dep_005D1EE8;
  end;
  if not A21 then
    F6C.dep_00735BE0;
  if F74 = 2 then
    dep_00710248.dep_0076CAF4;
  dep_00710238.dep_00828254;
  dep_007101F0.F13C.dep_00769E60;
  dep_007145C8;
  dep_00717B2C;
end;

end.
