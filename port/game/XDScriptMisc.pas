unit XDScriptMisc;
{$I oc3.inc}

{ Script API "misc" of the game (native unit XDScriptMisc, IDR _Unit315): logging, strings, math, vectors, files,
  wide string registers, debug cells, random, regular expressions, stream and bitmap handles, hardware/process/DLL
  queries, and RegisterFiles (0x00608238), which registers the 262 stdcall handlers, the constant pi and the script
  register variables with a script unit through TDSUnit's virtual slots $30 (function), $34 (constant) and $48
  (variable). Written from the disassembly of decomp/game-g/cossacks.exe, checked against this repository's decomp/
  recovery (script carriers). Script handles are object references cast to Integer (as in the 32-bit game). }

interface

uses
  dsUnit;

var
  { script registers (RegisterFiles 0x6093AE..0x6096DB) }
  G00904464: TObject;          { IntRegister0: the game also stores object references here (current parser node, target) }
  G00904468, G0090446C, G00904470, G00904474, G00904478, G0090447C, G00904480: Integer;  { IntRegister1..7 }
  G00904484, G00904485, G00904486, G00904487,
  G00904488, G00904489, G0090448A, G0090448B: Boolean;                                     { BoolRegister0..7 }
  G0090448C, G00904490, G00904494, G00904498,
  G0090449C, G009044A0, G009044A4, G009044A8: Single;                                      { FloatRegister0..7 }
  G009044AC, G009044B0, G009044B4, G009044B8,
  G009044BC, G009044C0, G009044C4, G009044C8: AnsiString;                                  { StringRegister0..7 }
  Var_009044CC: Integer;                          { IntStateMachineResult }
  Var_009044D0: array[0..255] of WideString;      { wide string registers of the script }
  Var_009048D4: Int64 = $AB2A51;                  { RandomExt state (unit initialization 0x611B68) }
  Var_008FA30C: Integer = 1;                      { IntSafeSleepTime: sleep after the Safe* log calls }

function Sub_00608238(AUnit: TDSUnit): Boolean;  { RegisterFiles }

implementation

uses
  D7Compare, D7StrFloat, D7StrUtils,
  Windows, SysUtils, StrUtils, Classes, Math, D7Math, Graphics, Forms, Variants, ComObj, ActiveX, OC3Random,
  OSWVectorTypes, dsBase, dsCommon, GameUnit177, debug, OSWCrossPlatform, OSWGeometry, OSWUtils, OSWSerializer,
  OSWApplicationFileIO, OSWFileStream, OSWRegExpr, ValueReader, XDMScript, XProject, XResource, XWideTable,
  XLocaleTable, XMapGenerator, XMapCover, XMath, XViewer, CPUInfo, DPIAwareness, RegLayers, SysDEP, tga;

function Ext(S: Single): Extended; overload; inline;
begin
  Result := S;
end;

function Ext(I: Int64): Extended; overload; inline;
begin
  Result := I;
end;

