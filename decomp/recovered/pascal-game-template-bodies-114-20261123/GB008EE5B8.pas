unit GB008EE5B8;
interface
uses GC008EE5B8;
type
TSet8 = set of 0..7;
TSet16 = set of 0..15;
TEv = procedure(Sender: TObject) of object;
T11C = class(TObject)
  procedure dep_004E9A90(const A: TV4);
end;
T12C = class(TObject)
  procedure dep_004D0BC8(S: Single);
  procedure dep_004D0BE4(S: Single);
  procedure dep_004D0CA8(B: Boolean);
end;
{$A1}
T968 = class(TObject)
  Pad0: array[0..$117] of Byte;
  F11C: T11C;
  Pad1: array[0..$2] of Byte;
  F123: TSet16;
  Pad2: array[0..$6] of Byte;
  F12C: T12C;
  procedure dep_004D274C(B: Boolean);
  procedure dep_004D286C(B: Boolean);
  procedure dep_004D285C(B: Boolean);
  procedure dep_004D27B4(S: TSet16);
end;
{$A8}
TP30 = class(TObject)
  Pad0: array[0..$EB] of Byte;
  FF0: TEv;
  FF8: Integer;
  procedure dep_0057B1C4(X: Integer);
  procedure dep_0057B7FC(B: Byte);
end;
TP54 = class(TObject)
  Pad0: array[0..$2B] of Byte;
  F30: TP30;
  procedure dep_0057C668(B: Byte);
  procedure dep_0057D2C0;
  procedure dep_0057CE60(B: Boolean);
  procedure dep_0057CE74(B: Boolean);
  function dep_0057C968: T968;
  procedure dep_0057C600(B: Boolean);
  function dep_0057C964: Byte;
  procedure dep_0057CE88(B: Byte);
  procedure dep_0057D3E4(A, B: Integer);
  procedure dep_0057CCE8(E: TEv);
  procedure dep_0057CCC4(E: TEv);
  procedure dep_0057CD0C(E: TEv);
  procedure dep_0057CD30(E: TEv);
  procedure dep_0057D2F4;
end;
T138 = class(TObject)
  function dep_005DDBE8(const S: string): string;
end;
T140 = class(TObject)
  function dep_005DED98(const S: string): WideString;
end;
TP50 = class(TObject)
  Pad0: array[0..$133] of Byte;
  F138: T138;
  Pad1: array[0..$3] of Byte;
  F140: T140;
  Pad2: array[0..$1F] of Byte;
  F164: Integer;
end;
TP70 = class(TObject)
  procedure dep_0050ACA8(B: Boolean);
end;
T906 = class(TObject)
  function dep_00492324: Integer;
end;
TProj = class(TObject)
  Pad0: array[0..$4B] of Byte;
  F50: TP50;
  F54: TP54;
  Pad1: array[0..$17] of Byte;
  F70: TP70;
  constructor dep_00710C3C(A: T906; const S: string; B: Byte; C: Integer; D: TObject);
end;
TProjC = class of TProj;
T479 = class(TObject)
  procedure dep_00479174;
end;
T705 = class(TObject)
  Pad0: array[0..$43] of Byte;
  F48: Boolean;
end;
TF2F8 = class(TObject)
  Pad0: array[0..$63] of Byte;
  F68: TEv;
  F70: TEv;
end;
TF30C = class(TObject)
  procedure V00; virtual;
  procedure V04; virtual;
  procedure V08; virtual;
  procedure V0C; virtual;
  procedure V10; virtual;
  procedure V14; virtual;
  procedure V18; virtual;
  procedure V1C; virtual;
  procedure V20; virtual;
  procedure V24; virtual;
  procedure V28; virtual;
  procedure V2C; virtual;
  procedure V30; virtual;
  procedure V34; virtual;
  procedure V38; virtual;
  procedure V3C; virtual;
  procedure V40; virtual;
  procedure V44; virtual;
  procedure V48; virtual;
  procedure V4C; virtual;
  procedure V50; virtual;
  procedure V54; virtual;
  procedure V58; virtual;
  procedure V5C; virtual;
  procedure V60; virtual;
  procedure V64; virtual;
  procedure V68; virtual;
  procedure V6C; virtual;
  procedure V70; virtual;
  procedure V74; virtual;
  procedure V78; virtual;
  procedure V7C; virtual;
  procedure V80; virtual;
  procedure V84; virtual;
  procedure V88; virtual;
  procedure V8C; virtual;
  procedure V90; virtual;
  procedure V94; virtual;
  procedure V98; virtual;
  procedure V9C; virtual;
  procedure VA0; virtual;
  procedure VA4; virtual;
  procedure VA8; virtual;
  procedure VAC; virtual;
  procedure VB0; virtual;
  procedure VB4; virtual;
  procedure VB8; virtual;
  procedure VBC; virtual;
  procedure VC0; virtual;
  procedure VC4; virtual;
  procedure VC8; virtual;
  procedure VCC; virtual;
  procedure VD0; virtual;
  procedure VD4; virtual;
  procedure VD8; virtual;
  procedure VDC; virtual;
  procedure VE0; virtual;
  procedure VE4; virtual;
  procedure VE8; virtual;
  procedure VEC; virtual;
  procedure dep_0048BD40(N: Integer);
