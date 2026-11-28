unit GB008E998C;
interface
type
T2F8 = class(TObject) Pad0: array[0..$168-5] of Byte; F168: TObject; end;
TD62 = class(TObject) procedure dep_008E62DC(const W: WideString); end;
TDFB = class(TObject) procedure dep_008DFB2C(const W: WideString); end;
TE76 = class(TObject) procedure dep_008E765C(const W: WideString); end;
TDF9 = class(TObject) procedure dep_008DF924(const W: WideString); end;
T354 = class(TObject)
  procedure dep_008DCEFC(const W: WideString);
  function dep_008DCEE8: WideString;
end;
T360 = class(TObject)
  constructor dep_005DD9D0;
  procedure dep_005DDA5C(const S: string);
end;
T364 = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: T360;
  F10: Boolean;
  constructor dep_005DDECC;
  procedure dep_005DE590(const S: string);
end;
TItem = class(TObject)
  Pad0: array[0..$14-5] of Byte;
  F14: string;
  function dep_0089554C: Boolean;
end;
T368 = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: Boolean;
  constructor dep_008E7E74;
  procedure dep_008E8104(const S: string);
  function dep_008E8580: string;
  function dep_008E913C: TObject;
  function dep_008E815C: Integer;
  function dep_008E8254(I: Integer): TItem;
end;
T36C = class(TObject)
  Pad0: array[0..$58-5] of Byte;
  F58: string;
  constructor dep_008D2540;
  function dep_008D2F14(const S: string): Boolean;
end;
TSec = class(TObject)
  function dep_008967B4(const K: string; D: Boolean): Boolean;
  function dep_00896BAC(const K, D: string): string;
  procedure dep_00898270(O: TObject; B: Boolean);
end;
TIni = class(TObject)
  constructor dep_008986C0;
  procedure dep_008990CC(const S: string);
  function dep_0089909C: Integer;
  procedure dep_00899DBC(A, B, C, D: Integer);
  function dep_008990A4(N: Integer): TSec;
  procedure dep_00898698;
end;
T705 = class(TObject) procedure dep_0070ACA0(const S: string); end;
TQ = class(TObject) class procedure dep_004E659C(const S: string; O: TObject; N: Integer); end;
TCtl = class(TObject) procedure dep_0048BA54(B: Boolean); end;
TCB = class(TObject) procedure dep_004524B4(B: Boolean); end;
T360C = class of T360;
T364C = class of T364;
T368C = class of T368;
T36CC = class of T36C;
TIniC = class of TIni;
TQC = class of TQ;
PObject = ^TObject;
TP = class(TObject)
  constructor Create(AOwner: TObject);
  procedure dep_0048BB64(const S: string);
end;
TX = class(TP)
  Pad0: array[0..755] of Byte;
  F2F8: T2F8;
  Pad1: array[0..31] of Byte;
  F31C: TD62;
  F320: TD62;
  F324: TD62;
  F328: TD62;
  F32C: TDFB;
  Pad2: array[0..3] of Byte;
  F334: TE76;
  F338: TE76;
  F33C: TE76;
  F340: TE76;
  F344: TE76;
  F348: TDFB;
  F34C: TDF9;
  F350: TDF9;
  F354: T354;
  Pad3: array[0..3] of Byte;
  F35C: TD62;
  F360: T360;
  F364: T364;
  F368: T368;
  F36C: T36C;
  Pad4: array[0..0] of Byte;
  F371: Boolean;
  Pad5: array[0..21] of Byte;
  F388: Boolean;
  constructor Create(AOwner: TObject);
  function dep_008EA368(const K: string): WideString;
  function dep_008EDE08(const S: string): TObject;
  procedure dep_008ED914;
end;
var
  dep_004E62A8: TQC;
  dep_005DD88C: T360C;
  dep_005DD930: T364C;
  dep_008E7E08: T368C;
  dep_008D24B0: T36CC;
  dep_00894E68: TIniC;
  dep_008FCB10: PObject;
  dep_008E72B4: TClass;
  dep_008E581C: TClass;
  dep_0044171C: TClass;