{ ---- helpers of the game's WideString utility unit (unported, natively 0x53DF84..0x53E3E4) ---- }

{ Delphi 7 UTF8Encode: every UTF-16 unit on its own (surrogates are not combined) }
function D7UTF8Encode(const WS: WideString): AnsiString;
var
  I, L: Integer;
  C: Cardinal;
begin
  SetLength(Result, Length(WS) * 3);
  L := 0;
  for I := 1 to Length(WS) do
  begin
    C := Word(WS[I]);
    if C <= $7F then
    begin
      Inc(L);
      Result[L] := AnsiChar(C);
    end
    else if C > $7FF then
    begin
      Result[L + 1] := AnsiChar($E0 or (C shr 12));
      Result[L + 2] := AnsiChar($80 or ((C shr 6) and $3F));
      Result[L + 3] := AnsiChar($80 or (C and $3F));
      Inc(L, 3);
    end
    else
    begin
      Result[L + 1] := AnsiChar($C0 or (C shr 6));
      Result[L + 2] := AnsiChar($80 or (C and $3F));
      Inc(L, 2);
    end;
  end;
  SetLength(Result, L);
end;

{ 0x53DF84: the default system code page of the game is 0 (CP_ACP) }
function Sub_0053DF84: Integer;
begin
  Result := 0;
end;

{ 0x53DF88 WideString to AnsiString in a code page (65001 = UTF-8) }
function Sub_0053DF88(const WS: WideString; CodePage: Integer): AnsiString;
var
  N: Integer;
begin
  if CodePage = 65001 then
    Result := D7UTF8Encode(WS)
  else
  begin
    N := WideCharToMultiByte(CodePage, 0, PWideChar(WS), Length(WS), nil, 0, nil, nil);
    SetLength(Result, N);
    WideCharToMultiByte(CodePage, 0, PWideChar(WS), Length(WS), PAnsiChar(Result), N, nil, nil);
  end;
end;

{ 0x53E138 WideString replace (the whole-word mode of the native routine is not used by this unit: only
  WholeWord = False is ported) }
function Sub_0053E138(const S, OldPattern, NewPattern: WideString; Flags: TReplaceFlags): WideString;
var
  SearchStr, Patt, NewStr: WideString;
  Offset: Integer;
begin
  if rfIgnoreCase in Flags then
  begin
    SearchStr := WideUpperCase(S);
    Patt := WideUpperCase(OldPattern);
  end
  else
  begin
    SearchStr := S;
    Patt := OldPattern;
  end;
  NewStr := S;
  Result := '';
  while SearchStr <> '' do
  begin
    Offset := Pos(Patt, SearchStr);
    if Offset = 0 then
    begin
      Result := Result + NewStr;
      Break;
    end;
    Result := Result + Copy(NewStr, 1, Offset - 1) + NewPattern;
    NewStr := Copy(NewStr, Offset + Length(OldPattern), MaxInt);
    if not (rfReplaceAll in Flags) then
    begin
      Result := Result + NewStr;
      Break;
    end;
    SearchStr := Copy(SearchStr, Offset + Length(Patt), MaxInt);
  end;
end;

{ ---- logging (0x60D9F4..0x60DDE0) ---- }

{ 0x60D9F4 }
procedure ScriptSleep(milisecvalue: Integer); stdcall;
begin
  OSWCrossPlatform.Sub_00891628(milisecvalue);
end;

{ 0x60DA04 SafeTrace: empty }
procedure Sub_0060DA04(const msg: AnsiString); stdcall;
begin
end;

{ 0x60DA0C SafeLog }
procedure Sub_0060DA0C(const msg: AnsiString); stdcall;
var
  S: AnsiString;
begin
  S := debug.Sub_008CE9BC(msg);
  OSWCrossPlatform.Sub_00891628(Var_008FA30C);
end;

{ 0x60DA58 SafeLogEx }
procedure Sub_0060DA58(const msg: AnsiString); stdcall;
begin
  debug.Sub_008CE9A4(msg);
  OSWCrossPlatform.Sub_00891628(Var_008FA30C);
end;

{ 0x60DAA4 SafeErrorLog }
procedure Sub_0060DAA4(const msg: AnsiString); stdcall;
var
  S: AnsiString;
begin
  S := debug.Sub_008CEA24(msg);
  OSWCrossPlatform.Sub_00891628(Var_008FA30C);
end;

{ 0x60DAF0 SafeTimeLog }
procedure Sub_0060DAF0(const msg: AnsiString); stdcall;
var
  S: AnsiString;
begin
  S := debug.Sub_008CEA8C(msg);
  OSWCrossPlatform.Sub_00891628(Var_008FA30C);
end;

{ 0x60DB3C SafeLogOpen }
procedure Sub_0060DB3C(const msg: AnsiString); stdcall;
begin
  debug.Sub_008CE5EC('----- ' + msg + ' -----');
  OSWCrossPlatform.Sub_00891628(Var_008FA30C);
end;

{ 0x60DBC0 SafeLogClose }
procedure Sub_0060DBC0; stdcall;
begin
  debug.Sub_008CE6CC;
  OSWCrossPlatform.Sub_00891628(Var_008FA30C);
end;

{ 0x60DBD0 Trace: empty }
procedure Sub_0060DBD0(const msg: AnsiString); stdcall;
begin
end;

{ 0x60DBD8 Log }
procedure Sub_0060DBD8(const msg: AnsiString); stdcall;
var
  S: AnsiString;
begin
  S := debug.Sub_008CE9BC(msg);
end;

{ 0x60DC18 LogEx }
procedure Sub_0060DC18(const msg: AnsiString); stdcall;
begin
  debug.Sub_008CE9A4(msg);
end;

{ 0x60DC58 ErrorLog }
procedure Sub_0060DC58(const msg: AnsiString); stdcall;
var
  S: AnsiString;
begin
  S := debug.Sub_008CEA24(msg);
end;

{ 0x60DC98 TimeLog }
procedure Sub_0060DC98(const msg: AnsiString); stdcall;
var
  S: AnsiString;
begin
  S := debug.Sub_008CEA8C(msg);
end;

{ 0x60DCD8 LogOpen }
procedure Sub_0060DCD8(const msg: AnsiString); stdcall;
begin
  debug.Sub_008CE5EC('----- ' + msg + ' -----');
end;

{ 0x60DD50 }
procedure ScriptLogClose; stdcall;
begin
  debug.Sub_008CE6CC;
end;

{ 0x60DD58 }
procedure ScriptTimeLogReset; stdcall;
begin
  debug.Sub_008CE448;
end;

{ 0x60DD60 }
procedure ScriptLogClear; stdcall;
begin
  debug.Sub_008CE470;
end;

{ 0x60DD68 LogCreateWnd }
procedure Sub_0060DD68; stdcall;
begin
  debug.Sub_008CE738(nil);
end;

{ 0x60DD70 }
procedure ScriptLogReleaseWnd; stdcall;
begin
  debug.Sub_008CE778;
end;

{ 0x60DD78 }
function ScriptIsLogWndCreated: Boolean; stdcall;
begin
  Result := debug.Sub_008CE248 <> nil;
end;

{ 0x60DD84 }
procedure ScriptLogDisabled(dis: Boolean); stdcall;
begin
  debug.Sub_008CE3F8(dis);
end;

{ 0x60DD94 }
function ScriptIsLogDisabled: Boolean; stdcall;
begin
  Result := debug.Sub_008CE438;
end;

{ 0x60DD9C }
procedure ScriptLogGlobalDisabled(dis: Boolean); stdcall;
begin
  debug.Sub_008CE400(dis);
end;

{ 0x60DDAC }
function ScriptIsLogGlobalDisabled: Boolean; stdcall;
begin
  Result := debug.Sub_008CE440;
end;

{ 0x60DDB4 LogVisible }
procedure Sub_0060DDB4(vis: Boolean); stdcall;
begin
  if debug.Sub_008CE248 = nil then
    Exit;
  if vis then
    debug.Sub_008CE248.Show
  else
    debug.Sub_008CE248.Hide;
end;

{ 0x60DDE0 IsLogVisible (TControl.Visible, byte $57) }
function Sub_0060DDE0: Boolean; stdcall;
begin
  Result := debug.Sub_008CE248.Visible;
end;

{ ---- handles (0x60DDEC..0x60DE5C) ---- }

{ 0x60DDEC }
function ScriptIsGameObjectByHandle(gohandle: Integer): Boolean; stdcall;
begin
  Result := XDMScript.Sub_00705944.Sub_00706090(TObject(PtrInt(gohandle))) <> nil;
end;

{ 0x60DE08 }
function ScriptIsGroupByHandle(grhandle: Integer): Boolean; stdcall;
begin
  Result := XDMScript.Sub_00705944.Sub_007060D8(grhandle) <> nil;
end;

{ 0x60DE24 }
function ScriptIsPlayerByHandle(plhandle: Integer): Boolean; stdcall;
begin
  Result := XDMScript.Sub_00705944.Sub_00706180(TObject(PtrInt(plhandle))) <> nil;
end;

{ 0x60DE40 }
function ScriptIsElementByHandle(index: Integer): Boolean; stdcall;
begin
  Result := XDMScript.Sub_00705944.Sub_00706270(index) <> nil;
end;

{ 0x60DE5C GetObjectClassNameByHandle: the handle is used as an object without validation }
function Sub_0060DE5C(ahandle: Integer): AnsiString; stdcall;
begin
  if (ahandle > 0) and (ahandle <> 0) then
    Result := TObject(PtrInt(ahandle)).ClassName
  else
    Result := '';
end;

{ ---- strings (0x60DEA0..0x60E1AC) ---- }

{ 0x60DEA0 }
function ScriptSameText(const s1: AnsiString; const s2: AnsiString): Boolean; stdcall;
begin
  Result := SysUtils.SameText(s1, s2);
end;

{ 0x60DEB4 StrPos (case-insensitive) }
function Sub_0060DEB4(const substr: AnsiString; const source: AnsiString): Integer; stdcall;
begin
  Result := Pos(LowerCase(substr), LowerCase(source));
end;

{ 0x60DF1C StrPosEx }
function Sub_0060DF1C(const substr: AnsiString; const source: AnsiString; posfrom: Integer): Integer; stdcall;
begin
  if posfrom < 1 then
    posfrom := 1;        { PosEx of Delphi 7 has no test: a search from 0 finds the text at the start }
  Result := PosEx(LowerCase(substr), LowerCase(source), posfrom);
end;

{ 0x60DF88 StrExists }
function Sub_0060DF88(const source: AnsiString; const substr: AnsiString): Boolean; stdcall;
begin
  Result := Pos(LowerCase(substr), LowerCase(source)) > 0;
end;

{ 0x60DFF4 }
function ScriptSubStr(const source: AnsiString; aindex, acount: Integer): AnsiString; stdcall;
begin
  Result := Copy(source, aindex, acount);
end;

{ 0x60E010 StrReplace (flags byte 3 at 0x60E030) }
function Sub_0060E010(const instr, whatstr, tostr: AnsiString): AnsiString; stdcall;
begin
  Result := StringReplace(instr, whatstr, tostr, [rfReplaceAll, rfIgnoreCase]);
end;

{ 0x60E034 }
function ScriptStrLength(const str: AnsiString): Integer; stdcall;
begin
  Result := Length(str);
end;

{ 0x60E044 }
function ScriptStrToUpperCase(const str: AnsiString): AnsiString; stdcall;
begin
  Result := UpperCase(str);
end;

{ 0x60E058 }
function ScriptStrToLowerCase(const str: AnsiString): AnsiString; stdcall;
begin
  Result := LowerCase(str);
end;

{ 0x60E06C }
function ScriptStrTrim(const str: AnsiString): AnsiString; stdcall;
begin
  Result := Trim(str);
end;

{ 0x60E080 }
function ScriptChr(const val: Byte): AnsiChar; stdcall;
begin
  Result := AnsiChar(val);
end;

{ 0x60E08C }
function ScriptOrd(const val: AnsiString): Byte; stdcall;
begin
  if Length(val) > 0 then
    Result := Byte(val[1])
  else
    Result := 0;
end;

{ 0x60E0AC UIntToStr: 32-bit value at n, zero-extended }
function ScriptUIntToStr(const n: Pointer): AnsiString; stdcall;
var
  S: ShortString;
begin
  Str(Int64(PCardinal(n)^), S);
  Result := S;
end;

{ 0x60E0E0 Int64ToStr }
function Sub_0060E0E0(const n: Pointer): AnsiString; stdcall;
var
  S: ShortString;
begin
  Str(PInt64(n)^, S);
  Result := S;
end;

{ 0x60E110 UInt64ToStr: same code as Int64ToStr (signed) }
function Sub_0060E110(const n: Pointer): AnsiString; stdcall;
var
  S: ShortString;
begin
  Str(PInt64(n)^, S);
  Result := S;
end;

{ 0x60E140 }
function ScriptIntToStr(val: Integer): AnsiString; stdcall;
begin
  Result := SysUtils.IntToStr(val);
end;

{ 0x60E154 }
function ScriptBoolToStr(val: Boolean): AnsiString; stdcall;
begin
  Result := SysUtils.BoolToStr(val, True);
end;

{ 0x60E168 }
function ScriptFloatToStr(val: Single): AnsiString; stdcall;
begin
  Result := OSWUtils.Sub_0089A60C(val);
end;

{ 0x60E184 }
function ScriptStrToInt(const val: AnsiString): Integer; stdcall;
begin
  Result := D7StrToIntDef(val, 0);
end;

{ 0x60E198 }
function ScriptStrToBool(const val: AnsiString): Boolean; stdcall;
begin
  Result := StrToBoolDef(val, False);
end;

{ 0x60E1AC }
function ScriptStrToFloat(const val: AnsiString): Single; stdcall;
begin
  Result := OSWUtils.Sub_0089A5D4(val, 0);
end;

{ ---- math (0x60E1CC..0x60E924) ---- }

{ 0x60E1CC }
function ScriptRound(const val: Single): Integer; stdcall;
begin
  Result := OSWGeometry.Sub_004A6A5C(val);
end;

{ 0x60E1DC }
function ScriptTrunc(const val: Single): Integer; stdcall;
begin
  Result := OSWGeometry.Sub_004A698C(val);
end;

{ 0x60E1EC }
function ScriptFloor(const val: Single): Integer; stdcall;
begin
  Result := OSWGeometry.Sub_004A6AA0(val);
end;

{ 0x60E1FC }
function ScriptCeil(const val: Single): Integer; stdcall;
begin
  Result := OSWGeometry.Sub_004A6A6C(val);
end;

{ 0x60E20C MathCeil: Math.Ceil of the Extended value }
function Sub_0060E20C(const val: Single): Integer; stdcall;
begin
  Result := Math.Ceil(Ext(val));
end;

{ 0x60E224 }
function ScriptAbs(const val: Single): Single; stdcall;
begin
  Result := System.Abs(val);
end;

{ 0x60E23C Max }
function Sub_0060E23C(const a, b: Integer): Integer; stdcall;
begin
  if b < a then
    Result := a
  else
    Result := b;
end;

{ 0x60E250 Min }
function Sub_0060E250(const a, b: Integer): Integer; stdcall;
begin
  if b > a then
    Result := a
  else
    Result := b;
end;

{ 0x60E264 }
function ScriptMaxFloat(const a, b: Single): Single; stdcall;
begin
  if a > b then
    Result := a
  else
    Result := b;
end;

{ 0x60E28C }
function ScriptMinFloat(const a, b: Single): Single; stdcall;
begin
  if NotTrue(a >= b) then  { 60E299 }
    Result := a
  else
    Result := b;
end;

{ 0x60E2B4 }
procedure ScriptInc(var a: Integer; b: Integer); stdcall;
begin
  a := a + b;
end;

{ 0x60E2C4 }
procedure ScriptDec(var a: Integer; b: Integer); stdcall;
begin
  a := a - b;
end;

{ 0x60E2D4 }
function ScriptLerp(const a, b, t: Single): Single; stdcall;
begin
  Result := OSWGeometry.Sub_004A2B6C(a, b, t);
end;

{ 0x60E2F4 }
function ScriptSqrt(const val: Single): Single; stdcall;
begin
  Result := System.Sqrt(Ext(val));
end;

{ 0x60E30C }
function ScriptSqr(const val: Single): Single; stdcall;
begin
  Result := Ext(val) * val;
end;

{ 0x60E324 }
function ScriptSin(const val: Single): Single; stdcall;
begin
  Result := D7Sin(val);        { past 2^63 the original gives 0 }
end;

{ 0x60E33C }
function ScriptCos(const val: Single): Single; stdcall;
begin
  Result := D7Cos(val);
end;

{ 0x60E354 }
function ScriptTan(const val: Single): Single; stdcall;
begin
  Result := OSWGeometry.Sub_004A6924(val);
end;

{ 0x60E36C }
function ScriptArcSin(const val: Single): Single; stdcall;
begin
  Result := OSWGeometry.Sub_004A6810(val);
end;

{ 0x60E384 }
function ScriptArcCos(const val: Single): Single; stdcall;
begin
  Result := OSWGeometry.Sub_004A67B8(val);
end;

{ 0x60E39C }
function ScriptArcTan(const val: Single): Single; stdcall;
begin
  Result := System.ArcTan(Ext(val));
end;

{ 0x60E3B4 }
function ScriptClamp(const val, min, max: Single): Single; stdcall;
begin
  Result := OSWGeometry.Sub_004A6E64(val, min, max);
end;

{ 0x60E3D4 }
function ScriptClampInt(const val, min, max: Integer): Integer; stdcall;
begin
  Result := OSWGeometry.Sub_004A6E54(val, min, max);
end;

{ 0x60E3EC }
function ScriptIsInRange(const val, min, max: Single): Boolean; stdcall;
begin
  Result := (val >= min) and NotTrue(val > max);  { 60E403 }
end;

{ 0x60E410 }
function ScriptIsInRangeInt(const val, min, max: Integer): Boolean; stdcall;
begin
  Result := (val >= min) and (val <= max);
end;

{ 0x60E42C }
function ScriptPow(const base, exponent: Single): Single; stdcall;
begin
  Result := OSWGeometry.Sub_004A6410(base, exponent);
end;

{ 0x60E448 }
function ScriptLn(const val: Single): Single; stdcall;
begin
  Result := System.Ln(Ext(val));
end;

{ 0x60E464 }
function ScriptExp(const val: Single): Single; stdcall;
begin
  Result := D7Exp(Ext(val));
end;

{ 0x60E47C }
function ScriptRandom: Single; stdcall;
begin
  Result := OC3Random.Random;
end;

{ 0x60E48C VectorAngle (degrees) }
function ScriptVectorAngle(x1, y1, z1: Single; x2, y2, z2: Single): Single; stdcall;
var
  V1, V2: TAffineVector;
begin
  V1 := OSWGeometry.Sub_004A2144(x1, y1, z1);
  V2 := OSWGeometry.Sub_004A2144(x2, y2, z2);
  Result := OSWGeometry.Sub_004A6520(OSWGeometry.Sub_004A67B8(OSWGeometry.Sub_004A3528(V1, V2)));
end;

{ 0x60E4E4 }
function ScriptVectorDot(x1, y1, z1: Single; x2, y2, z2: Single): Single; stdcall;
var
  V1, V2: TAffineVector;
begin
  V1 := OSWGeometry.Sub_004A2144(x1, y1, z1);
  V2 := OSWGeometry.Sub_004A2144(x2, y2, z2);
  Result := OSWGeometry.Sub_004A29D0(V1, V2);
end;

{ 0x60E524 }
procedure ScriptVectorCross(x1, y1, z1: Single; x2, y2, z2: Single; var rx, ry, rz: Single); stdcall;
var
  V1, V2, R: TAffineVector;
begin
  V1 := OSWGeometry.Sub_004A2144(x1, y1, z1);
  V2 := OSWGeometry.Sub_004A2144(x2, y2, z2);
  R := OSWGeometry.Sub_004A2A60(V1, V2);
  rx := R[0];
  ry := R[1];
  rz := R[2];
end;

{ 0x60E578 }
function ScriptVectorDistance(x1, y1, z1: Single; x2, y2, z2: Single): Single; stdcall;
var
  V1, V2: TAffineVector;
begin
  V1 := OSWGeometry.Sub_004A2144(x1, y1, z1);
  V2 := OSWGeometry.Sub_004A2144(x2, y2, z2);
  Result := OSWGeometry.Sub_004A3910(V1, V2);
end;

{ 0x60E5B8 }
function ScriptVectorLength(x1, y1, z1: Single): Single; stdcall;
begin
  Result := OSWGeometry.Sub_004A31E0(x1, y1, z1);
end;

{ 0x60E5D8 angle in degrees }
procedure ScriptVectorRotateX(var x1, y1, z1: Single; angle: Single); stdcall;
var
  V: TAffineVector;
begin
  V := OSWGeometry.Sub_004A2144(x1, y1, z1);
  V := OSWGeometry.Sub_004A3BE4(V, OSWGeometry.Sub_004A64E4(angle));
  x1 := V[0];
  y1 := V[1];
  z1 := V[2];
end;

{ 0x60E63C }
procedure ScriptVectorRotateY(var x1, y1, z1: Single; angle: Single); stdcall;
var
  V: TAffineVector;
begin
  V := OSWGeometry.Sub_004A2144(x1, y1, z1);
  V := OSWGeometry.Sub_004A3C30(V, OSWGeometry.Sub_004A64E4(angle));
  x1 := V[0];
  y1 := V[1];
  z1 := V[2];
end;

{ 0x60E6A0 }
procedure ScriptVectorRotateZ(var x1, y1, z1: Single; angle: Single); stdcall;
var
  V: TAffineVector;
begin
  V := OSWGeometry.Sub_004A2144(x1, y1, z1);
  V := OSWGeometry.Sub_004A3CC8(V, OSWGeometry.Sub_004A64E4(angle));
  x1 := V[0];
  y1 := V[1];
  z1 := V[2];
end;

{ 0x60E704 }
procedure ScriptVectorRotateAxis(var x, y, z: Single; axisx, axisy, axisz: Single; angle: Single); stdcall;
var
  V, Axis: TAffineVector;
begin
  V := OSWGeometry.Sub_004A2144(x, y, z);
  Axis := OSWGeometry.Sub_004A2144(axisx, axisy, axisz);
  V := OSWGeometry.Sub_004A3B34(V, Axis, OSWGeometry.Sub_004A64E4(angle));
  x := V[0];
  y := V[1];
  z := V[2];
end;

{ 0x60E77C VectorNormalize: unchanged when the length is <= 1e-6 (Extended constant at 0x60E7E8) }
procedure Sub_0060E77C(var x, y, z: Single); stdcall;
const
  cEps: Extended = 1e-6;
var
  V: TAffineVector;
begin
  V[0] := x;
  V[1] := y;
  V[2] := z;
  if NotTrue(OSWGeometry.Sub_004A3264(V) <= cEps) then  { 60E7B0 }
    V := OSWGeometry.Sub_004A3308(V);
  x := V[0];
  y := V[1];
  z := V[2];
end;

{ 0x60E7F4 }
procedure ScriptVectorReflect(var vx, vy, vz: Single; nx, ny, nz: Single); stdcall;
var
  N, V, R: TAffineVector;
begin
  N := OSWGeometry.Sub_004A2144(nx, ny, nz);
  V := OSWGeometry.Sub_004A2144(vx, vy, vz);
  R := OSWGeometry.Sub_004A3A10(V, N);
  vx := R[0];
  vy := R[1];
  vz := R[2];
end;

{ 0x60E850: the px/py parameters are made relative to the centre in place; zero constant at 0x60E8B0 }
function ScriptPointInSector(cx, cy: Single; sx1, sy1: Single; sx2, sy2: Single; px, py: Single): Boolean; stdcall;
begin
  px := px - cx;
  py := py - cy;
  Result := NotTrue((Ext(sy1) - cy) * px + (Ext(cx) - sx1) * py >= 0) and        { $0060E884, jae }
    ((Ext(sy2) - cy) * px + (Ext(cx) - sx2) * py > 0);
end;

{ 0x60E8B4 }
procedure ScriptPointLineClosestPoint(const px, py, pz, lpx, ply, lpz, ldx, ldy, ldz: Single;
  var x, y, z: Single); stdcall;
var
  LD, LP, P, R: TAffineVector;
begin
  LD := OSWGeometry.Sub_004A2144(ldx, ldy, ldz);
  LP := OSWGeometry.Sub_004A2144(lpx, ply, lpz);
  P := OSWGeometry.Sub_004A2144(px, py, pz);
  R := OSWGeometry.Sub_004A597C(P, LP, LD);
  x := R[0];
  y := R[1];
  z := R[2];
end;

{ 0x60E924 GetAngleToPosition (degrees, 0..360 around the cross product's Y) }
function M0060E924(const x, y, z, tx, ty, tz, nulldirx, nulldiry, nulldirz: Single): Single; stdcall;
const
  c2Pi: Extended = 6.283185307179586477;
var
  NullDir, Pos, Target, Dir, C: TAffineVector;
  A: Single;
begin
  NullDir := OSWGeometry.Sub_004A2144(nulldirx, nulldiry, nulldirz);
  Pos := OSWGeometry.Sub_004A2144(x, y, z);
  Target := OSWGeometry.Sub_004A2144(tx, ty, tz);
  Dir := OSWGeometry.Sub_004A2504(Target, Pos);
  Dir := OSWGeometry.Sub_004A3308(Dir);
  A := OSWGeometry.Sub_004A67B8(OSWGeometry.Sub_004A3528(NullDir, Dir));
  C := OSWGeometry.Sub_004A2A60(NullDir, Dir);
  if NotTrue(C[1] >= 0) then  { 60E9BD }
    A := c2Pi - A;
  Result := OSWGeometry.Sub_004A6520(A);
end;

{ ---- files, versions, locale (0x60E9F4..0x60EB34) ---- }

{ 0x60E9F4 ExtractFileName: the name without its extension (scans back to the first '.', '/', ':' or '\') }
function Sub_0060E9F4(const afile: AnsiString): AnsiString; stdcall;
var
  I: Integer;
  C: AnsiChar;
begin
  Result := ValueReader.Sub_00846810(afile);
  I := Length(Result);
  while I >= 1 do
  begin
    C := Result[I];
    if (C = '/') or (C = ':') or (C = '\') then
      Break;
    if C = '.' then
    begin
      Delete(Result, I, Length(Result));
      Break;
    end;
    Dec(I);
    if I = 0 then
      Break;
  end;
end;

{ 0x60EA50 }
function ScriptExtractFileExt(const afile: AnsiString): AnsiString; stdcall;
begin
  Result := SysUtils.ExtractFileExt(afile);
end;

{ 0x60EA64 }
function ScriptExtractFilePath(const afile: AnsiString): AnsiString; stdcall;
begin
  Result := SysUtils.ExtractFilePath(afile);
end;

{ 0x60EA78 }
function ScriptIsFileExists(const afile: AnsiString): Boolean; stdcall;
begin
  Result := OSWApplicationFileIO.Sub_004C3618(afile);
end;

{ 0x60EA88 }
function ScriptFileAge(const filename: AnsiString): Integer; stdcall;
begin
  Result := SysUtils.FileAge(filename);
end;

{ 0x60EA98 DateTimeNow }
function Sub_0060EA98(const format: AnsiString): AnsiString; stdcall;
begin
  Result := FormatDateTime(format, Now);
end;

{ 0x60EAB8 DateTimeFormat (datetime is a DOS file date) }
function Sub_0060EAB8(const format: AnsiString; const datetime: Integer): AnsiString; stdcall;
begin
  Result := FormatDateTime(format, FileDateToDateTime(datetime));
end;

{ 0x60EADC }
function ScriptGetBuildVersion: AnsiString; stdcall;
begin
  Result := XDMScript.Sub_00705944.F4C.FProjectBuildVersion;
end;

{ 0x60EAFC }
function ScriptGetMapVersion: AnsiString; stdcall;
begin
  Result := XDMScript.Sub_00705944.F4C.FFileGameMapVersion;
end;

{ 0x60EB1C GetCoreVersion }
function Sub_0060EB1C: Integer; stdcall;
begin
  Result := 1;
end;

{ 0x60EB24 }
function ScriptGetMapCoreVersion: Integer; stdcall;
begin
  Result := XDMScript.Sub_00705944.F4C.FMapCoreVersion;
end;

{ 0x60EB34 }
function ScriptGetCirclesCountAroundCircle(const insideradius, outsideradius: Single): Integer; stdcall;
begin
  Result := XMath.Sub_005106B4(insideradius, outsideradius);
end;

{ ---- wide string registers Var_009044D0[0..255] (0x60EB48..0x60F24C) ---- }

function Resource: TXResource;
begin
  Result := XDMScript.Sub_00705944.F4C.FResource;
end;

{ 0x60EB48 WideStringLoadWideLocaleTableItem }
procedure Sub_0060EB48(argres: Integer; const skey: AnsiString); stdcall;
begin
  argres := OSWGeometry.Sub_004A6E54(argres, 0, 255);
  Var_009044D0[argres] := Resource.FWideTable.Sub_005DED98(skey);
end;

{ 0x60EBC0 WideStringLoadStringLocaleTableItem }
procedure Sub_0060EBC0(argres: Integer; const skey: AnsiString); stdcall;
begin
  argres := OSWGeometry.Sub_004A6E54(argres, 0, 255);
  Var_009044D0[argres] := WideString(Resource.FLocaleTable.Sub_005DDBE8(skey));
end;

{ 0x60EC38 WideStringLoadWideLocaleTableListItemByIndex }
procedure Sub_0060EC38(argres, ind: Integer; const skey: AnsiString); stdcall;
begin
  argres := OSWGeometry.Sub_004A6E54(argres, 0, 255);
  Var_009044D0[argres] := Resource.FWideTableList.Sub_005DEFC0(ind, skey);
end;

{ 0x60ECB4 WideStringLoadStringLocaleTableListItemByIndex }
procedure Sub_0060ECB4(argres, ind: Integer; const skey: AnsiString); stdcall;
begin
  argres := OSWGeometry.Sub_004A6E54(argres, 0, 255);
  Var_009044D0[argres] := WideString(TXLocaleTableList(Resource.FLocaleTableList).Sub_005DE18C(ind, skey, False));
end;

{ 0x60ED30 WideStringLoadWideLocaleTableListItemByID }
procedure Sub_0060ED30(argres: Integer; const sid, skey: AnsiString); stdcall;
begin
  argres := OSWGeometry.Sub_004A6E54(argres, 0, 255);
  Var_009044D0[argres] := Resource.FWideTableList.Sub_005DF00C(sid, skey);
end;

{ 0x60EDAC WideStringLoadStringLocaleTableListItemByID }
procedure Sub_0060EDAC(argres: Integer; const sid, skey: AnsiString); stdcall;
begin
  argres := OSWGeometry.Sub_004A6E54(argres, 0, 255);
  Var_009044D0[argres] := WideString(TXLocaleTableList(Resource.FLocaleTableList).Sub_005DE22C(sid, skey, False));
end;

{ 0x60EE28 }
procedure ScriptWideStringLoadToString(var str: AnsiString; argres: Integer); stdcall;
begin
  argres := OSWGeometry.Sub_004A6E54(argres, 0, 255);
  str := AnsiString(Var_009044D0[argres]);
end;

{ 0x60EE54 WideStringLoadToStringCoded: 4 hex digits per character }
procedure Sub_0060EE54(var str: AnsiString; argres: Integer); stdcall;
var
  I, N: Integer;
begin
  argres := OSWGeometry.Sub_004A6E54(argres, 0, 255);
  str := '';
  N := Length(Var_009044D0[argres]);
  for I := 1 to N do
    str := str + IntToHex(Word(Var_009044D0[argres][I]), 4);
end;

{ 0x60EEF0 }
procedure ScriptWideStringAssignString(argres: Integer; const str: AnsiString); stdcall;
begin
  argres := OSWGeometry.Sub_004A6E54(argres, 0, 255);
  Var_009044D0[argres] := WideString(str);
end;

{ 0x60EF1C hex digit value, $FF if not a hex digit }
function Sub_0060EF1C(C: AnsiChar): Byte;
begin
  case C of
    '0'..'9': Result := Byte(C) - $30;
    'A'..'F': Result := Byte(C) - $37;
    'a'..'f': Result := Byte(C) - $57;
  else
    Result := $FF;
  end;
end;

{ 0x60EF44 WideStringAssignStringCoded: 4 hex digits per character; on a bad digit the plain string is assigned }
procedure Sub_0060EF44(argres: Integer; const str: AnsiString); stdcall;
var
  I, K, N: Integer;
  N1, N2, N3, N4: Integer;
  P: PAnsiChar;
begin
  argres := OSWGeometry.Sub_004A6E54(argres, 0, 255);
  SetLength(Var_009044D0[argres], Length(str) div 4);
  N := Length(Var_009044D0[argres]);
  P := PAnsiChar(Pointer(str));
  for I := 1 to N do
  begin
    K := (I - 1) * 4;
    N1 := Sub_0060EF1C(P[K]);
    N2 := Sub_0060EF1C(P[K + 1]);
    N3 := Sub_0060EF1C(P[K + 2]);
    N4 := Sub_0060EF1C(P[K + 3]);
    if (N1 = $FF) or (N2 = $FF) or (N3 = $FF) or (N4 = $FF) then
    begin
      Var_009044D0[argres] := WideString(str);
      Exit;
    end;
    PWideChar(Pointer(Var_009044D0[argres]))[I - 1] :=
      WideChar(Word((N3 shl 4) or N4 or (N2 shl 8) or (N1 shl 12)));
  end;
end;

{ 0x60F060 }
procedure ScriptWideStringAssign(argres: Integer; arg1: Integer); stdcall;
begin
  argres := OSWGeometry.Sub_004A6E54(argres, 0, 255);
  arg1 := OSWGeometry.Sub_004A6E54(arg1, 0, 255);
  Var_009044D0[argres] := Var_009044D0[arg1];
end;

{ 0x60F0A4 }
procedure ScriptWideStringAdd(argres: Integer; arg1: Integer; arg2: Integer); stdcall;
begin
  argres := OSWGeometry.Sub_004A6E54(argres, 0, 255);
  arg1 := OSWGeometry.Sub_004A6E54(arg1, 0, 255);
  arg2 := OSWGeometry.Sub_004A6E54(arg2, 0, 255);
  Var_009044D0[argres] := Var_009044D0[arg1] + Var_009044D0[arg2];
end;

{ 0x60F104 WideStringEmpty }
procedure Sub_0060F104(argres: Integer); stdcall;
begin
  argres := OSWGeometry.Sub_004A6E54(argres, 0, 255);
  Var_009044D0[argres] := EmptyWideStr;
end;

{ 0x60F134 WideStringReplace (flags byte 1 at 0x60F1F4 = [rfReplaceAll]) }
procedure Sub_0060F134(argres: Integer; argsource: Integer; argwhat: Integer; argwith: Integer); stdcall;
begin
  argres := OSWGeometry.Sub_004A6E54(argres, 0, 255);
  argsource := OSWGeometry.Sub_004A6E54(argsource, 0, 255);
  argwhat := OSWGeometry.Sub_004A6E54(argwhat, 0, 255);
  argwith := OSWGeometry.Sub_004A6E54(argwith, 0, 255);
  Var_009044D0[argres] := Sub_0053E138(Var_009044D0[argsource], Var_009044D0[argwhat],
    Var_009044D0[argwith], [rfReplaceAll]);
end;

{ 0x60F1F8 WideStringLength }
function Sub_0060F1F8(arg: Integer): Integer; stdcall;
begin
  Result := Length(Var_009044D0[OSWGeometry.Sub_004A6E54(arg, 0, 255)]);
end;

{ 0x60F21C WideStringToString }
function Sub_0060F21C(arg, codepage: Integer): AnsiString; stdcall;
begin
  arg := OSWGeometry.Sub_004A6E54(arg, 0, 255);
  Result := Sub_0053DF88(Var_009044D0[arg], codepage);
end;

{ 0x60F24C }
function ScriptDefaultSystemCodePage: Integer; stdcall;
begin
  Result := Sub_0053DF84;
end;

{ ---- debug cells gDbgInt/Float/Bool/String 0..4 of the debug unit (0x60F254..0x60F5E8) ---- }

{ 0x60F254 procedure SetgDbgInt0(arg: Integer) }
procedure Sub_0060F254(arg: Integer); stdcall;
begin
  debug.gDbgInt0 := arg;
end;

{ 0x60F268 function GetgDbgInt0: Integer }
function Sub_0060F268: Integer; stdcall;
begin
  Result := debug.gDbgInt0;
end;

{ 0x60F270 procedure SetgDbgFloat0(arg: Float) }
procedure Sub_0060F270(arg: Single); stdcall;
begin
  debug.gDbgFloat0 := arg;
end;

{ 0x60F284 function GetgDbgFloat0: Float }
function Sub_0060F284: Single; stdcall;
begin
  Result := debug.gDbgFloat0;
end;

{ 0x60F294 procedure SetgDbgBool0(arg: Boolean) }
procedure Sub_0060F294(arg: Boolean); stdcall;
begin
  debug.gDbgBool0 := arg;
end;

{ 0x60F2A8 function GetgDbgBool0: Boolean }
function Sub_0060F2A8: Boolean; stdcall;
begin
  Result := debug.gDbgBool0;
end;

{ 0x60F2B0 procedure DScriptSetgDbgString0(arg: String) }
procedure Sub_0060F2B0(arg: AnsiString); stdcall;
begin
  debug.gDbgString0 := arg;
end;

{ 0x60F2F8 function DScriptGetgDbgString0: String }
function Sub_0060F2F8: AnsiString; stdcall;
begin
  Result := debug.gDbgString0;
end;

{ 0x60F310 procedure SetgDbgInt1(arg: Integer) }
procedure Sub_0060F310(arg: Integer); stdcall;
begin
  debug.gDbgInt1 := arg;
end;

{ 0x60F324 function GetgDbgInt1: Integer }
function Sub_0060F324: Integer; stdcall;
begin
  Result := debug.gDbgInt1;
end;

{ 0x60F32C procedure SetgDbgFloat1(arg: Float) }
procedure Sub_0060F32C(arg: Single); stdcall;
begin
  debug.gDbgFloat1 := arg;
end;

{ 0x60F340 function GetgDbgFloat1: Float }
function Sub_0060F340: Single; stdcall;
begin
  Result := debug.gDbgFloat1;
end;

{ 0x60F350 procedure SetgDbgBool1(arg: Boolean) }
procedure Sub_0060F350(arg: Boolean); stdcall;
begin
  debug.gDbgBool1 := arg;
end;

{ 0x60F364 function GetgDbgBool1: Boolean }
function Sub_0060F364: Boolean; stdcall;
begin
  Result := debug.gDbgBool1;
end;

{ 0x60F36C procedure SetgDbgString1(arg: String) }
procedure Sub_0060F36C(arg: AnsiString); stdcall;
begin
  debug.gDbgString1 := arg;
end;

{ 0x60F3B4 function GetgDbgString1: String }
function Sub_0060F3B4: AnsiString; stdcall;
begin
  Result := debug.gDbgString1;
end;

{ 0x60F3CC procedure SetgDbgInt2(arg: Integer) }
procedure Sub_0060F3CC(arg: Integer); stdcall;
begin
  debug.gDbgInt2 := arg;
end;

{ 0x60F3E0 function GetgDbgInt2: Integer }
function Sub_0060F3E0: Integer; stdcall;
begin
  Result := debug.gDbgInt2;
end;

{ 0x60F3E8 procedure SetgDbgFloat2(arg: Float) }
procedure Sub_0060F3E8(arg: Single); stdcall;
begin
  debug.gDbgFloat2 := arg;
end;

{ 0x60F3FC function GetgDbgFloat2: Float }
function Sub_0060F3FC: Single; stdcall;
begin
  Result := debug.gDbgFloat2;
end;

{ 0x60F40C procedure SetgDbgBool2(arg: Boolean) }
procedure Sub_0060F40C(arg: Boolean); stdcall;
begin
  debug.gDbgBool2 := arg;
end;

{ 0x60F420 function GetgDbgBool2: Boolean }
function Sub_0060F420: Boolean; stdcall;
begin
  Result := debug.gDbgBool2;
end;

{ 0x60F428 procedure SetgDbgString2(arg: String) }
procedure Sub_0060F428(arg: AnsiString); stdcall;
begin
  debug.gDbgString2 := arg;
end;

{ 0x60F470 function GetgDbgString2: String }
function Sub_0060F470: AnsiString; stdcall;
begin
  Result := debug.gDbgString2;
end;

{ 0x60F488 procedure SetgDbgInt3(arg: Integer) }
procedure Sub_0060F488(arg: Integer); stdcall;
begin
  debug.gDbgInt3 := arg;
end;

{ 0x60F49C function GetgDbgInt3: Integer }
function Sub_0060F49C: Integer; stdcall;
begin
  Result := debug.gDbgInt3;
end;

{ 0x60F4A4 procedure SetgDbgFloat3(arg: Float) }
procedure Sub_0060F4A4(arg: Single); stdcall;
begin
  debug.gDbgFloat3 := arg;
end;

{ 0x60F4B8 function GetgDbgFloat3: Float }
function Sub_0060F4B8: Single; stdcall;
begin
  Result := debug.gDbgFloat3;
end;

{ 0x60F4C8 procedure SetgDbgBool3(arg: Boolean) }
procedure Sub_0060F4C8(arg: Boolean); stdcall;
begin
  debug.gDbgBool3 := arg;
end;

{ 0x60F4DC function GetgDbgBool3: Boolean }
function Sub_0060F4DC: Boolean; stdcall;
begin
  Result := debug.gDbgBool3;
end;

{ 0x60F4E4 procedure SetgDbgString3(arg: String) }
procedure Sub_0060F4E4(arg: AnsiString); stdcall;
begin
  debug.gDbgString3 := arg;
end;

{ 0x60F52C function GetgDbgString3: String }
function Sub_0060F52C: AnsiString; stdcall;
begin
  Result := debug.gDbgString3;
end;

{ 0x60F544 procedure SetgDbgInt4(arg: Integer) }
procedure Sub_0060F544(arg: Integer); stdcall;
begin
  debug.gDbgInt4 := arg;
end;

{ 0x60F558 function GetgDbgInt4: Integer }
function Sub_0060F558: Integer; stdcall;
begin
  Result := debug.gDbgInt4;
end;

{ 0x60F560 procedure SetgDbgFloat4(arg: Float) }
procedure Sub_0060F560(arg: Single); stdcall;
begin
  debug.gDbgFloat4 := arg;
end;

{ 0x60F574 function GetgDbgFloat4: Float }
function Sub_0060F574: Single; stdcall;
begin
  Result := debug.gDbgFloat4;
end;

{ 0x60F584 procedure SetgDbgBool4(arg: Boolean) }
procedure Sub_0060F584(arg: Boolean); stdcall;
begin
  debug.gDbgBool4 := arg;
end;

{ 0x60F598 function GetgDbgBool4: Boolean }
function Sub_0060F598: Boolean; stdcall;
begin
  Result := debug.gDbgBool4;
end;

{ 0x60F5A0 procedure SetgDbgString4(arg: String) }
procedure Sub_0060F5A0(arg: AnsiString); stdcall;
begin
  debug.gDbgString4 := arg;
end;

{ 0x60F5E8 function GetgDbgString4: String }
function Sub_0060F5E8: AnsiString; stdcall;
begin
  Result := debug.gDbgString4;
end;
{ ---- delimited strings, random, script file stream (0x60F600..0x60F7D0) ---- }

{ 0x60F600 }
function ScriptIsDelimiterCharExists(const value: AnsiString; const delimiter: AnsiChar): Boolean; stdcall;
begin
  Result := OSWUtils.Sub_0089AF80(value, delimiter);
end;

{ 0x60F614 }
function ScriptGetDelimiterStringCount(const value: AnsiString; const delimiter, quotechar: AnsiChar): Integer; stdcall;
begin
  Result := OSWUtils.Sub_0089AFC0(value, delimiter, quotechar);
end;

{ 0x60F62C }
function ScriptGetDelimiterStringByIndex(const value: AnsiString; const delimiter, quotechar: AnsiChar;
  index: Integer): AnsiString; stdcall;
begin
  Result := OSWUtils.Sub_0089B0B8(value, delimiter, quotechar, index);
end;

{ 0x60F64C RandomExt: own 32-bit LCG in an Int64 (0x9048D4), seed $AB2A51 at unit init }
function Sub_0060F64C: Single; stdcall;
const
  cDiv: Single = 4294967296.0;               { 0x60F698 }
begin
  Var_009048D4 := (Var_009048D4 * $FC0D + $3C6EF35F) mod Int64($100000000);
  Result := Ext(Var_009048D4) / cDiv;
end;

{ 0x60F69C GetRandomKey }
function Sub_0060F69C: Integer; stdcall;
begin
  Result := Integer(Var_009048D4);
end;

{ 0x60F6A4 SetRandomKey (sign-extended) }
procedure Sub_0060F6A4(key: Integer); stdcall;
begin
  Var_009048D4 := key;
end;

{ 0x60F6BC GetRandomExtKey64 }
procedure Sub_0060F6BC(var key0: Integer; var key1: Integer); stdcall;
begin
  key0 := Integer(Var_009048D4 shr 32);    { ValueReader 0x8484D0: high, low dword }
  key1 := Integer(Var_009048D4);
end;

{ 0x60F6DC SetRandomExtKey64 }
procedure Sub_0060F6DC(const key0, key1: Integer); stdcall;
begin
  Var_009048D4 := ValueReader.Sub_008484AC(key0, key1);
end;

{ 0x60F6FC: TXDMScript.F78 is the script's file stream }
procedure ScriptOpenFileStreamForRead(const afilename: AnsiString); stdcall;
var
  S: TStream;
begin
  if XDMScript.Sub_00705944.F78 <> nil then
    XDMScript.Sub_00705944.F78.Free;
  if OSWApplicationFileIO.Sub_004C3618(afilename) then
  begin
    S := OSWApplicationFileIO.Sub_004C32FC(afilename, fmOpenRead or fmShareDenyWrite, False);
    XDMScript.Sub_00705944.F78 := S;
  end;
end;

{ 0x60F744 }
procedure ScriptOpenFileStreamForWrite(const afilename: AnsiString); stdcall;
var
  S: TStream;
begin
  if XDMScript.Sub_00705944.F78 <> nil then
    XDMScript.Sub_00705944.F78.Free;
  S := OSWApplicationFileIO.Sub_004C32FC(afilename, $FFFF, False);
  XDMScript.Sub_00705944.F78 := S;
end;

{ 0x60F780 }
procedure ScriptCloseFileStream; stdcall;
begin
  if XDMScript.Sub_00705944.F78 <> nil then
    XDMScript.Sub_00705944.F78.Free;
  XDMScript.Sub_00705944.F78 := nil;
end;

{ 0x60F7A4 }
procedure ScriptFileStreamWriteInteger(const avalue: Integer); stdcall;
begin
  if XDMScript.Sub_00705944.F78 <> nil then
    TStream(XDMScript.Sub_00705944.F78).Write(avalue, 4);
end;

{ 0x60F7D0: without a stream the original returns an uninitialised stack value }
function ScriptFileStreamReadInteger: Integer; stdcall;
var
  V: Integer;
begin
  V := 0;  // PORT: undefined in the original (no stream open)
  if XDMScript.Sub_00705944.F78 <> nil then
    TStream(XDMScript.Sub_00705944.F78).Read(V, 4);
  Result := V;
end;

{ 0x60F7F8 SavePresetStatsToBMP: the map file holds width, height, then (zone, preset) pairs column by column }
procedure Sub_0060F7F8(const amapfilename, abmpfilename: AnsiString); stdcall;
var
  S: TStream;
  Bmp: TBitmap;
  W, H, X, Y, Zone, Preset: Integer;
  ZoneItem: TXClimaticZoneItem;
  P: TXTerrainLocalPreset;
begin
  if not OSWApplicationFileIO.Sub_004C3618(amapfilename) then
    Exit;
  S := OSWApplicationFileIO.Sub_004C32FC(amapfilename, fmOpenRead or fmShareDenyWrite, False);
  Bmp := TBitmap.Create;
  S.Read(W, 4);
  S.Read(H, 4);
  Bmp.Width := W;
  Bmp.Height := H;
  for X := 0 to W - 1 do
    for Y := 0 to H - 1 do
    begin
      S.Read(Zone, 4);
      S.Read(Preset, 4);
      if (Zone > -1) and (Preset > -1) then
      begin
        ZoneItem := XDMScript.Sub_00705944.F4C.FMapGen.FField0048.Sub_00731360(Zone);
        if ZoneItem <> nil then
        begin
          P := ZoneItem.FTerrainLocalPresetList.Sub_00730D6C(Preset);
          if P <> nil then
            Bmp.Canvas.Pixels[X, Y] := P.FRed + (P.FGreen shl 8) + (P.FBlue shl 16)
          else
            Bmp.Canvas.Pixels[X, Y] := 0;
        end
        else
          Bmp.Canvas.Pixels[X, Y] := 0;
      end
      else
        Bmp.Canvas.Pixels[X, Y] := 0;
    end;
  Bmp.SaveToFile(abmpfilename);
  Bmp.Free;
  S.Free;
end;

{ 0x60F998: the Boolean of the final line intersection (0x50E24C) inside XMath 0x510C60 }
function ScriptGetTriangleCircleCenter(const x1, y1, x2, y2, x3, y3: Single; var xc, yc: Single): Boolean; stdcall;
begin
  Result := XMath.Sub_00510C60(xc, yc, x1, y1, x2, y2, x3, y3);
end;

{ 0x60F9BC: see 0x60F998 (XMath 0x510D6C) }
function ScriptGetTriangleCircleCenterTouchSides(const x1, y1, x2, y2, x3, y3: Single; var xc, yc: Single): Boolean; stdcall;
begin
  Result := XMath.Sub_00510D6C(xc, yc, x1, y1, x2, y2, x3, y3);
end;

{ 0x60F9E0 IsPointInHex }
function Sub_0060F9E0(const px, py, x0, y0, x1, y1, x2, y2, x3, y3, x4, y4, x5, y5: Single): Boolean; stdcall;
var
  XP, YP: array[0..5] of Single;
begin
  XP[0] := x0; YP[0] := y0;
  XP[1] := x1; YP[1] := y1;
  XP[2] := x2; YP[2] := y2;
  XP[3] := x3; YP[3] := y3;
  XP[4] := x4; YP[4] := y4;
  XP[5] := x5; YP[5] := y5;
  Result := OSWGeometry.Sub_004A6EF0(XP, YP, px, py);
end;

{ 0x60FA4C: the points lie in the XZ plane }
function ScriptGetTriangleArea(const x0, y0, x1, y1, x2, y2: Single): Single; stdcall;
var
  P0, P1, P2: TAffineVector;
begin
  P0 := OSWGeometry.Sub_004A2144(x0, 0, y0);
  P1 := OSWGeometry.Sub_004A2144(x1, 0, y1);
  P2 := OSWGeometry.Sub_004A2144(x2, 0, y2);
  Result := OSWGeometry.Sub_004A6D20(P0, P1, P2);
end;

{ 0x60FAA0 }
procedure ScriptCopyFileStream(const srcfilename, dstfilename: AnsiString); stdcall;
var
  Src, Dst: TFileStream;
begin
  Src := TFileStream.Create(OSWFileStream.Sub_004A17E8(srcfilename), 0);
  Dst := TFileStream.Create(OSWFileStream.Sub_004A17E8(dstfilename), $FFFF);
  Dst.CopyFrom(Src, Src.Size);
  Src.Free;
  Dst.Free;
end;

{ 0x60FB40 }
procedure ScriptDeleteFileStream(const filename: AnsiString); stdcall;
begin
  SysUtils.DeleteFile(filename);
end;

{ 0x60FB50 MoveFileStream: MOVEFILE_REPLACE_EXISTING or MOVEFILE_COPY_ALLOWED }
procedure Sub_0060FB50(const srcfilename, dstfilename: AnsiString); stdcall;
begin
  Windows.MoveFileExA(PAnsiChar(srcfilename), PAnsiChar(dstfilename), 3);
end;

{ 0x60FB70 }
procedure ScriptRenameFileStream(const oldfilename, newfilename: AnsiString); stdcall;
begin
  SysUtils.RenameFile(oldfilename, newfilename);
end;

{ ---- regular expressions: handles are TRegExpr objects (0x60FB84..0x60FD24) ---- }

function RegExprOf(reghnd: Integer): TRegExpr;
begin
  if (reghnd <> 0) and (TObject(PtrInt(reghnd)) is TRegExpr) then
    Result := TRegExpr(PtrInt(reghnd))
  else
    Result := nil;
end;

{ 0x60FB84 }
function ScriptRegExprCreate(const expression: AnsiString): Integer; stdcall;
var
  R: TRegExpr;
begin
  R := TRegExpr.Create;
  R.Expression := expression;
  Result := Integer(PtrInt(R));
end;

{ 0x60FBA8 }
procedure ScriptRegExprFree(const reghnd: Integer); stdcall;
begin
  if RegExprOf(reghnd) <> nil then
    RegExprOf(reghnd).Free;
end;

{ 0x60FBD0 }
procedure ScriptRegExprExpression(const reghnd: Integer; const expression: AnsiString); stdcall;
begin
  if RegExprOf(reghnd) <> nil then
    RegExprOf(reghnd).Expression := expression;
end;

{ 0x60FBFC }
function ScriptRegExprExec(const reghnd: Integer; const input: AnsiString): Boolean; stdcall;
begin
  if RegExprOf(reghnd) <> nil then
    Result := RegExprOf(reghnd).Exec(input)
  else
    Result := False;
end;

{ 0x60FC2C }
function ScriptRegExprExecPos(const reghnd: Integer; const input: AnsiString; offset: Integer): Boolean; stdcall;
var
  R: TRegExpr;
begin
  R := RegExprOf(reghnd);
  if R <> nil then
  begin
    R.InputString := input;
    Result := R.ExecPos(offset);
  end
  else
    Result := False;
end;

{ 0x60FC6C }
function ScriptRegExprExecNext(const reghnd: Integer): Boolean; stdcall;
begin
  if RegExprOf(reghnd) <> nil then
    Result := RegExprOf(reghnd).ExecNext
  else
    Result := False;
end;

{ 0x60FC98 }
function ScriptRegExprMatchCount(const reghnd: Integer): Integer; stdcall;
begin
  if RegExprOf(reghnd) <> nil then
    Result := RegExprOf(reghnd).SubExprMatchCount
  else
    Result := 0;
end;

{ 0x60FCC4 }
function ScriptRegExprMatchPos(const reghnd, idx: Integer): Integer; stdcall;
begin
  if RegExprOf(reghnd) <> nil then
    Result := RegExprOf(reghnd).MatchPos[idx]
  else
    Result := 0;
end;

{ 0x60FCF4 }
function ScriptRegExprMatchLen(const reghnd, idx: Integer): Integer; stdcall;
begin
  if RegExprOf(reghnd) <> nil then
    Result := RegExprOf(reghnd).MatchLen[idx]
  else
    Result := 0;
end;

{ 0x60FD24 }
function ScriptRegExprMatch(const reghnd, idx: Integer): AnsiString; stdcall;
begin
  if RegExprOf(reghnd) <> nil then
    Result := RegExprOf(reghnd).Match[idx]
  else
    Result := '';
end;

{ 0x60FD60 SetLogFileEnabled }
procedure Sub_0060FD60(val: Boolean); stdcall;
begin
  debug.LogFileEnabled := val;
end;

{ 0x60FD74 GetLogFileEnabled }
function Sub_0060FD74: Boolean; stdcall;
begin
  Result := debug.LogFileEnabled;
end;

{ 0x60FD7C GetDetectClassName }
function Sub_0060FD7C(const hnd: Integer): AnsiString; stdcall;
var
  C: Pointer;
begin
  C := XDMScript.Sub_00705944.Sub_007064CC(Pointer(PtrInt(hnd)));
  if C <> nil then
    Result := TClass(C).ClassName
  else
    Result := '';
end;

{ 0x60FDC8 }
function ScriptGetDetectClassInstance(const hnd: Integer): Boolean; stdcall;
begin
  Result := XDMScript.Sub_00705944.Sub_007064CC(Pointer(PtrInt(hnd))) <> nil;
end;

{ ---- stream handles (TStream objects, no validation; exceptions swallowed) (0x60FDE4..0x61035C) ---- }

function StreamOf(fs: Integer): TStream; inline;
begin
  Result := TStream(PtrInt(fs));
end;

{ 0x60FDE4 OpenFileRead }
function Sub_0060FDE4(const filename: AnsiString): Integer; stdcall;
begin
  if OSWApplicationFileIO.Sub_004C3618(filename) then
    Result := Integer(PtrInt(OSWApplicationFileIO.Sub_004C32FC(filename, fmOpenRead or fmShareDenyWrite, False)))
  else
    Result := 0;
end;

{ 0x60FE0C OpenFileWrite }
function Sub_0060FE0C(const filename: AnsiString): Integer; stdcall;
begin
  Result := Integer(PtrInt(OSWApplicationFileIO.Sub_004C32FC(filename, $FFFF, False)));
end;

{ 0x60FE24 CloseFile }
procedure Sub_0060FE24(const fs: Integer); stdcall;
begin
  try
    if fs <> 0 then
      StreamOf(fs).Free;
  except
  end;
end;

{ 0x60FE60 SizeFile }
function Sub_0060FE60(const fs: Integer): Integer; stdcall;
var
  R: Integer;
begin
  R := 0;
  try
    if fs <> 0 then
      R := Integer(StreamOf(fs).Size);
  except
  end;
  Result := R;
end;

{ 0x60FEAC WriteInteger }
procedure Sub_0060FEAC(const fs: Integer; const val: Integer); stdcall;
begin
  try
    if fs <> 0 then
      StreamOf(fs).Write(val, 4);
  except
  end;
end;

{ 0x60FEF0 WriteFloat }
procedure Sub_0060FEF0(const fs: Integer; const val: Single); stdcall;
begin
  try
    if fs <> 0 then
      StreamOf(fs).Write(val, 4);
  except
  end;
end;

{ 0x60FF34 WriteBoolean }
procedure Sub_0060FF34(const fs: Integer; const val: Boolean); stdcall;
begin
  try
    if fs <> 0 then
      StreamOf(fs).Write(val, 1);
  except
  end;
end;

{ 0x60FF78 WriteString }
procedure Sub_0060FF78(const fs: Integer; const val: AnsiString); stdcall;
begin
  try
    if fs <> 0 then
      ValueReader.Sub_00846A88(StreamOf(fs), val);
  except
  end;
end;

{ 0x60FFB8 WriteByte }
procedure Sub_0060FFB8(const fs: Integer; const val: Byte); stdcall;
begin
  try
    if fs <> 0 then
      StreamOf(fs).Write(val, 1);
  except
  end;
end;

{ 0x60FFFC WriteBuffer }
procedure Sub_0060FFFC(const fs: Integer; const val: Pointer; const size: Integer); stdcall;
begin
  try
    if fs <> 0 then
      StreamOf(fs).Write(PByte(val)^, size);
  except
  end;
end;

{ 0x610040 ReadInteger }
procedure Sub_00610040(const fs: Integer; var val: Integer); stdcall;
begin
  try
    if fs <> 0 then
      StreamOf(fs).Read(val, 4);
  except
  end;
end;

{ 0x610084 ReadFloat }
procedure Sub_00610084(const fs: Integer; var val: Single); stdcall;
begin
  try
    if fs <> 0 then
      StreamOf(fs).Read(val, 4);
  except
  end;
end;

{ 0x6100C8 ReadBoolean }
procedure Sub_006100C8(const fs: Integer; var val: Boolean); stdcall;
begin
  try
    if fs <> 0 then
      StreamOf(fs).Read(val, 1);
  except
  end;
end;

{ 0x61010C ReadString }
procedure Sub_0061010C(const fs: Integer; var val: AnsiString); stdcall;
begin
  try
    if fs <> 0 then
      val := ValueReader.Sub_00846A44(StreamOf(fs));
  except
  end;
end;

{ 0x610188 ReadByte }
procedure Sub_00610188(const fs: Integer; var val: Byte); stdcall;
begin
  try
    if fs <> 0 then
      StreamOf(fs).Read(val, 1);
  except
  end;
end;

{ 0x6101CC ReadBuffer: reads into the memory val points to }
procedure Sub_006101CC(const fs: Integer; var val: Pointer; const size: Integer); stdcall;
begin
  try
    if fs <> 0 then
      StreamOf(fs).Read(PByte(val)^, size);
  except
  end;
end;

{ 0x610210 SeekInteger }
procedure Sub_00610210(const fs: Integer); stdcall;
begin
  try
    if fs <> 0 then
      StreamOf(fs).Seek(Int64(4), soCurrent);
  except
  end;
end;

{ 0x610254 SeekFloat }
procedure Sub_00610254(const fs: Integer); stdcall;
begin
  try
    if fs <> 0 then
      StreamOf(fs).Seek(Int64(4), soCurrent);
  except
  end;
end;

{ 0x610298 SeekBoolean }
procedure Sub_00610298(const fs: Integer); stdcall;
begin
  try
    if fs <> 0 then
      StreamOf(fs).Seek(Int64(1), soCurrent);
  except
  end;
end;

{ 0x6102DC SeekString }
procedure Sub_006102DC(const fs: Integer); stdcall;
begin
  try
    if fs <> 0 then
      ValueReader.Sub_008469A8(StreamOf(fs));
  except
  end;
end;

{ 0x610318 SeekByte }
procedure Sub_00610318(const fs: Integer); stdcall;
begin
  try
    if fs <> 0 then
      StreamOf(fs).Seek(Int64(1), soCurrent);
  except
  end;
end;

{ 0x61035C SeekBuffer }
procedure Sub_0061035C(const fs, size: Integer); stdcall;
begin
  try
    if fs <> 0 then
      StreamOf(fs).Seek(Int64(size), soCurrent);
  except
  end;
end;

{ ---- bitmap handles (TBitmap / TTGAImage objects) (0x6103A4..0x610750) ---- }

{ 0x6103A4 CreateBitmap }
function Sub_006103A4: Integer; stdcall;
begin
  Result := Integer(PtrInt(TBitmap.Create));
end;

{ 0x6103B4 CreateBitmapTGA }
function Sub_006103B4: Integer; stdcall;
begin
  Result := Integer(PtrInt(TTGAImage.Create));
end;

function BitmapOf(bitmap: Integer): TBitmap; inline;
begin
  Result := TBitmap(PtrInt(bitmap));
end;

{ 0x6103C4 FreeBitmap }
procedure Sub_006103C4(const bitmap: Integer); stdcall;
begin
  try
    if bitmap <> 0 then
      BitmapOf(bitmap).Free;
  except
  end;
end;

{ 0x610400 LoadBitmap (TGraphic.LoadFromFile, virtual) }
procedure Sub_00610400(const bitmap: Integer; const filename: AnsiString); stdcall;
begin
  try
    if bitmap <> 0 then
      BitmapOf(bitmap).LoadFromFile(filename);
  except
  end;
end;

{ 0x610440 SaveBitmap }
procedure Sub_00610440(const bitmap: Integer; const filename: AnsiString); stdcall;
begin
  try
    if bitmap <> 0 then
      BitmapOf(bitmap).SaveToFile(filename);
  except
  end;
end;

{ 0x610480 SetBitmapSize }
procedure Sub_00610480(const bitmap, width, height: Integer); stdcall;
begin
  try
    if bitmap <> 0 then
    begin
      BitmapOf(bitmap).Width := width;
      BitmapOf(bitmap).Height := height;
    end;
  except
  end;
end;

{ 0x6104CC GetBitmapSize }
procedure Sub_006104CC(const bitmap: Integer; var width, height: Integer); stdcall;
begin
  try
    if bitmap <> 0 then
    begin
      width := BitmapOf(bitmap).Width;
      height := BitmapOf(bitmap).Height;
    end;
  except
  end;
end;

{ 0x61051C SetBitmapFormat: 1, 4, 8, 15, 16, 24, 32 bits; other values are ignored }
procedure ScriptSetBitmapFormat(const bitmap, numbit: Integer); stdcall;
begin
  try
    if bitmap <> 0 then
      case numbit of
        1: BitmapOf(bitmap).PixelFormat := pf1bit;
        4: BitmapOf(bitmap).PixelFormat := pf4bit;
        8: BitmapOf(bitmap).PixelFormat := pf8bit;
        15: BitmapOf(bitmap).PixelFormat := pf15bit;
        16: BitmapOf(bitmap).PixelFormat := pf16bit;
        24: BitmapOf(bitmap).PixelFormat := pf24bit;
        32: BitmapOf(bitmap).PixelFormat := pf32bit;
      end;
  except
  end;
end;

{ 0x6105F0 GetBitmapFormat }
function Sub_006105F0(const bitmap: Integer): Integer; stdcall;
var
  R: Integer;
begin
  R := 0;
  try
    if bitmap <> 0 then
      R := OSWCrossPlatform.Sub_008915BC(BitmapOf(bitmap).PixelFormat);
  except
  end;
  Result := R;
end;

{ 0x61063C SetBitmapPixel: 32-bit bitmaps through the scan line (BGRA), others through the canvas }
procedure Sub_0061063C(const bitmap, x, y: Integer; const r, g, b, a: Single); stdcall;
const
  c255: Single = 255;                         { 0x61074C }
var
  Bmp: TBitmap;
  Line: PByteArray;
begin
  try
    Bmp := BitmapOf(bitmap);
    if (Bmp <> nil) and (x >= 0) and (x < Bmp.Width) and (y >= 0) and (y < Bmp.Height) then
    begin
      if Bmp.PixelFormat = pf32bit then
      begin
        Line := Bmp.ScanLine[y];
        Line^[x * 4] := Byte(OSWGeometry.Sub_004A6A5C(b * c255));
        Line^[x * 4 + 1] := Byte(OSWGeometry.Sub_004A6A5C(g * c255));
        Line^[x * 4 + 2] := Byte(OSWGeometry.Sub_004A6A5C(r * c255));
        Line^[x * 4 + 3] := Byte(OSWGeometry.Sub_004A6A5C(a * c255));
      end
      else
        Bmp.Canvas.Pixels[x, y] := OSWCrossPlatform.Sub_008912CC(r, g, b);
    end;
  except
  end;
end;

{ 0x610750 GetBitmapPixel }
procedure Sub_00610750(const bitmap, x, y: Integer; var r, g, b, a: Single); stdcall;
const
  c255: Single = 255;                         { 0x6108CC }
var
  Bmp: TBitmap;
  Line: PByteArray;
  C: LongWord;
begin
  try
    Bmp := BitmapOf(bitmap);
    if (Bmp <> nil) and (x >= 0) and (x < Bmp.Width) and (y >= 0) and (y < Bmp.Height) then
    begin
      if Bmp.PixelFormat = pf32bit then
      begin
        Line := Bmp.ScanLine[y];
        b := Ext(Integer(Line^[x * 4])) / c255;
        g := Ext(Integer(Line^[x * 4 + 1])) / c255;
        r := Ext(Integer(Line^[x * 4 + 2])) / c255;
        a := Ext(Integer(Line^[x * 4 + 3])) / c255;
      end
      else
      begin
        C := LongWord(ColorToRGB(Bmp.Canvas.Pixels[x, y]));
        r := Ext(Integer(Byte(C))) / c255;         { 0x891324: low byte }
        g := Ext(Integer(OSWCrossPlatform.Sub_00891328(C))) / c255;
        b := Ext(Integer(OSWCrossPlatform.Sub_0089132C(C))) / c255;
        a := Ext(Integer(OSWCrossPlatform.Sub_00891330(C))) / c255;
      end;
    end;
  except
  end;
end;

{ ---- system (0x6108D0..0x6119E0) ---- }

{ 0x6108D0 GetHardwareCPUInfo }
procedure Sub_006108D0(var cpuvendor: AnsiString; var mmx, sse, sse2, sse3, sse4, htt, amdmmx, _3dnow,
  _3dnow2: Boolean; var numlogproc, numcores, maxmhz, curmhz: Integer); stdcall;
var
  L, C: Integer;
  MaxM, CurM: Cardinal;
begin
  CPUInfo.Sub_00607A04(cpuvendor, mmx, sse, sse2, sse3, sse4, htt, amdmmx, _3dnow, _3dnow2, L, C, MaxM, CurM);
  numlogproc := L;
  numcores := C;
  maxmhz := Integer(MaxM);
  curmhz := Integer(CurM);
end;

{ 0x610938 GetHardwareRAMInfo (KiB) }
procedure Sub_00610938(var totalphys, availphys, totalvirt, availvirt: Integer); stdcall;
var
  TP, AP, TV, AV: Int64;
begin
  CPUInfo.Sub_00607B60(TP, AP, TV, AV);
  totalphys := Integer(TP div 1024);
  availphys := Integer(AP div 1024);
  totalvirt := Integer(TV div 1024);
  availvirt := Integer(AV div 1024);
end;

{ 0x6109B4 GetWin32VideoControllerInfo: one '*' child per WMI Win32_VideoController }
procedure ScriptGetVideoControllers(const parser: Integer); stdcall;
const
  wbemFlagForwardOnly = $00000020;
var
  oEnum: IEnumVariant;
  iValue: LongWord;
  FSWbemLocator, FWMIService, FWbemObjectSet, FWbemObject: OleVariant;
  Root, Item: TOSWParserStruct;
begin
  try
    CoInitialize(nil);
    try
      Root := TOSWParserStruct(PtrInt(parser));
      FSWbemLocator := CreateOleObject('WbemScripting.SWbemLocator');
      FWMIService := FSWbemLocator.ConnectServer('localhost', 'root\CIMV2', '', '');
      FWbemObjectSet := FWMIService.ExecQuery('SELECT Name,DeviceID,PNPDeviceID,AdapterRAM,Availability,Status,' +
        'ConfigManagerErrorCode,DriverDate,DriverVersion,InstalledDisplayDrivers,VideoProcessor FROM Win32_VideoController',
        'WQL', wbemFlagForwardOnly);
      oEnum := IUnknown(FWbemObjectSet._NewEnum) as IEnumVariant;
      while oEnum.Next(1, FWbemObject, iValue) = 0 do
      begin
        Item := Root.Sub_00895430('*');
        Item.Sub_008971C4('Name', AnsiString(FWbemObject.Name));
        Item.Sub_008971C4('DeviceID', AnsiString(FWbemObject.DeviceID));
        Item.Sub_008971C4('PNPDeviceID', AnsiString(FWbemObject.PNPDeviceID));
        Item.Sub_008971C4('AdapterRAM', AnsiString(FWbemObject.AdapterRAM));
        Item.Sub_008971C4('Availability', AnsiString(FWbemObject.Availability));
        Item.Sub_008971C4('Status', AnsiString(FWbemObject.Status));
        Item.Sub_008971C4('ConfigManagerErrorCode', AnsiString(FWbemObject.ConfigManagerErrorCode));
        Item.Sub_008971C4('DriverDate', AnsiString(FWbemObject.DriverDate));
        Item.Sub_008971C4('DriverVersion', AnsiString(FWbemObject.DriverVersion));
        Item.Sub_008971C4('InstalledDisplayDrivers', AnsiString(FWbemObject.InstalledDisplayDrivers));
        Item.Sub_008971C4('VideoProcessor', AnsiString(FWbemObject.VideoProcessor));
        FWbemObject := Unassigned;
      end;
    finally
      CoUninitialize;
    end;
  except
  end;
end;

{ 0x61121C GetApplicationFileName }
function Sub_0061121C: AnsiString; stdcall;
begin
  Result := Application.ExeName;
end;

{ 0x611234 }
function ScriptWindowsRegistryReadString(root: Integer; const key, name: AnsiString): AnsiString; stdcall;
begin
  RegLayers.ReadRegString(HKEY(root), key, name, Result);
end;

{ 0x611250 IsAppInDEPExceptionList (the program's NX layer flag, 0x8FA2E8) }
function Sub_00611250: Boolean; stdcall;
begin
  Result := SysDEP.NXLayerSet;
end;

{ 0x611258 GetSystemDEPPolicy }
function Sub_00611258: Integer; stdcall;
begin
  Result := SysDEP.SystemDEPPolicy;
end;

{ 0x611260 GetProcessDEPEnabled }
function Sub_00611260: Boolean; stdcall;
begin
  Result := SysDEP.ProcessDEPEnabled;
end;

{ 0x611268 GetDEPExcepted }
function Sub_00611268: Boolean; stdcall;
begin
  Result := SysDEP.StackExecutionFaults;
end;

{ 0x611270 GetVirtualProtectFails }
function Sub_00611270: Integer; stdcall;
begin
  Result := dsBase.G008F6130;
end;

{ ToolHelp32 (ANSI, as the game's TlHelp32 import 0x60624C..0x60628C) }
type
  TProcessEntry32A = record
    dwSize: DWORD;
    cntUsage: DWORD;
    th32ProcessID: DWORD;
    th32DefaultHeapID: PtrUInt;
    th32ModuleID: DWORD;
    cntThreads: DWORD;
    th32ParentProcessID: DWORD;
    pcPriClassBase: LongInt;
    dwFlags: DWORD;
    szExeFile: array[0..MAX_PATH - 1] of AnsiChar;
  end;

const
  TH32CS_SNAPPROCESS = $00000002;

function CreateToolhelp32Snapshot(dwFlags, th32ProcessID: DWORD): THandle; stdcall;
  external 'kernel32.dll' name 'CreateToolhelp32Snapshot';
function Process32First(hSnapshot: THandle; var lppe: TProcessEntry32A): BOOL; stdcall;
  external 'kernel32.dll' name 'Process32First';
function Process32Next(hSnapshot: THandle; var lppe: TProcessEntry32A): BOOL; stdcall;
  external 'kernel32.dll' name 'Process32Next';

function ExeNameOf(const PE: TProcessEntry32A): AnsiString;
var
  N: Integer;
begin
  N := 0;
  while (N < MAX_PATH) and (PE.szExeFile[N] <> #0) do
    Inc(N);
  SetString(Result, PAnsiChar(@PE.szExeFile[0]), N);
end;

{ 0x611278 }
function ScriptGetProcessID(const processname: AnsiString; var processid: Integer): Boolean; stdcall;
var
  Snapshot: THandle;
  PE: TProcessEntry32A;
begin
  Result := False;
  try
    Snapshot := CreateToolhelp32Snapshot(TH32CS_SNAPPROCESS, 0);
    if Snapshot = 0 then
      Exit;
    try
      PE.dwSize := $128;
      if not Process32First(Snapshot, PE) then
        Exit;
      repeat
        if D7AnsiSameText(ExeNameOf(PE), processname) then
        begin
          processid := Integer(PE.th32ProcessID);
          Result := True;
          Break;
        end;
      until not Process32Next(Snapshot, PE);
    finally
      CloseHandle(Snapshot);
    end;
  except
  end;
end;

{ 0x6113A8: a match only ends the scan for the current name; the snapshot is not restarted between names }
function ScriptIsProcessesExist(const processes, delimiter: AnsiString; usage: Integer): Boolean; stdcall;
var
  ProcessName: AnsiString;
  Snapshot: THandle;
  Count, I: Integer;
  PE: TProcessEntry32A;
  D: AnsiChar;
begin
  Result := False;
  try
    Snapshot := CreateToolhelp32Snapshot(TH32CS_SNAPPROCESS, 0);
    if Snapshot = 0 then
      Exit;
    try
      PE.dwSize := $128;
      if not Process32First(Snapshot, PE) then
        Exit;
      I := 0;
      D := PAnsiChar(Pointer(delimiter))^;
      Count := OSWUtils.Sub_0089AFC0(processes, D, '"');
      if Count > 0 then
        ProcessName := OSWUtils.Sub_0089B0B8(processes, D, '"', I)
      else
        ProcessName := processes;
      repeat
        repeat
          if D7AnsiSameText(ExeNameOf(PE), ProcessName) or ((usage > 0) and (Int64(PE.cntUsage) > usage)) then
          begin
            Result := True;
            Break;
          end;
        until not Process32Next(Snapshot, PE);
        Inc(I);
        ProcessName := OSWUtils.Sub_0089B0B8(processes, PAnsiChar(Pointer(delimiter))^, '"', I);
      until I >= Count;
    finally
      CloseHandle(Snapshot);
    end;
  except
  end;
end;

{ 0x611554 }
procedure ScriptProcessesToParserStruct(const parser: Integer); stdcall;
var
  Snapshot: THandle;
  PE: TProcessEntry32A;
  Struct: TOSWParserStruct;
begin
  try
    Snapshot := CreateToolhelp32Snapshot(TH32CS_SNAPPROCESS, 0);
    if Snapshot = 0 then
      Exit;
    try
      PE.dwSize := $128;
      if not Process32First(Snapshot, PE) then
        Exit;
      repeat
        Struct := TOSWParserStruct(PtrInt(parser)).Sub_00895430('*');
        Struct.FValue := Format('%s %d', [PAnsiChar(@PE.szExeFile[0]), Integer(PE.cntUsage)]);
      until not Process32Next(Snapshot, PE);
    finally
      CloseHandle(Snapshot);
    end;
  except
  end;
end;

{ 0x6116C0 GetProcessMemoryInfo (KiB, signed division) }
function Sub_006116C0: Integer; stdcall;
begin
  Result := Integer(OSWCrossPlatform.Sub_008921B4) div 1024;
end;

{ 0x6116D4 }
function ScriptCanSupportPerMonitorDpi(autoenable: Boolean): Boolean; stdcall;
begin
  Result := DPIAwareness.Sub_00607E30(autoenable);
end;

{ 0x6116E4 }
function ScriptCanSupportOldDpiAwareness(autoenable: Boolean): Boolean; stdcall;
begin
  Result := DPIAwareness.Sub_00607E5C(autoenable);
end;

{ 0x6116F4 }
function ScriptIsWindows81OrLater: Boolean; stdcall;
begin
  Result := DPIAwareness.Sub_00607E84;
end;

{ 0x6116FC }
function ScriptGetPrimaryMonitorDPI: Integer; stdcall;
begin
  Result := DPIAwareness.Sub_00607EC4;
end;

{ 0x611704 }
function ScriptGetWindowMonitorDPI: Integer; stdcall;
begin
  Result := DPIAwareness.Sub_00607F10(XDMScript.Sub_00705944.F4C.FViewer.GetHandle);
end;

{ 0x61171C GetMonitorDPIFromPoint }
function Sub_0061171C(screenx, screeny: Integer): Integer; stdcall;
var
  P: TPoint;
begin
  P.X := screenx;
  P.Y := screeny;
  Result := DPIAwareness.Sub_00608080(P);
end;

{ 0x61173C }
function ScriptGetLastOSError: Integer; stdcall;
begin
  Result := Integer(Windows.GetLastError);
end;

{ 0x611744 }
function ScriptGetOSErrorMessage(code: Integer): AnsiString; stdcall;
begin
  Result := SysErrorMessage(code);
end;

{ 0x611758 LoadLibrary }
function Sub_00611758(const libname: AnsiString): Integer; stdcall;
var
  H: Integer;
begin
  try
    H := Integer(Windows.LoadLibraryA(PAnsiChar(libname)));
  except
    H := 0;
  end;
  Result := H;
end;

{ 0x61179C FreeLibrary: True also for a zero handle }
function Sub_0061179C(handle: Integer): Boolean; stdcall;
var
  R: Boolean;
begin
  try
    if handle <> 0 then
      Windows.FreeLibrary(HMODULE(handle));
    R := True;
  except
    R := False;
  end;
  Result := R;
end;

{ 0x6117E0 GetProcAddress }
function Sub_006117E0(handle: Integer; const funcname: AnsiString; var addr: Pointer): Boolean; stdcall;
var
  R: Boolean;
begin
  try
    if handle <> 0 then
    begin
      addr := Windows.GetProcAddress(HMODULE(handle), PAnsiChar(funcname));
      R := True;
    end
    else
    begin
      addr := nil;
      R := False;
    end;
  except
    addr := nil;
    R := False;
  end;
  Result := R;
end;

{ 0x611920 IsFunctionExists: the name of a 'function'/'procedure' declaration is looked up in the script }
function Sub_00611920(const funcargsdesc: AnsiString): Boolean; stdcall;
var
  T: TDSPasTokenizer;
  Name: AnsiString;
begin
  T := TDSPasTokenizer.Create;
  T.Sub_00517400(funcargsdesc);
  T.Sub_00517C98;
  if (GameUnit177.Sub_00519134(T, 4) or GameUnit177.Sub_00519134(T, 5)) and T.Sub_00517DB4(5) then
    Name := T.FPasPrevToken.FText
  else
    Name := '';
  Result := (Name <> '') and (XDMScript.Sub_00705944.Sub_0070E9FC(Name) <> nil);
  T.Free;
end;

{ 0x611844 AddProcAddress: registers a DLL export as a script function unless it exists }
function Sub_00611844(handle: Integer; const funcname, funcargsdesc: AnsiString): Boolean; stdcall;
var
  P: Pointer;
  R: Boolean;
begin
  try
    if handle <> 0 then
    begin
      P := Windows.GetProcAddress(HMODULE(handle), PAnsiChar(funcname));
      if P <> nil then
      begin
        if Sub_00611920(funcargsdesc) then
          R := True
        else
          R := XDMScript.Sub_00705944.Sub_0051A78C(funcargsdesc, P) <> nil;
      end
      else
        R := False;
    end
    else
      R := False;
  except
    R := False;
  end;
  Result := R;
end;

{ 0x6118C4 CreateFunction }
function Sub_006118C4(const funcargsdesc: AnsiString; const addr: Pointer): Boolean; stdcall;
var
  R: Boolean;
begin
  try
    if Sub_00611920(funcargsdesc) then
      R := True
    else
      R := XDMScript.Sub_00705944.Sub_0051A78C(funcargsdesc, addr) <> nil;
  except
    R := False;
  end;
  Result := R;
end;

{ 0x6119E0 RemoveFunction: TDSTypeBase 0x520430 = FFunctions.Remove (index >= 0 when found) }
function Sub_006119E0(const funcargsdesc: AnsiString): Boolean; stdcall;
var
  T: TDSPasTokenizer;
  Name: AnsiString;
  F: TDSBaseObject;
  R: Boolean;
begin
  R := False;
  try
    T := TDSPasTokenizer.Create;
    T.Sub_00517400(funcargsdesc);
    T.Sub_00517C98;
    if (GameUnit177.Sub_00519134(T, 4) or GameUnit177.Sub_00519134(T, 5)) and T.Sub_00517DB4(5) then
      Name := T.FPasPrevToken.FText
    else
      Name := '';
    F := XDMScript.Sub_00705944.Sub_0070E9FC(Name);
    if F <> nil then
      R := XDMScript.Sub_00705944.FFunctions.Sub_0089E038(F) >= 0
    else
      R := False;
    T.Free;
  except
    R := False;
  end;
  Result := R;
end;

{ 0x608238 RegisterFiles }
function Sub_00608238(AUnit: TDSUnit): Boolean;
begin
  AUnit.Sub_0051A78C(' function ExtractFileName(const afile: String): String', @Sub_0060E9F4);
  AUnit.Sub_0051A78C(' function ExtractFileExt(const afile: String): String', @ScriptExtractFileExt);
  AUnit.Sub_0051A78C(' function ExtractFilePath(const afile: String): String', @ScriptExtractFilePath);
  AUnit.Sub_0051A78C(' function IsFileExists(const afile: String): Boolean', @ScriptIsFileExists);
  AUnit.Sub_0051A78C(' function FileAge(const filename: String): Integer', @ScriptFileAge);
  AUnit.Sub_0051A78C(' function DateTimeNow(const format: String): String', @Sub_0060EA98);
  AUnit.Sub_0051A78C(' function DateTimeFormat(const format: String; const datetime: Integer): String', @Sub_0060EAB8);
  AUnit.Sub_0051A78C('procedure Sleep(const milisecvalue: Integer)', @ScriptSleep);
  AUnit.Sub_0051A78C('procedure SafeTrace(const msg: String)', @Sub_0060DA04);
  AUnit.Sub_0051A78C('procedure SafeLog(const msg: String)', @Sub_0060DA0C);
  AUnit.Sub_0051A78C('procedure SafeLogEx(const msg: String)', @Sub_0060DA58);
  AUnit.Sub_0051A78C('procedure SafeErrorLog(const msg: String)', @Sub_0060DAA4);
  AUnit.Sub_0051A78C('procedure SafeTimeLog(const msg: String)', @Sub_0060DAF0);
  AUnit.Sub_0051A78C('procedure SafeLogOpen(const msg: String)', @Sub_0060DB3C);
  AUnit.Sub_0051A78C('procedure SafeLogClose()', @Sub_0060DBC0);
  AUnit.Sub_0051A78C('procedure Trace(const msg: String)', @Sub_0060DBD0);
  AUnit.Sub_0051A78C('procedure Log(const msg: String)', @Sub_0060DBD8);
  AUnit.Sub_0051A78C('procedure LogEx(const msg: String)', @Sub_0060DC18);
  AUnit.Sub_0051A78C('procedure ErrorLog(const msg: String)', @Sub_0060DC58);
  AUnit.Sub_0051A78C('procedure TimeLog(const msg: String)', @Sub_0060DC98);
  AUnit.Sub_0051A78C('procedure LogOpen(const msg: String)', @Sub_0060DCD8);
  AUnit.Sub_0051A78C('procedure LogClose()', @ScriptLogClose);
  AUnit.Sub_0051A78C('procedure TimeLogReset()', @ScriptTimeLogReset);
  AUnit.Sub_0051A78C('procedure LogClear()', @ScriptLogClear);
  AUnit.Sub_0051A78C('procedure LogCreateWnd()', @Sub_0060DD68);
  AUnit.Sub_0051A78C('procedure LogReleaseWnd()', @ScriptLogReleaseWnd);
  AUnit.Sub_0051A78C(' function IsLogWndCreated: Boolean', @ScriptIsLogWndCreated);
  AUnit.Sub_0051A78C('procedure LogDisabled(dis: Boolean)', @ScriptLogDisabled);
  AUnit.Sub_0051A78C(' function IsLogDisabled: Boolean', @ScriptIsLogDisabled);
  AUnit.Sub_0051A78C('procedure LogGlobalDisabled(dis: Boolean)', @ScriptLogGlobalDisabled);
  AUnit.Sub_0051A78C(' function IsLogGlobalDisabled: Boolean', @ScriptIsLogGlobalDisabled);
  AUnit.Sub_0051A78C('procedure LogVisible(vis: Boolean)', @Sub_0060DDB4);
  AUnit.Sub_0051A78C(' function IsLogVisible: Boolean', @Sub_0060DDE0);
  AUnit.Sub_0051A78C(' function IsGameObjectByHandle(gohandle: Integer): Boolean', @ScriptIsGameObjectByHandle);
  AUnit.Sub_0051A78C(' function IsGroupByHandle(grhandle: Integer): Boolean', @ScriptIsGroupByHandle);
  AUnit.Sub_0051A78C(' function IsPlayerByHandle(plhandle: Integer): Boolean', @ScriptIsPlayerByHandle);
  AUnit.Sub_0051A78C(' function IsElementByHandle(index: Integer): Boolean', @ScriptIsElementByHandle);
  AUnit.Sub_0051A78C(' function GetObjectClassNameByHandle(ahandle: Integer): String', @Sub_0060DE5C);
  AUnit.Sub_0051A78C(' function SameText(const s1: String; const s2: String): Boolean', @ScriptSameText);
  AUnit.Sub_0051A78C(' function StrPos(const substr: String; const source: String): Integer', @Sub_0060DEB4);
  AUnit.Sub_0051A78C(' function StrPosEx(const substr: String; const source: String; posfrom: Integer): Integer', @Sub_0060DF1C);
  AUnit.Sub_0051A78C(' function StrExists(const source: String; const substr: String): Boolean', @Sub_0060DF88);
  AUnit.Sub_0051A78C(' function SubStr(const source: String; aindex, acount: Integer): String', @ScriptSubStr);
  AUnit.Sub_0051A78C(' function StrReplace(const instr, whatstr, tostr: String): String', @Sub_0060E010);
  AUnit.Sub_0051A78C(' function StrLength(const str: String): Integer', @ScriptStrLength);
  AUnit.Sub_0051A78C(' function StrToUpperCase(const str: String): String', @ScriptStrToUpperCase);
  AUnit.Sub_0051A78C(' function StrToLowerCase(const str: String): String', @ScriptStrToLowerCase);
  AUnit.Sub_0051A78C(' function StrTrim(const str: String): String', @ScriptStrTrim);
  AUnit.Sub_0051A78C(' function Chr(const val: Byte): Char', @ScriptChr);
  AUnit.Sub_0051A78C(' function Ord(const val: String): Byte', @ScriptOrd);
  AUnit.Sub_0051A78C(' function UIntToStr(const n: pointer): string', @ScriptUIntToStr);
  AUnit.Sub_0051A78C(' function Int64ToStr(const n: pointer): string', @Sub_0060E0E0);
  AUnit.Sub_0051A78C(' function UInt64ToStr(const n: pointer): string', @Sub_0060E110);
  AUnit.Sub_0051A78C(' function IntToStr(val: Integer): String', @ScriptIntToStr);
  AUnit.Sub_0051A78C(' function BoolToStr(val: Boolean): String', @ScriptBoolToStr);
  AUnit.Sub_0051A78C(' function FloatToStr(val: Float): String', @ScriptFloatToStr);
  AUnit.Sub_0051A78C(' function StrToInt(const val: String): Integer', @ScriptStrToInt);
  AUnit.Sub_0051A78C(' function StrToBool(const val: String): Boolean', @ScriptStrToBool);
  AUnit.Sub_0051A78C(' function StrToFloat(const val: String): Float', @ScriptStrToFloat);
  AUnit.Sub_0051A78C(' function Round(const val: Float): Integer', @ScriptRound);
  AUnit.Sub_0051A78C(' function Trunc(const val: Float): Integer', @ScriptTrunc);
  AUnit.Sub_0051A78C(' function Floor(const val: Float): Integer', @ScriptFloor);
  AUnit.Sub_0051A78C(' function Ceil(const val: Float): Integer', @ScriptCeil);
  AUnit.Sub_0051A78C(' function MathCeil(const val: Float): Integer', @Sub_0060E20C);
  AUnit.Sub_0051A78C(' function Abs(const val: Float): Float', @ScriptAbs);
  AUnit.Sub_0051A78C(' function Max(const a, b: Integer): Integer', @Sub_0060E23C);
  AUnit.Sub_0051A78C(' function Min(const a, b: Integer): Integer', @Sub_0060E250);
  AUnit.Sub_0051A78C(' function MaxFloat(const a, b: Float): Float', @ScriptMaxFloat);
  AUnit.Sub_0051A78C(' function MinFloat(const a, b: Float): Float', @ScriptMinFloat);
  AUnit.Sub_0051A78C('procedure Inc(var a: Integer; b: Integer)', @ScriptInc);
  AUnit.Sub_0051A78C('procedure Dec(var a: Integer; b: Integer)', @ScriptDec);
  AUnit.Sub_0051A78C(' function Lerp(const a, b, t: Float): Float', @ScriptLerp);
  AUnit.Sub_0051A78C(' function RandomExt(): Float', @Sub_0060F64C);
  AUnit.Sub_0051A78C(' function GetRandomKey: Integer', @Sub_0060F69C);
  AUnit.Sub_0051A78C('procedure SetRandomKey(key: Integer)', @Sub_0060F6A4);
  AUnit.Sub_0051A78C('procedure GetRandomExtKey64(var key0: Integer; var key1: Integer)', @Sub_0060F6BC);
  AUnit.Sub_0051A78C('procedure SetRandomExtKey64(const key0, key1: Integer)', @Sub_0060F6DC);
  AUnit.Sub_0051A78C(' function Sqrt(const val: Float): Float', @ScriptSqrt);
  AUnit.Sub_0051A78C(' function Sqr(const val: Float): Float', @ScriptSqr);
  AUnit.Sub_0051A78C(' function Sin(const val: Float): Float', @ScriptSin);
  AUnit.Sub_0051A78C(' function Cos(const val: Float): Float', @ScriptCos);
  AUnit.Sub_0051A78C(' function Tan(const val: Float): Float', @ScriptTan);
  AUnit.Sub_0051A78C(' function ArcSin(const val: Float): Float', @ScriptArcSin);
  AUnit.Sub_0051A78C(' function ArcCos(const val: Float): Float', @ScriptArcCos);
  AUnit.Sub_0051A78C(' function ArcTan(const val: Float): Float', @ScriptArcTan);
  AUnit.Sub_0051A78C(' function Clamp(const val, min, max: Float): Float', @ScriptClamp);
  AUnit.Sub_0051A78C(' function ClampInt(const val, min, max: Integer): Integer', @ScriptClampInt);
  AUnit.Sub_0051A78C(' function IsInRange(const val, min, max: Float): Boolean', @ScriptIsInRange);
  AUnit.Sub_0051A78C(' function IsInRangeInt(const val, min, max: Integer): Boolean', @ScriptIsInRangeInt);
  AUnit.Sub_0051A78C(' function Pow(const base, exponent: Float): Float', @ScriptPow);
  AUnit.Sub_0051A78C(' function Ln(const val: Float): Float', @ScriptLn);
  AUnit.Sub_0051A78C(' function Exp(const val: Float): Float', @ScriptExp);
  AUnit.Sub_0051A78C(' function VectorAngle(x1, y1, z1: Float; x2, y2, z2: Float): Float', @ScriptVectorAngle);
  AUnit.Sub_0051A78C(' function VectorDot(x1, y1, z1: Float; x2, y2, z2: Float): Float', @ScriptVectorDot);
  AUnit.Sub_0051A78C('procedure VectorCross(x1, y1, z1: Float; x2, y2, z2: Float; var rx, ry, rz: Float)', @ScriptVectorCross);
  AUnit.Sub_0051A78C(' function VectorDistance(x1, y1, z1: Float; x2, y2, z2: Float): Float', @ScriptVectorDistance);
  AUnit.Sub_0051A78C(' function VectorLength(x1, y1, z1: Float): Float', @ScriptVectorLength);
  AUnit.Sub_0051A78C('procedure VectorRotateX(var x1, y1, z1: Float; angle: Float)', @ScriptVectorRotateX);
  AUnit.Sub_0051A78C('procedure VectorRotateY(var x1, y1, z1: Float; angle: Float)', @ScriptVectorRotateY);
  AUnit.Sub_0051A78C('procedure VectorRotateZ(var x1, y1, z1: Float; angle: Float)', @ScriptVectorRotateZ);
  AUnit.Sub_0051A78C('procedure VectorRotateAxis(var x, y, z: Float; axisx, axisy, axisz: Float; angle: Float)', @ScriptVectorRotateAxis);
  AUnit.Sub_0051A78C('procedure VectorNormalize(var x, y, z: Float)', @Sub_0060E77C);
  AUnit.Sub_0051A78C('procedure VectorReflect(var vx, vy, vz: Float; nx, ny, nz: Float)', @ScriptVectorReflect);
  AUnit.Sub_0051A78C(' function PointInSector(cx, cy: Float; sx1, sy1: Float; sx2, sy2: Float; px, py: Float): Boolean', @ScriptPointInSector);
  AUnit.Sub_0051A78C('procedure PointLineClosestPoint(const px, py, pz, lpx, ply, lpz, ldx, ldy, ldz: Float; var x, y, z: Float)', @ScriptPointLineClosestPoint);
  AUnit.Sub_0051A78C(' function GetAngleToPosition(const x, y, z, tx, ty, tz, nulldirx, nulldiry, nulldirz: Float): Float', @M0060E924);
  AUnit.Sub_0051A78C(' function Random: Float', @ScriptRandom);
  AUnit.Sub_0051A78C(' function GetBuildVersion: String', @ScriptGetBuildVersion);
  AUnit.Sub_0051A78C(' function GetMapVersion: String', @ScriptGetMapVersion);
  AUnit.Sub_0051A78C(' function GetCoreVersion: Integer', @Sub_0060EB1C);
  AUnit.Sub_0051A78C(' function GetMapCoreVersion: Integer', @ScriptGetMapCoreVersion);
  AUnit.Sub_0051A78C(' function GetCirclesCountAroundCircle(const insideradius, outsideradius: Float): Integer', @ScriptGetCirclesCountAroundCircle);
  AUnit.Sub_0051A78C('procedure WideStringLoadWideLocaleTableItem(argres: Integer; const skey: String)', @Sub_0060EB48);
  AUnit.Sub_0051A78C('procedure WideStringLoadStringLocaleTableItem(argres: Integer; const skey: String)', @Sub_0060EBC0);
  AUnit.Sub_0051A78C('procedure WideStringLoadWideLocaleTableListItemByIndex(argres, ind: Integer; const skey: String)', @Sub_0060EC38);
  AUnit.Sub_0051A78C('procedure WideStringLoadStringLocaleTableListItemByIndex(argres, ind: Integer; const skey: String)', @Sub_0060ECB4);
  AUnit.Sub_0051A78C('procedure WideStringLoadWideLocaleTableListItemByID(argres: Integer; const sid, skey: String)', @Sub_0060ED30);
  AUnit.Sub_0051A78C('procedure WideStringLoadStringLocaleTableListItemByID(argres: Integer; const sid, skey: String)', @Sub_0060EDAC);
  AUnit.Sub_0051A78C('procedure WideStringLoadToString(var str: String; argres: Integer)', @ScriptWideStringLoadToString);
  AUnit.Sub_0051A78C('procedure WideStringLoadToStringCoded(var str: String; argres: Integer)', @Sub_0060EE54);
  AUnit.Sub_0051A78C('procedure WideStringAssignString(argres: Integer; const str: String)', @ScriptWideStringAssignString);
  AUnit.Sub_0051A78C('procedure WideStringAssignStringCoded(argres: Integer; const str: String)', @Sub_0060EF44);
  AUnit.Sub_0051A78C('procedure WideStringAssign(argres: Integer; arg1: Integer)', @ScriptWideStringAssign);
  AUnit.Sub_0051A78C('procedure WideStringAdd(argres: Integer; arg1: Integer; arg2: Integer)', @ScriptWideStringAdd);
  AUnit.Sub_0051A78C('procedure WideStringEmpty(argres: Integer)', @Sub_0060F104);
  AUnit.Sub_0051A78C('procedure WideStringReplace(argres: Integer; argsource: Integer; argwhat: Integer; argwith: Integer)', @Sub_0060F134);
  AUnit.Sub_0051A78C(' function WideStringLength(arg: Integer): Integer', @Sub_0060F1F8);
  AUnit.Sub_0051A78C(' function WideStringToString(arg, codepage: Integer): String', @Sub_0060F21C);
  AUnit.Sub_0051A78C(' function DefaultSystemCodePage: Integer', @ScriptDefaultSystemCodePage);
  AUnit.Sub_0051A78C('procedure SetgDbgInt0(arg: Integer)', @Sub_0060F254);
  AUnit.Sub_0051A78C(' function GetgDbgInt0: Integer', @Sub_0060F268);
  AUnit.Sub_0051A78C('procedure SetgDbgFloat0(arg: Float)', @Sub_0060F270);
  AUnit.Sub_0051A78C(' function GetgDbgFloat0: Float', @Sub_0060F284);
  AUnit.Sub_0051A78C('procedure SetgDbgBool0(arg: Boolean)', @Sub_0060F294);
  AUnit.Sub_0051A78C(' function GetgDbgBool0: Boolean', @Sub_0060F2A8);
  AUnit.Sub_0051A78C('procedure DScriptSetgDbgString0(arg: String)', @Sub_0060F2B0);
  AUnit.Sub_0051A78C(' function DScriptGetgDbgString0: String', @Sub_0060F2F8);
  AUnit.Sub_0051A78C('procedure SetgDbgInt1(arg: Integer)', @Sub_0060F310);
  AUnit.Sub_0051A78C(' function GetgDbgInt1: Integer', @Sub_0060F324);
  AUnit.Sub_0051A78C('procedure SetgDbgFloat1(arg: Float)', @Sub_0060F32C);
  AUnit.Sub_0051A78C(' function GetgDbgFloat1: Float', @Sub_0060F340);
  AUnit.Sub_0051A78C('procedure SetgDbgBool1(arg: Boolean)', @Sub_0060F350);
  AUnit.Sub_0051A78C(' function GetgDbgBool1: Boolean', @Sub_0060F364);
  AUnit.Sub_0051A78C('procedure SetgDbgString1(arg: String)', @Sub_0060F36C);
  AUnit.Sub_0051A78C(' function GetgDbgString1: String', @Sub_0060F3B4);
  AUnit.Sub_0051A78C('procedure SetgDbgInt2(arg: Integer)', @Sub_0060F3CC);
  AUnit.Sub_0051A78C(' function GetgDbgInt2: Integer', @Sub_0060F3E0);
  AUnit.Sub_0051A78C('procedure SetgDbgFloat2(arg: Float)', @Sub_0060F3E8);
  AUnit.Sub_0051A78C(' function GetgDbgFloat2: Float', @Sub_0060F3FC);
  AUnit.Sub_0051A78C('procedure SetgDbgBool2(arg: Boolean)', @Sub_0060F40C);
  AUnit.Sub_0051A78C(' function GetgDbgBool2: Boolean', @Sub_0060F420);
  AUnit.Sub_0051A78C('procedure SetgDbgString2(arg: String)', @Sub_0060F428);
  AUnit.Sub_0051A78C(' function GetgDbgString2: String', @Sub_0060F470);
  AUnit.Sub_0051A78C('procedure SetgDbgInt3(arg: Integer)', @Sub_0060F488);
  AUnit.Sub_0051A78C(' function GetgDbgInt3: Integer', @Sub_0060F49C);
  AUnit.Sub_0051A78C('procedure SetgDbgFloat3(arg: Float)', @Sub_0060F4A4);
  AUnit.Sub_0051A78C(' function GetgDbgFloat3: Float', @Sub_0060F4B8);
  AUnit.Sub_0051A78C('procedure SetgDbgBool3(arg: Boolean)', @Sub_0060F4C8);
  AUnit.Sub_0051A78C(' function GetgDbgBool3: Boolean', @Sub_0060F4DC);
  AUnit.Sub_0051A78C('procedure SetgDbgString3(arg: String)', @Sub_0060F4E4);
  AUnit.Sub_0051A78C(' function GetgDbgString3: String', @Sub_0060F52C);
  AUnit.Sub_0051A78C('procedure SetgDbgInt4(arg: Integer)', @Sub_0060F544);
  AUnit.Sub_0051A78C(' function GetgDbgInt4: Integer', @Sub_0060F558);
  AUnit.Sub_0051A78C('procedure SetgDbgFloat4(arg: Float)', @Sub_0060F560);
  AUnit.Sub_0051A78C(' function GetgDbgFloat4: Float', @Sub_0060F574);
  AUnit.Sub_0051A78C('procedure SetgDbgBool4(arg: Boolean)', @Sub_0060F584);
  AUnit.Sub_0051A78C(' function GetgDbgBool4: Boolean', @Sub_0060F598);
  AUnit.Sub_0051A78C('procedure SetgDbgString4(arg: String)', @Sub_0060F5A0);
  AUnit.Sub_0051A78C(' function GetgDbgString4: String', @Sub_0060F5E8);
  AUnit.Sub_0051A78C(' function IsDelimiterCharExists(const value: String; const delimiter: Char): Boolean', @ScriptIsDelimiterCharExists);
  AUnit.Sub_0051A78C(' function GetDelimiterStringCount(const value: String; const delimiter, quotechar: Char): Integer', @ScriptGetDelimiterStringCount);
  AUnit.Sub_0051A78C(' function GetDelimiterStringByIndex(const value: String; const delimiter, quotechar: Char; index: Integer): String', @ScriptGetDelimiterStringByIndex);
  AUnit.Sub_0051A78C('procedure OpenFileStreamForRead(const afilename: String)', @ScriptOpenFileStreamForRead);
  AUnit.Sub_0051A78C('procedure OpenFileStreamForWrite(const afilename: String)', @ScriptOpenFileStreamForWrite);
  AUnit.Sub_0051A78C('procedure CloseFileStream', @ScriptCloseFileStream);
  AUnit.Sub_0051A78C('procedure FileStreamWriteInteger(const avalue: Integer)', @ScriptFileStreamWriteInteger);
  AUnit.Sub_0051A78C(' function FileStreamReadInteger: Integer', @ScriptFileStreamReadInteger);
  AUnit.Sub_0051A78C('procedure SavePresetStatsToBMP(const amapfilename, abmpfilename: String)', @Sub_0060F7F8);
  AUnit.Sub_0051A78C(' function GetTriangleCircleCenter(const x1, y1, x2, y2, x3, y3: Float; var xc, yc: Float): Boolean', @ScriptGetTriangleCircleCenter);
  AUnit.Sub_0051A78C(' function GetTriangleCircleCenterTouchSides(const x1, y1, x2, y2, x3, y3: Float; var xc, yc: Float): Boolean', @ScriptGetTriangleCircleCenterTouchSides);
  AUnit.Sub_0051A78C(' function IsPointInHex(const px, py, x0, y0, x1, y1, x2, y2, x3, y3, x4, y4, x5, y5: Float): Boolean', @Sub_0060F9E0);
  AUnit.Sub_0051A78C(' function GetTriangleArea(const x0, y0, x1, y1, x2, y2: Float): Float', @ScriptGetTriangleArea);
  AUnit.Sub_0051A78C('procedure CopyFileStream(const srcfilename, dstfilename: String)', @ScriptCopyFileStream);
  AUnit.Sub_0051A78C('procedure DeleteFileStream(const filename: String)', @ScriptDeleteFileStream);
  AUnit.Sub_0051A78C('procedure MoveFileStream(const srcfilename, dstfilename: String)', @Sub_0060FB50);
  AUnit.Sub_0051A78C('procedure RenameFileStream(const oldfilename, newfilename: String)', @ScriptRenameFileStream);
  AUnit.Sub_0051A78C(' function RegExprCreate(const expression: String): Integer', @ScriptRegExprCreate);
  AUnit.Sub_0051A78C('procedure RegExprFree(const reghnd: Integer)', @ScriptRegExprFree);
  AUnit.Sub_0051A78C('procedure RegExprExpression(const reghnd: Integer; const expression: String)', @ScriptRegExprExpression);
  AUnit.Sub_0051A78C(' function RegExprExec(const reghnd: Integer; const input: String): Boolean', @ScriptRegExprExec);
  AUnit.Sub_0051A78C(' function RegExprExecPos(const reghnd: Integer; const input: String; offset: Integer): Boolean', @ScriptRegExprExecPos);
  AUnit.Sub_0051A78C(' function RegExprExecNext(const reghnd: Integer): Boolean', @ScriptRegExprExecNext);
  AUnit.Sub_0051A78C(' function RegExprMatchCount(const reghnd: Integer): Integer', @ScriptRegExprMatchCount);
  AUnit.Sub_0051A78C(' function RegExprMatchPos(const reghnd, idx: Integer): Integer', @ScriptRegExprMatchPos);
  AUnit.Sub_0051A78C(' function RegExprMatchLen(const reghnd, idx: Integer): Integer', @ScriptRegExprMatchLen);
  AUnit.Sub_0051A78C(' function RegExprMatch(const reghnd, idx: Integer): String', @ScriptRegExprMatch);
  AUnit.Sub_0051A78C('procedure SetLogFileEnabled(val: Boolean)', @Sub_0060FD60);
  AUnit.Sub_0051A78C(' function GetLogFileEnabled: Boolean', @Sub_0060FD74);
  AUnit.Sub_0051A78C(' function GetDetectClassName(const hnd: Integer): String', @Sub_0060FD7C);
  AUnit.Sub_0051A78C(' function GetDetectClassInstance(const hnd: Integer): Boolean', @ScriptGetDetectClassInstance);
  AUnit.Sub_0051A78C(' function OpenFileRead(const filename: String): Integer', @Sub_0060FDE4);
  AUnit.Sub_0051A78C(' function OpenFileWrite(const filename: String): Integer', @Sub_0060FE0C);
  AUnit.Sub_0051A78C('procedure CloseFile(const fs: Integer)', @Sub_0060FE24);
  AUnit.Sub_0051A78C(' function SizeFile(const fs: Integer): Integer', @Sub_0060FE60);
  AUnit.Sub_0051A78C('procedure WriteInteger(const fs: Integer; const val: Integer)', @Sub_0060FEAC);
  AUnit.Sub_0051A78C('procedure WriteFloat(const fs: Integer; const val: Float)', @Sub_0060FEF0);
  AUnit.Sub_0051A78C('procedure WriteBoolean(const fs: Integer; const val: Boolean)', @Sub_0060FF34);
  AUnit.Sub_0051A78C('procedure WriteString(const fs: Integer; const val: String)', @Sub_0060FF78);
  AUnit.Sub_0051A78C('procedure WriteByte(const fs: Integer; const val: Byte)', @Sub_0060FFB8);
  AUnit.Sub_0051A78C('procedure WriteBuffer(const fs: Integer; const val: Pointer; const size: Integer)', @Sub_0060FFFC);
  AUnit.Sub_0051A78C('procedure ReadInteger(const fs: Integer; var val: Integer)', @Sub_00610040);
  AUnit.Sub_0051A78C('procedure ReadFloat(const fs: Integer; var val: Float)', @Sub_00610084);
  AUnit.Sub_0051A78C('procedure ReadBoolean(const fs: Integer; var val: Boolean)', @Sub_006100C8);
  AUnit.Sub_0051A78C('procedure ReadString(const fs: Integer; var val: String)', @Sub_0061010C);
  AUnit.Sub_0051A78C('procedure ReadByte(const fs: Integer; var val: Byte)', @Sub_00610188);
  AUnit.Sub_0051A78C('procedure ReadBuffer(const fs: Integer; var val: Pointer; const size: Integer)', @Sub_006101CC);
  AUnit.Sub_0051A78C('procedure SeekInteger(const fs: Integer)', @Sub_00610210);
  AUnit.Sub_0051A78C('procedure SeekFloat(const fs: Integer)', @Sub_00610254);
  AUnit.Sub_0051A78C('procedure SeekBoolean(const fs: Integer)', @Sub_00610298);
  AUnit.Sub_0051A78C('procedure SeekString(const fs: Integer)', @Sub_006102DC);
  AUnit.Sub_0051A78C('procedure SeekByte(const fs: Integer)', @Sub_00610318);
  AUnit.Sub_0051A78C('procedure SeekBuffer(const fs, size: Integer)', @Sub_0061035C);
  AUnit.Sub_0051A78C(' function CreateBitmap: Integer', @Sub_006103A4);
  AUnit.Sub_0051A78C(' function CreateBitmapTGA: Integer', @Sub_006103B4);
  AUnit.Sub_0051A78C('procedure FreeBitmap(const bitmap: Integer)', @Sub_006103C4);
  AUnit.Sub_0051A78C('procedure LoadBitmap(const bitmap: Integer; const filename: String)', @Sub_00610400);
  AUnit.Sub_0051A78C('procedure SaveBitmap(const bitmap: Integer; const filename: String)', @Sub_00610440);
  AUnit.Sub_0051A78C('procedure SetBitmapSize(const bitmap, width, height: Integer)', @Sub_00610480);
  AUnit.Sub_0051A78C('procedure GetBitmapSize(const bitmap: Integer; var width, height: Integer)', @Sub_006104CC);
  AUnit.Sub_0051A78C('procedure SetBitmapFormat(const bitmap, numbit: Integer)', @ScriptSetBitmapFormat);
  AUnit.Sub_0051A78C(' function GetBitmapFormat(const bitmap: Integer): Integer', @Sub_006105F0);
  AUnit.Sub_0051A78C('procedure SetBitmapPixel(const bitmap, x, y: Integer; const r, g, b, a: Float)', @Sub_0061063C);
  AUnit.Sub_0051A78C('procedure GetBitmapPixel(const bitmap, x, y: Integer; var r, g, b, a: Float)', @Sub_00610750);
  AUnit.Sub_0051A78C('procedure GetHardwareCPUInfo(var cpuvendor: string; var mmx, sse, sse2, sse3, sse4, htt, amdmmx, _3dnow, _3dnow2: boolean; var numlogproc, numcores, maxmhz, curmhz: integer)', @Sub_006108D0);
  AUnit.Sub_0051A78C('procedure GetHardwareRAMInfo(var totalphys, availphys, totalvirt, availvirt: integer)', @Sub_00610938);
  AUnit.Sub_0051A78C('procedure GetWin32VideoControllerInfo(const parser: integer)', @ScriptGetVideoControllers);
  AUnit.Sub_0051A78C(' function GetApplicationFileName: string', @Sub_0061121C);
  AUnit.Sub_0051A78C(' function WindowsRegistryReadString(root: integer; const key, name: string): string', @ScriptWindowsRegistryReadString);
  AUnit.Sub_0051A78C(' function IsAppInDEPExceptionList: boolean', @Sub_00611250);
  AUnit.Sub_0051A78C(' function GetSystemDEPPolicy: integer', @Sub_00611258);
  AUnit.Sub_0051A78C(' function GetProcessDEPEnabled: boolean', @Sub_00611260);
  AUnit.Sub_0051A78C(' function GetDEPExcepted: boolean', @Sub_00611268);
  AUnit.Sub_0051A78C(' function GetVirtualProtectFails: integer', @Sub_00611270);
  AUnit.Sub_0051A78C(' function GetProcessID(const processname: string; var processid: integer): boolean', @ScriptGetProcessID);
  AUnit.Sub_0051A78C(' function IsProcessesExist(const processes, delimiter: string; usage: integer): boolean', @ScriptIsProcessesExist);
  AUnit.Sub_0051A78C('procedure ProcessesToParserStruct(const parser: integer)', @ScriptProcessesToParserStruct);
  AUnit.Sub_0051A78C(' function GetProcessMemoryInfo: integer', @Sub_006116C0);
  AUnit.Sub_0051A78C(' function CanSupportPerMonitorDpi(autoenable: boolean): boolean', @ScriptCanSupportPerMonitorDpi);
  AUnit.Sub_0051A78C(' function CanSupportOldDpiAwareness(autoenable: boolean): boolean', @ScriptCanSupportOldDpiAwareness);
  AUnit.Sub_0051A78C(' function IsWindows81OrLater: boolean', @ScriptIsWindows81OrLater);
  AUnit.Sub_0051A78C(' function GetPrimaryMonitorDPI: integer', @ScriptGetPrimaryMonitorDPI);
  AUnit.Sub_0051A78C(' function GetWindowMonitorDPI: integer', @ScriptGetWindowMonitorDPI);
  AUnit.Sub_0051A78C(' function GetMonitorDPIFromPoint(screenx, screeny: integer): integer', @Sub_0061171C);
  AUnit.Sub_0051A78C(' function GetLastOSError: integer', @ScriptGetLastOSError);
  AUnit.Sub_0051A78C(' function GetOSErrorMessage(code: integer): string', @ScriptGetOSErrorMessage);
  AUnit.Sub_0051A78C(' function LoadLibrary(const libname: string): integer', @Sub_00611758);
  AUnit.Sub_0051A78C(' function FreeLibrary(handle: integer): boolean', @Sub_0061179C);
  AUnit.Sub_0051A78C(' function GetProcAddress(handle: integer; const funcname: string; var addr: pointer): boolean', @Sub_006117E0);
  AUnit.Sub_0051A78C(' function AddProcAddress(handle: integer; const funcname, funcargsdesc: string): boolean', @Sub_00611844);
  AUnit.Sub_0051A78C(' function CreateFunction(const funcargsdesc: string; const addr: pointer): boolean', @Sub_006118C4);
  AUnit.Sub_0051A78C(' function IsFunctionExists(const funcargsdesc: string): boolean', @Sub_00611920);
  AUnit.Sub_0051A78C(' function RemoveFunction(const funcargsdesc: string): boolean', @Sub_006119E0);
  AUnit.Sub_0051A620('pi=3.14159265358979');
  AUnit.Sub_0051A444('IntRegister0', dsBase.Sub_0051F560, @G00904464);
  AUnit.Sub_0051A444('IntRegister1', dsBase.Sub_0051F560, @G00904468);
  AUnit.Sub_0051A444('IntRegister2', dsBase.Sub_0051F560, @G0090446C);
  AUnit.Sub_0051A444('IntRegister3', dsBase.Sub_0051F560, @G00904470);
  AUnit.Sub_0051A444('IntRegister4', dsBase.Sub_0051F560, @G00904474);
  AUnit.Sub_0051A444('IntRegister5', dsBase.Sub_0051F560, @G00904478);
  AUnit.Sub_0051A444('IntRegister6', dsBase.Sub_0051F560, @G0090447C);
  AUnit.Sub_0051A444('IntRegister7', dsBase.Sub_0051F560, @G00904480);
  AUnit.Sub_0051A444('BoolRegister0', dsBase.Sub_0051F578, @G00904484);
  AUnit.Sub_0051A444('BoolRegister1', dsBase.Sub_0051F578, @G00904485);
  AUnit.Sub_0051A444('BoolRegister2', dsBase.Sub_0051F578, @G00904486);
  AUnit.Sub_0051A444('BoolRegister3', dsBase.Sub_0051F578, @G00904487);
  AUnit.Sub_0051A444('BoolRegister4', dsBase.Sub_0051F578, @G00904488);
  AUnit.Sub_0051A444('BoolRegister5', dsBase.Sub_0051F578, @G00904489);
  AUnit.Sub_0051A444('BoolRegister6', dsBase.Sub_0051F578, @G0090448A);
  AUnit.Sub_0051A444('BoolRegister7', dsBase.Sub_0051F578, @G0090448B);
  AUnit.Sub_0051A444('FloatRegister0', dsBase.Sub_0051F580, @G0090448C);
  AUnit.Sub_0051A444('FloatRegister1', dsBase.Sub_0051F580, @G00904490);
  AUnit.Sub_0051A444('FloatRegister2', dsBase.Sub_0051F580, @G00904494);
  AUnit.Sub_0051A444('FloatRegister3', dsBase.Sub_0051F580, @G00904498);
  AUnit.Sub_0051A444('FloatRegister4', dsBase.Sub_0051F580, @G0090449C);
  AUnit.Sub_0051A444('FloatRegister5', dsBase.Sub_0051F580, @G009044A0);
  AUnit.Sub_0051A444('FloatRegister6', dsBase.Sub_0051F580, @G009044A4);
  AUnit.Sub_0051A444('FloatRegister7', dsBase.Sub_0051F580, @G009044A8);
  AUnit.Sub_0051A444('StringRegister0', dsBase.Sub_0051F570, @G009044AC);
  AUnit.Sub_0051A444('StringRegister1', dsBase.Sub_0051F570, @G009044B0);
  AUnit.Sub_0051A444('StringRegister2', dsBase.Sub_0051F570, @G009044B4);
  AUnit.Sub_0051A444('StringRegister3', dsBase.Sub_0051F570, @G009044B8);
  AUnit.Sub_0051A444('StringRegister4', dsBase.Sub_0051F570, @G009044BC);
  AUnit.Sub_0051A444('StringRegister5', dsBase.Sub_0051F570, @G009044C0);
  AUnit.Sub_0051A444('StringRegister6', dsBase.Sub_0051F570, @G009044C4);
  AUnit.Sub_0051A444('StringRegister7', dsBase.Sub_0051F570, @G009044C8);
  AUnit.Sub_0051A444('IntStateMachineResult', dsBase.Sub_0051F560, @Var_009044CC);
  AUnit.Sub_0051A444('IntSafeSleepTime', dsBase.Sub_0051F560, @Var_008FA30C);
  Result := True;
end;

end.