end;
TF310 = class(TObject)
  procedure dep_004446A4(B: Boolean);
end;
TF314 = class(TObject)
  procedure dep_008D242C(X: Integer);
  procedure dep_008D240C;
end;
TX = class(TObject)
  Pad0: array[0..$43] of Byte;
  F48: Integer;
  F4C: Integer;
  Pad1: array[0..$267] of Byte;
  F2B8: TEv;
  Pad2: array[0..$37] of Byte;
  F2F8: TF2F8;
  F2FC: TProj;
  F300: Integer;
  F304: Boolean;
  F305: Boolean;
  Pad3: array[0..$5] of Byte;
  F30C: TF30C;
  F310: TF310;
  F314: TF314;
  procedure V00; virtual;
  procedure V04; virtual;
  procedure V08; virtual;
  procedure V0C; virtual;
  procedure V10; virtual;
  procedure V14; virtual;
  procedure V18; virtual;
  procedure V1C; virtual;
  procedure V20; virtual;
  procedure V24; virtual;
  procedure V28; virtual;
  procedure V2C; virtual;
  procedure V30; virtual;
  procedure V34; virtual;
  procedure V38; virtual;
  procedure V3C; virtual;
  procedure V40; virtual;
  procedure V44; virtual;
  procedure V48; virtual;
  procedure V4C; virtual;
  procedure V50; virtual;
  procedure V54; virtual;
  procedure V58; virtual;
  procedure V5C; virtual;
  procedure V60; virtual;
  procedure V64; virtual;
  procedure V68; virtual;
  procedure V6C; virtual;
  procedure V70; virtual;
  procedure V74; virtual;
  procedure V78; virtual;
  procedure V7C; virtual;
  procedure V80; virtual;
  procedure V84; virtual;
  procedure V88; virtual;
  procedure V8C; virtual;
  procedure V90; virtual;
  procedure V94; virtual;
  procedure V98; virtual;
  procedure V9C; virtual;
  procedure VA0; virtual;
  procedure VA4; virtual;
  procedure VA8; virtual;
  procedure VAC; virtual;
  procedure VB0; virtual;
  procedure VB4; virtual;
  procedure VB8; virtual;
  procedure VBC; virtual;
  procedure VC0; virtual;
  procedure VC4; virtual;
  procedure dep_0048B2A0(X: Integer);
  procedure dep_0048B27C(X: Integer);
  procedure dep_0048B2C8(X: Integer);
  procedure dep_0048B2EC(X: Integer);
  procedure dep_004765D8(B: Byte);
  procedure dep_004765AC(S: TSet8);
  procedure dep_00475C58(B: Boolean);
  procedure dep_0048BD94;
  function dep_0048B57C: Integer;
  function dep_0048B538: Integer;
  procedure dep_008F0214(Sender: TObject);
  procedure dep_008F0884(Sender: TObject);
  procedure dep_008F0918(Sender: TObject);
  procedure dep_008F00B0(Sender: TObject);
  procedure dep_008F001C(Sender: TObject);
  procedure dep_008F0068(Sender: TObject);
  procedure dep_008F00FC(Sender: TObject);
  procedure sub_008EE5B8(P: Byte);