procedure dep_00607E30(B: Boolean);
procedure dep_00607E5C(B: Boolean);
function dep_004C3618(const S: string): Boolean;
function dep_0089B520(const S: string; N: Integer): Integer;
function dep_00891EE0: string;
function dep_0040BE30(const A, B: string): Boolean;
function dep_0040CEB0(const S: string): Boolean;
function dep_00705944: T705;
implementation
const HW = 'hardware.info';
procedure TD62.dep_008E62DC(const W: WideString); begin end;
procedure TDFB.dep_008DFB2C(const W: WideString); begin end;
procedure TE76.dep_008E765C(const W: WideString); begin end;
procedure TDF9.dep_008DF924(const W: WideString); begin end;
procedure T354.dep_008DCEFC(const W: WideString); begin end;
function T354.dep_008DCEE8: WideString; begin Result := ''; end;
constructor T360.dep_005DD9D0; begin end;
procedure T360.dep_005DDA5C(const S: string); begin end;
constructor T364.dep_005DDECC; begin end;
procedure T364.dep_005DE590(const S: string); begin end;
function TItem.dep_0089554C: Boolean; begin Result := False; end;
constructor T368.dep_008E7E74; begin end;
procedure T368.dep_008E8104(const S: string); begin end;
function T368.dep_008E8580: string; begin Result := ''; end;
function T368.dep_008E913C: TObject; begin Result := nil; end;
function T368.dep_008E815C: Integer; begin Result := 0; end;
function T368.dep_008E8254(I: Integer): TItem; begin Result := nil; end;
constructor T36C.dep_008D2540; begin end;
function T36C.dep_008D2F14(const S: string): Boolean; begin Result := False; end;
function TSec.dep_008967B4(const K: string; D: Boolean): Boolean; begin Result := False; end;
function TSec.dep_00896BAC(const K, D: string): string; begin Result := ''; end;
procedure TSec.dep_00898270(O: TObject; B: Boolean); begin end;
constructor TIni.dep_008986C0; begin end;
procedure TIni.dep_008990CC(const S: string); begin end;
function TIni.dep_0089909C: Integer; begin Result := 0; end;
procedure TIni.dep_00899DBC(A, B, C, D: Integer); begin end;
function TIni.dep_008990A4(N: Integer): TSec; begin Result := nil; end;
procedure TIni.dep_00898698; begin end;
procedure T705.dep_0070ACA0(const S: string); begin end;
class procedure TQ.dep_004E659C(const S: string; O: TObject; N: Integer); begin end;
procedure TCtl.dep_0048BA54(B: Boolean); begin end;
procedure TCB.dep_004524B4(B: Boolean); begin end;
constructor TP.Create(AOwner: TObject); begin end;
procedure TP.dep_0048BB64(const S: string); begin end;
function TX.dep_008EA368(const K: string): WideString; begin Result := ''; end;
function TX.dep_008EDE08(const S: string): TObject; begin Result := nil; end;
procedure TX.dep_008ED914; begin end;
procedure dep_00607E30(B: Boolean); begin end;
procedure dep_00607E5C(B: Boolean); begin end;
function dep_004C3618(const S: string): Boolean; begin Result := False; end;
function dep_0089B520(const S: string; N: Integer): Integer; begin Result := 0; end;
function dep_00891EE0: string; begin Result := ''; end;
function dep_0040BE30(const A, B: string): Boolean; begin Result := False; end;
function dep_0040CEB0(const S: string): Boolean; begin Result := False; end;
function dep_00705944: T705; begin Result := nil; end;
constructor TX.Create(AOwner: TObject);
var
  S: string;
  S2: string;
  B: Boolean;
  Ini: TIni;
  O: TObject;
  I: Integer;
begin
  dep_00607E30(True);
  dep_00607E5C(True);
  inherited Create(AOwner);
  if dep_004C3618('.\data\images\header.bmp') then
    dep_004E62A8.dep_004E659C('.\data\images\header.bmp', F2F8.F168, 0);
  if dep_0089B520('showdetectinfo', 1) > 0 then F388 := True else F388 := False;
  F360 := dep_005DD88C.dep_005DD9D0;
  F364 := dep_005DD930.dep_005DDECC;
  F364.FC := F360;
  F364.F10 := True;
  F368 := dep_008E7E08.dep_008E7E74;
  F368.dep_008E8104('.\data\resources\config.res');
  F354.dep_008DCEFC('player0');
  Ini := dep_00894E68.dep_008986C0;
  Ini.dep_008990CC('.\data\projects\project.main.prj');
  if Ini.dep_0089909C = 0 then Ini.dep_00899DBC(0, 0, 0, 0);
  F368.FC := Ini.dep_008990A4(0).dep_008967B4('SaveToGameRoot', False);
  F36C := dep_008D24B0.dep_008D2540;
  if F368.FC then S := HW
  else S := dep_00891EE0 + HW;
  F371 := F36C.dep_008D2F14(S);
  if dep_0040BE30(F36C.F58, '2.0') then
  begin
    S := Ini.dep_008990A4(0).dep_00896BAC('Resource.LoadFromFile', '');
    if (not F368.FC) and dep_0040CEB0(F368.dep_008E8580) then
      S := F368.dep_008E8580;
    Ini.dep_008990CC(S);
  end
  else
  begin
    Ini.dep_00898698;
    Ini.dep_00899DBC(0, 0, 0, 0);
    Ini.dep_008990A4(0).dep_00898270(F368.dep_008E913C, True);
  end;
  if Ini.dep_0089909C = 0 then Ini.dep_00899DBC(0, 0, 0, 0);
  dep_008FCB10^ := Ini.dep_008990A4(0);
  dep_00705944.dep_0070ACA0(Ini.dep_008990A4(0).dep_00896BAC('OnLoadScriptFileName', ''));
  dep_008FCB10^ := nil;
  F354.dep_008DCEFC(Ini.dep_008990A4(0).dep_00896BAC('ProfileName', F354.dep_008DCEE8));
  F360.dep_005DDA5C(Ini.dep_008990A4(0).dep_00896BAC('LocaleTableFileName', ''));
  F364.dep_005DE590(Ini.dep_008990A4(0).dep_00896BAC('LocaleTableListFileName', ''));
  Ini.Free;
  dep_0048BB64(dep_008EA368('CFG.TITLE'));
  F34C.dep_008DF924(dep_008EA368('CFG.PROFILES.LIST.TITLE'));
  F350.dep_008DF924(dep_008EA368('CFG.PROFILES.ACTIVE.TITLE'));
  F348.dep_008DFB2C(dep_008EA368('CFG.PROFILES.SELECT'));
  F334.dep_008E765C(dep_008EA368('GUI.OPTIONS.TAB.VIDEO'));
  F338.dep_008E765C(dep_008EA368('GUI.OPTIONS.TAB.EFFECTS'));
  F33C.dep_008E765C(dep_008EA368('GUI.OPTIONS.TAB.CONTROL'));
  F340.dep_008E765C(dep_008EA368('GUI.OPTIONS.TAB.AUDIO'));
  F344.dep_008E765C(dep_008EA368('GUI.OPTIONS.TAB.INTERFACE'));
  F35C.dep_008E62DC(dep_008EA368('GUI.SET.ULTRA'));
  F31C.dep_008E62DC(dep_008EA368('GUI.SET.HIGH'));
  F320.dep_008E62DC(dep_008EA368('GUI.SET.MEDIUM'));
  F324.dep_008E62DC(dep_008EA368('GUI.SET.LOW'));
  F328.dep_008E62DC(dep_008EA368('GUI.SET.AUTODETECT'));
  F32C.dep_008DFB2C(dep_008EA368('GUI.APPLY.AND.RUN'));
  for I := 0 to F368.dep_008E815C - 1 do
  begin
    S2 := F368.dep_008E8254(I).F14;
    B := F368.dep_008E8254(I).dep_0089554C;
    O := dep_008EDE08(S2);
    if O <> nil then
      if O is dep_008E72B4 then TCB(O).dep_004524B4(B)
      else if O is dep_008E581C then TCtl(O).dep_0048BA54(B)
      else if O is dep_0044171C then TCtl(O).dep_0048BA54(B);
  end;
  dep_008ED914;
end;
end.