end;
function dep_004A6E54(A, B, C: Integer): Integer;
function dep_008D34BC: T479;
function dep_00705944: T705;
procedure dep_00440B90(const S: string);
procedure dep_008D34E0;
procedure dep_00408E1C(H: Integer; S: PWideChar); stdcall;
procedure dep_00408E5C(H, N: Integer); stdcall;
function dep_00408B24(H, N: Integer): Integer; stdcall;
function dep_00408DE4(H, N, V: Integer): Integer; stdcall;
var dep_00906068: T906; dep_0070EF78: TProjC;
implementation
function dep_004A6E54(A, B, C: Integer): Integer; begin end;
function dep_008D34BC: T479; begin end;
function dep_00705944: T705; begin end;
procedure dep_00440B90(const S: string); begin end;
procedure dep_008D34E0; begin end;
procedure dep_00408E1C(H: Integer; S: PWideChar); stdcall; begin end;
procedure dep_00408E5C(H, N: Integer); stdcall; begin end;
function dep_00408B24(H, N: Integer): Integer; stdcall; begin end;
function dep_00408DE4(H, N, V: Integer): Integer; stdcall; begin end;
procedure T11C.dep_004E9A90(const A: TV4); begin end;
procedure T12C.dep_004D0BC8(S: Single); begin end;
procedure T12C.dep_004D0BE4(S: Single); begin end;
procedure T12C.dep_004D0CA8(B: Boolean); begin end;
procedure T968.dep_004D274C(B: Boolean); begin end;
procedure T968.dep_004D286C(B: Boolean); begin end;
procedure T968.dep_004D285C(B: Boolean); begin end;
procedure T968.dep_004D27B4(S: TSet16); begin end;
procedure TP30.dep_0057B1C4(X: Integer); begin end;
procedure TP30.dep_0057B7FC(B: Byte); begin end;
procedure TP54.dep_0057C668(B: Byte); begin end;
procedure TP54.dep_0057D2C0; begin end;
procedure TP54.dep_0057CE60(B: Boolean); begin end;
procedure TP54.dep_0057CE74(B: Boolean); begin end;
function TP54.dep_0057C968: T968; begin end;
procedure TP54.dep_0057C600(B: Boolean); begin end;
function TP54.dep_0057C964: Byte; begin end;
procedure TP54.dep_0057CE88(B: Byte); begin end;
procedure TP54.dep_0057D3E4(A, B: Integer); begin end;
procedure TP54.dep_0057CCE8(E: TEv); begin end;
procedure TP54.dep_0057CCC4(E: TEv); begin end;
procedure TP54.dep_0057CD0C(E: TEv); begin end;
procedure TP54.dep_0057CD30(E: TEv); begin end;
procedure TP54.dep_0057D2F4; begin end;
function T138.dep_005DDBE8(const S: string): string; begin end;
function T140.dep_005DED98(const S: string): WideString; begin end;
procedure TP70.dep_0050ACA8(B: Boolean); begin end;
function T906.dep_00492324: Integer; begin end;
constructor TProj.dep_00710C3C(A: T906; const S: string; B: Byte; C: Integer; D: TObject); begin end;
procedure T479.dep_00479174; begin end;
procedure TF30C.V00; begin end;
procedure TF30C.V04; begin end;
procedure TF30C.V08; begin end;
procedure TF30C.V0C; begin end;
procedure TF30C.V10; begin end;
procedure TF30C.V14; begin end;
procedure TF30C.V18; begin end;
procedure TF30C.V1C; begin end;
procedure TF30C.V20; begin end;
procedure TF30C.V24; begin end;
procedure TF30C.V28; begin end;
procedure TF30C.V2C; begin end;
procedure TF30C.V30; begin end;
procedure TF30C.V34; begin end;
procedure TF30C.V38; begin end;
procedure TF30C.V3C; begin end;
procedure TF30C.V40; begin end;
procedure TF30C.V44; begin end;
procedure TF30C.V48; begin end;
procedure TF30C.V4C; begin end;
procedure TF30C.V50; begin end;
procedure TF30C.V54; begin end;
procedure TF30C.V58; begin end;
procedure TF30C.V5C; begin end;
procedure TF30C.V60; begin end;
procedure TF30C.V64; begin end;
procedure TF30C.V68; begin end;
procedure TF30C.V6C; begin end;
procedure TF30C.V70; begin end;
procedure TF30C.V74; begin end;
procedure TF30C.V78; begin end;
procedure TF30C.V7C; begin end;
procedure TF30C.V80; begin end;
procedure TF30C.V84; begin end;
procedure TF30C.V88; begin end;
procedure TF30C.V8C; begin end;
procedure TF30C.V90; begin end;
procedure TF30C.V94; begin end;
procedure TF30C.V98; begin end;
procedure TF30C.V9C; begin end;
procedure TF30C.VA0; begin end;
procedure TF30C.VA4; begin end;
procedure TF30C.VA8; begin end;
procedure TF30C.VAC; begin end;
procedure TF30C.VB0; begin end;
procedure TF30C.VB4; begin end;
procedure TF30C.VB8; begin end;
procedure TF30C.VBC; begin end;
procedure TF30C.VC0; begin end;
procedure TF30C.VC4; begin end;
procedure TF30C.VC8; begin end;
procedure TF30C.VCC; begin end;
procedure TF30C.VD0; begin end;
procedure TF30C.VD4; begin end;
procedure TF30C.VD8; begin end;
procedure TF30C.VDC; begin end;
procedure TF30C.VE0; begin end;
procedure TF30C.VE4; begin end;
procedure TF30C.VE8; begin end;
procedure TF30C.VEC; begin end;
procedure TF30C.dep_0048BD40(N: Integer); begin end;
procedure TF310.dep_004446A4(B: Boolean); begin end;
procedure TF314.dep_008D242C(X: Integer); begin end;
procedure TF314.dep_008D240C; begin end;
procedure TX.V00; begin end;
procedure TX.V04; begin end;
procedure TX.V08; begin end;
procedure TX.V0C; begin end;
procedure TX.V10; begin end;
procedure TX.V14; begin end;
procedure TX.V18; begin end;
procedure TX.V1C; begin end;
procedure TX.V20; begin end;
procedure TX.V24; begin end;
procedure TX.V28; begin end;
procedure TX.V2C; begin end;
procedure TX.V30; begin end;
procedure TX.V34; begin end;
procedure TX.V38; begin end;
procedure TX.V3C; begin end;
procedure TX.V40; begin end;
procedure TX.V44; begin end;
procedure TX.V48; begin end;
procedure TX.V4C; begin end;
procedure TX.V50; begin end;
procedure TX.V54; begin end;
procedure TX.V58; begin end;
procedure TX.V5C; begin end;
procedure TX.V60; begin end;
procedure TX.V64; begin end;
procedure TX.V68; begin end;
procedure TX.V6C; begin end;
procedure TX.V70; begin end;
procedure TX.V74; begin end;
procedure TX.V78; begin end;
procedure TX.V7C; begin end;
procedure TX.V80; begin end;
procedure TX.V84; begin end;
procedure TX.V88; begin end;
procedure TX.V8C; begin end;
procedure TX.V90; begin end;
procedure TX.V94; begin end;
procedure TX.V98; begin end;
procedure TX.V9C; begin end;
procedure TX.VA0; begin end;
procedure TX.VA4; begin end;
procedure TX.VA8; begin end;
procedure TX.VAC; begin end;
procedure TX.VB0; begin end;
procedure TX.VB4; begin end;
procedure TX.VB8; begin end;
procedure TX.VBC; begin end;
procedure TX.VC0; begin end;
procedure TX.VC4; begin end;
procedure TX.dep_0048B2A0(X: Integer); begin end;
procedure TX.dep_0048B27C(X: Integer); begin end;
procedure TX.dep_0048B2C8(X: Integer); begin end;
procedure TX.dep_0048B2EC(X: Integer); begin end;
procedure TX.dep_004765D8(B: Byte); begin end;
procedure TX.dep_004765AC(S: TSet8); begin end;
procedure TX.dep_00475C58(B: Boolean); begin end;
procedure TX.dep_0048BD94; begin end;
function TX.dep_0048B57C: Integer; begin end;
function TX.dep_0048B538: Integer; begin end;
procedure TX.dep_008F0214(Sender: TObject); begin end;
procedure TX.dep_008F0884(Sender: TObject); begin end;
procedure TX.dep_008F0918(Sender: TObject); begin end;
procedure TX.dep_008F00B0(Sender: TObject); begin end;
procedure TX.dep_008F001C(Sender: TObject); begin end;
procedure TX.dep_008F0068(Sender: TObject); begin end;
procedure TX.dep_008F00FC(Sender: TObject); begin end;
procedure TX.sub_008EE5B8(P: Byte);
var B: Byte;
begin
  if P = 1 then
  begin
    B := 1;
    dep_0048B2A0(0);
    dep_0048B27C(0);
    dep_0048B2C8(dep_004A6E54(1280, 0, dep_00900038.dep_0047A1D0));
    dep_0048B2EC(dep_004A6E54(768, 0, dep_00900038.dep_0047A1C4));
    F2B8 := dep_008F0214;
    dep_004765D8(2);
    dep_004765AC([0, 1, 2]);
  end
  else if P = 2 then
  begin
    B := 1;
    dep_0048B2A0(0);
    dep_0048B27C(0);
    dep_0048B2C8(dep_00900038.dep_0047A1D0);
    dep_0048B2EC(dep_00900038.dep_0047A1C4);
    F2B8 := dep_008F0214;
    dep_004765D8(0);
    dep_004765AC([]);
  end
  else
  begin
    B := 0;
    dep_0048B2A0(0);
    dep_0048B27C(0);
    dep_0048B2C8(dep_004A6E54(F48, 0, dep_00900038.dep_0047A1D0));
    dep_0048B2EC(dep_004A6E54(F4C, 0, dep_00900038.dep_0047A1C4));
    F2B8 := nil;
    dep_004765D8(0);
    dep_004765AC([]);
  end;
  if not F305 then
    dep_008D34BC.dep_00479174;
  dep_00900034.dep_0047C6C8;
  Randomize;
  F2FC := dep_0070EF78.dep_00710C3C(dep_00906068, 'data\projects\project.main.prj', B, dep_00906068.dep_00492324, Self);
  F2FC.F70.dep_0050ACA8(False);
  if dep_00705944.F48 and (dep_008F4D44 <> nil) and (dep_008F4D44.F34.F14 > 0) then
    dep_00440B90('Warning. Error compiling scripts. Try to disable some mods via Mod Manager or verify steam cache.')
  else if dep_00705944.F48 then
    dep_00440B90('Warning. Error compiling scripts. Try to verify steam cache.');
  dep_00900034.dep_0047C3D4(F2FC.F50.F138.dep_005DDBE8('CORE.APP.TITLE'));
  if dep_00900034.dep_0047C388 = '' then
  begin
    dep_00900034.dep_0047C3D4(dep_00900034.dep_0047CF44);
    if F2FC.F50.F140.dep_005DED98('CORE.APP.TITLE') <> '' then
      dep_00408E1C(dep_00900034.F30, PWideChar(F2FC.F50.F140.dep_005DED98('CORE.APP.TITLE')));
  end;
  if F314 <> nil then
  begin
    F314.dep_008D242C(F2FC.F50.F164);
    F314.dep_008D240C;
    if F310 <> nil then
      F310.dep_004446A4(True);
  end;
  dep_008D34E0;
  if F30C <> nil then
  begin
    F30C.dep_0048BD40(-1);
    F30C.VEC;
  end;
  dep_00475C58(True);
  VC4;
  dep_0048BD94;
  dep_00408E5C(dep_00900034.F30, 0);
  dep_00408DE4(dep_00900034.F30, -20, dep_00408B24(dep_00900034.F30, -20) and not $40000 or $80);
  dep_00408E5C(dep_00900034.F30, 5);
  F304 := False;
  F2F8.F70 := dep_008F0884;
  F2F8.F68 := dep_008F0918;
  if B = 1 then
  begin
    F2FC.F54.dep_0057C668(1);
    F300 := F2FC.F54.F30.FF8;
  end
  else
  begin
    F2FC.F54.dep_0057C668(2);
    F300 := F2FC.F54.F30.FF8;
    F2FC.F54.F30.dep_0057B1C4(F300);
  end;
  F2FC.F54.dep_0057D2C0;
  F2FC.F54.F30.FF0 := dep_008F0214;
  F2FC.F54.dep_0057CE60(False);
  F2FC.F54.dep_0057CE74(False);
  F2FC.F54.dep_0057C968.F12C.dep_004D0BC8(25);
  F2FC.F54.dep_0057C968.F12C.dep_004D0BE4(50);
  F2FC.F54.dep_0057C968.F12C.dep_004D0CA8(True);
  F2FC.F54.dep_0057C968.dep_004D274C(False);
  F2FC.F54.dep_0057C968.F11C.dep_004E9A90(dep_008F590C);
  F2FC.F54.dep_0057C968.dep_004D286C(True);
  F2FC.F54.dep_0057C968.dep_004D285C(True);
  F2FC.F54.dep_0057C600(False);
  if not (3 in F2FC.F54.dep_0057C968.F123) then
    F2FC.F54.dep_0057C968.dep_004D27B4(F2FC.F54.dep_0057C968.F123 + [3]);
  if F2FC.F54.dep_0057C964 = 1 then
  begin
    F2FC.F54.dep_0057CE88(5);
    F2FC.F54.dep_0057D3E4(dep_0048B538, dep_0048B57C);
  end;
  F2FC.F54.dep_0057CCE8(dep_008F00B0);
  F2FC.F54.dep_0057CCC4(dep_008F001C);
  F2FC.F54.dep_0057CD0C(dep_008F0068);
  F2FC.F54.dep_0057CD30(dep_008F00FC);
  F2FC.F54.F30.dep_0057B7FC(3);
  F2FC.F54.dep_0057D2F4;
  F2FC.F70.dep_0050ACA8(True);
end;

end.
