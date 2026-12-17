unit XDScriptMisc;
{$IFDEF FPC}
  {$IFNDEF LINUX}
    {$DEFINE MISC_WIN64_FAST}
  {$ENDIF}
{$ENDIF}

// Registration strings preserve the spelling and parameter names exposed to game scripts.
interface

uses dsUnit, XDMScript, XProject, Math, OSWGeometry, StrUtils, SysUtils, debug, OSWGui, XWideStrUtils, XLocaleTable, XWideTable{$IFDEF MISC_WIN64_FAST}, XSpatialGridFast{$ENDIF};

function RegisterUnit(ScriptUnit: TDSUnit): Boolean; // @addr $608238
{$IFDEF FPC}
procedure MiscBmpCacheClear;
{$ENDIF}
{$IFDEF MISC_WIN64_FAST}
procedure MiscInvalidateFastSpatialGrid;
function MiscSyncFastSpatialGrid(SimTickStamp: Int64): TFastSpatialGrid;
function MiscFastFindNearestEnemy(CenterX, CenterZ, MinRadius, MaxRadius: Single;
  SourcePlayer: TObject; KindMask: LongWord; ExcludeObj: TObject;
  out Res: TSpatialNearestResult): Boolean;
function MiscFastHasEnemyInRadius(CenterX, CenterZ, Radius: Single;
  SourcePlayer: TObject; KindMask: LongWord): Boolean;
function MiscFastQueryObjectsInRadius(CenterX, CenterZ, Radius: Single;
  TeamMask, RequiredFlags, ExcludedFlags, KindMask: LongWord;
  UseObjectBounds: Boolean; var OutCount: LongInt): PSpatialLongIntBuf;
{$ENDIF}

function DScriptExtractFileName(const afile: AnsiString): AnsiString; stdcall; // @addr $60E9F4 @ida "void __stdcall $name(char **a_Result, char * a_afile);"
function DScriptExtractFileExt(const afile: AnsiString): AnsiString; stdcall; // @addr $60EA50 @ida "void __stdcall $name(char **a_Result, char * a_afile);"
function DScriptExtractFilePath(const afile: AnsiString): AnsiString; stdcall; // @addr $60EA64 @ida "void __stdcall $name(char **a_Result, char * a_afile);"
function DScriptIsFileExists(const afile: AnsiString): Boolean; stdcall; // @addr $60EA78
function DScriptFileAge(const filename: AnsiString): Integer; stdcall; // @addr $60EA88
function DScriptDateTimeNow(const format: AnsiString): AnsiString; stdcall; // @addr $60EA98 @ida "void __stdcall $name(char **a_Result, char * a_format);"
function DScriptDateTimeFormat(const format: AnsiString; const datetime: Integer): AnsiString; stdcall; // @addr $60EAB8 @ida "void __stdcall $name(char **a_Result, char * a_format, int a_datetime);"
procedure DScriptSleep(const milisecvalue: Integer); stdcall; // @addr $60D9F4
procedure DScriptSafeTrace(const msg: AnsiString); stdcall; // @addr $60DA04
procedure DScriptSafeLog(const msg: AnsiString); stdcall; // @addr $60DA0C
procedure DScriptSafeLogEx(const msg: AnsiString); stdcall; // @addr $60DA58
procedure DScriptSafeErrorLog(const msg: AnsiString); stdcall; // @addr $60DAA4
procedure DScriptSafeTimeLog(const msg: AnsiString); stdcall; // @addr $60DAF0
procedure DScriptSafeLogOpen(const msg: AnsiString); stdcall; // @addr $60DB3C
procedure DScriptSafeLogClose; stdcall; // @addr $60DBC0
procedure DScriptTrace(const msg: AnsiString); stdcall; // @addr $60DBD0
procedure DScriptLog(const msg: AnsiString); stdcall; // @addr $60DBD8
procedure DScriptLogEx(const msg: AnsiString); stdcall; // @addr $60DC18
procedure DScriptErrorLog(const msg: AnsiString); stdcall; // @addr $60DC58
procedure DScriptTimeLog(const msg: AnsiString); stdcall; // @addr $60DC98
procedure DScriptLogOpen(const msg: AnsiString); stdcall; // @addr $60DCD8
procedure DScriptLogClose; stdcall; // @addr $60DD50
procedure DScriptTimeLogReset; stdcall; // @addr $60DD58
procedure DScriptLogClear; stdcall; // @addr $60DD60
procedure DScriptLogCreateWnd; stdcall; // @addr $60DD68
procedure DScriptLogReleaseWnd; stdcall; // @addr $60DD70
function DScriptIsLogWndCreated: Boolean; stdcall; // @addr $60DD78
procedure DScriptLogDisabled(dis: Boolean); stdcall; // @addr $60DD84
function DScriptIsLogDisabled: Boolean; stdcall; // @addr $60DD94
procedure DScriptLogGlobalDisabled(dis: Boolean); stdcall; // @addr $60DD9C
function DScriptIsLogGlobalDisabled: Boolean; stdcall; // @addr $60DDAC
procedure DScriptLogVisible(vis: Boolean); stdcall; // @addr $60DDB4
function DScriptIsLogVisible: Boolean; stdcall; // @addr $60DDE0
function DScriptIsGameObjectByHandle(gohandle: Integer): Boolean; stdcall; // @addr $60DDEC
function DScriptIsGroupByHandle(grhandle: Integer): Boolean; stdcall; // @addr $60DE08
function DScriptIsPlayerByHandle(plhandle: Integer): Boolean; stdcall; // @addr $60DE24
function DScriptIsElementByHandle(index: Integer): Boolean; stdcall; // @addr $60DE40
function DScriptGetObjectClassNameByHandle(ahandle: Integer): AnsiString; stdcall; // @addr $60DE5C @ida "void __stdcall $name(char **a_Result, int a_ahandle);"
function DScriptSameText(const s1: AnsiString; const s2: AnsiString): Boolean; stdcall; // @addr $60DEA0
function DScriptStrPos(const substr: AnsiString; const source: AnsiString): Integer; stdcall; // @addr $60DEB4
function DScriptStrPosEx(const substr: AnsiString; const source: AnsiString; posfrom: Integer): Integer; stdcall; // @addr $60DF1C
function DScriptStrExists(const source: AnsiString; const substr: AnsiString): Boolean; stdcall; // @addr $60DF88
function DScriptSubStr(const source: AnsiString; aindex, acount: Integer): AnsiString; stdcall; // @addr $60DFF4 @ida "void __stdcall $name(char **a_Result, char * a_source, int a_aindex, int a_acount);"
function DScriptStrReplace(const instr, whatstr, tostr: AnsiString): AnsiString; stdcall; // @addr $60E010 @ida "void __stdcall $name(char **a_Result, char * a_instr, char * a_whatstr, char * a_tostr);"
function DScriptStrLength(const str: AnsiString): Integer; stdcall; // @addr $60E034
function DScriptStrToUpperCase(const str: AnsiString): AnsiString; stdcall; // @addr $60E044 @ida "void __stdcall $name(char **a_Result, char * a_str);"
function DScriptStrToLowerCase(const str: AnsiString): AnsiString; stdcall; // @addr $60E058 @ida "void __stdcall $name(char **a_Result, char * a_str);"
function DScriptStrTrim(const str: AnsiString): AnsiString; stdcall; // @addr $60E06C @ida "void __stdcall $name(char **a_Result, char * a_str);"
function DScriptChr(const val: Byte): Char; stdcall; // @addr $60E080
function DScriptOrd(const val: AnsiString): Byte; stdcall; // @addr $60E08C
function DScriptUIntToStr(const n: Pointer): AnsiString; stdcall; // @addr $60E0AC @ida "void __stdcall $name(char **a_Result, void * a_n);"
function DScriptInt64ToStr(const n: Pointer): AnsiString; stdcall; // @addr $60E0E0 @ida "void __stdcall $name(char **a_Result, void * a_n);"
function DScriptUInt64ToStr(const n: Pointer): AnsiString; stdcall; // @addr $60E110 @ida "void __stdcall $name(char **a_Result, void * a_n);"
function DScriptIntToStr(val: Integer): AnsiString; stdcall; // @addr $60E140 @ida "void __stdcall $name(char **a_Result, int a_val);"
function DScriptBoolToStr(val: Boolean): AnsiString; stdcall; // @addr $60E154 @ida "void __stdcall $name(char **a_Result, unsigned char a_val);"
function DScriptFloatToStr(val: Single): AnsiString; stdcall; // @addr $60E168 @ida "void __stdcall $name(char **a_Result, float a_val);"
function DScriptStrToInt(const val: AnsiString): Integer; stdcall; // @addr $60E184
function DScriptStrToBool(const val: AnsiString): Boolean; stdcall; // @addr $60E198
function DScriptStrToFloat(const val: AnsiString): Single; stdcall; // @addr $60E1AC
function DScriptRound(const val: Single): Integer; stdcall; // @addr $60E1CC
function DScriptTrunc(const val: Single): Integer; stdcall; // @addr $60E1DC
function DScriptFloor(const val: Single): Integer; stdcall; // @addr $60E1EC
function DScriptCeil(const val: Single): Integer; stdcall; // @addr $60E1FC
function DScriptMathCeil(const val: Single): Integer; stdcall; // @addr $60E20C
function DScriptAbs(const val: Single): Single; stdcall; // @addr $60E224
function DScriptMax(const a, b: Integer): Integer; stdcall; // @addr $60E23C
function DScriptMin(const a, b: Integer): Integer; stdcall; // @addr $60E250
function DScriptMaxFloat(const a, b: Single): Single; stdcall; // @addr $60E264
function DScriptMinFloat(const a, b: Single): Single; stdcall; // @addr $60E28C
procedure DScriptInc(var a: Integer; b: Integer); stdcall; // @addr $60E2B4
procedure DScriptDec(var a: Integer; b: Integer); stdcall; // @addr $60E2C4
function DScriptLerp(const a, b, t: Single): Single; stdcall; // @addr $60E2D4
function DScriptRandomExt: Single; stdcall; // @addr $60F64C
function DScriptGetRandomKey: Integer; stdcall; // @addr $60F69C
procedure DScriptSetRandomKey(key: Integer); stdcall; // @addr $60F6A4
procedure DScriptGetRandomExtKey64(var key0: Integer; var key1: Integer); stdcall; // @addr $60F6BC
procedure DScriptSetRandomExtKey64(const key0, key1: Integer); stdcall; // @addr $60F6DC
function DScriptSqrt(const val: Single): Single; stdcall; // @addr $60E2F4
function DScriptSqr(const val: Single): Single; stdcall; // @addr $60E30C
function DScriptSin(const val: Single): Single; stdcall; // @addr $60E324
function DScriptCos(const val: Single): Single; stdcall; // @addr $60E33C
function DScriptTan(const val: Single): Single; stdcall; // @addr $60E354
function DScriptArcSin(const val: Single): Single; stdcall; // @addr $60E36C
function DScriptArcCos(const val: Single): Single; stdcall; // @addr $60E384
function DScriptArcTan(const val: Single): Single; stdcall; // @addr $60E39C
function DScriptClamp(const val, min, max: Single): Single; stdcall; // @addr $60E3B4
function DScriptClampInt(const val, min, max: Integer): Integer; stdcall; // @addr $60E3D4
function DScriptIsInRange(const val, min, max: Single): Boolean; stdcall; // @addr $60E3EC
function DScriptIsInRangeInt(const val, min, max: Integer): Boolean; stdcall; // @addr $60E410
function DScriptPow(const base, exponent: Single): Single; stdcall; // @addr $60E42C
function DScriptLn(const val: Single): Single; stdcall; // @addr $60E448
function DScriptExp(const val: Single): Single; stdcall; // @addr $60E464
function DScriptVectorAngle(x1, y1, z1: Single; x2, y2, z2: Single): Single; stdcall; // @addr $60E48C
function DScriptVectorDot(x1, y1, z1: Single; x2, y2, z2: Single): Single; stdcall; // @addr $60E4E4
procedure DScriptVectorCross(x1, y1, z1: Single; x2, y2, z2: Single; var rx, ry, rz: Single); stdcall; // @addr $60E524
function DScriptVectorDistance(x1, y1, z1: Single; x2, y2, z2: Single): Single; stdcall; // @addr $60E578
function DScriptVectorLength(x1, y1, z1: Single): Single; stdcall; // @addr $60E5B8
procedure DScriptVectorRotateX(var x1, y1, z1: Single; angle: Single); stdcall; // @addr $60E5D8
procedure DScriptVectorRotateY(var x1, y1, z1: Single; angle: Single); stdcall; // @addr $60E63C
procedure DScriptVectorRotateZ(var x1, y1, z1: Single; angle: Single); stdcall; // @addr $60E6A0
procedure DScriptVectorRotateAxis(var x, y, z: Single; axisx, axisy, axisz: Single; angle: Single); stdcall; // @addr $60E704
procedure DScriptVectorNormalize(var x, y, z: Single); stdcall; // @addr $60E77C
procedure DScriptVectorReflect(var vx, vy, vz: Single; nx, ny, nz: Single); stdcall; // @addr $60E7F4
function DScriptPointInSector(cx, cy: Single; sx1, sy1: Single; sx2, sy2: Single; px, py: Single): Boolean; stdcall; // @addr $60E850
procedure DScriptPointLineClosestPoint(const px, py, pz, lpx, ply, lpz, ldx, ldy, ldz: Single; var x, y, z: Single); stdcall; // @addr $60E8B4
function DScriptGetAngleToPosition(const x, y, z, tx, ty, tz, nulldirx, nulldiry, nulldirz: Single): Single; stdcall; // @addr $60E924
function DScriptRandom: Single; stdcall; // @addr $60E47C
function DScriptGetBuildVersion: AnsiString; stdcall; // @addr $60EADC @ida "void __stdcall $name(char **a_Result);"
function DScriptGetMapVersion: AnsiString; stdcall; // @addr $60EAFC @ida "void __stdcall $name(char **a_Result);"
function DScriptGetCoreVersion: Integer; stdcall; // @addr $60EB1C
function DScriptGetMapCoreVersion: Integer; stdcall; // @addr $60EB24
function DScriptGetCirclesCountAroundCircle(const insideradius, outsideradius: Single): Integer; stdcall; // @addr $60EB34
procedure DScriptWideStringLoadWideLocaleTableItem(argres: Integer; const skey: AnsiString); stdcall; // @addr $60EB48
procedure DScriptWideStringLoadStringLocaleTableItem(argres: Integer; const skey: AnsiString); stdcall; // @addr $60EBC0
procedure DScriptWideStringLoadWideLocaleTableListItemByIndex(argres, ind: Integer; const skey: AnsiString); stdcall; // @addr $60EC38
procedure DScriptWideStringLoadStringLocaleTableListItemByIndex(argres, ind: Integer; const skey: AnsiString); stdcall; // @addr $60ECB4
procedure DScriptWideStringLoadWideLocaleTableListItemByID(argres: Integer; const sid, skey: AnsiString); stdcall; // @addr $60ED30
procedure DScriptWideStringLoadStringLocaleTableListItemByID(argres: Integer; const sid, skey: AnsiString); stdcall; // @addr $60EDAC
procedure DScriptWideStringLoadToString(var str: AnsiString; argres: Integer); stdcall; // @addr $60EE28
procedure DScriptWideStringLoadToStringCoded(var str: AnsiString; argres: Integer); stdcall; // @addr $60EE54
procedure DScriptWideStringAssignString(argres: Integer; const str: AnsiString); stdcall; // @addr $60EEF0
procedure DScriptWideStringAssignStringCoded(argres: Integer; const str: AnsiString); stdcall; // @addr $60EF44
procedure DScriptWideStringAssign(argres: Integer; arg1: Integer); stdcall; // @addr $60F060
procedure DScriptWideStringAdd(argres: Integer; arg1: Integer; arg2: Integer); stdcall; // @addr $60F0A4
procedure DScriptWideStringEmpty(argres: Integer); stdcall; // @addr $60F104
procedure DScriptWideStringReplace(argres: Integer; argsource: Integer; argwhat: Integer; argwith: Integer); stdcall; // @addr $60F134
function DScriptWideStringLength(arg: Integer): Integer; stdcall; // @addr $60F1F8
function DScriptWideStringToString(arg, codepage: Integer): AnsiString; stdcall; // @addr $60F21C @ida "void __stdcall $name(char **a_Result, int a_arg, int a_codepage);"
function DScriptDefaultSystemCodePage: Integer; stdcall; // @addr $60F24C
procedure DScriptSetgDbgInt0(arg: Integer); stdcall; // @addr $60F254
function DScriptGetgDbgInt0: Integer; stdcall; // @addr $60F268
procedure DScriptSetgDbgFloat0(arg: Single); stdcall; // @addr $60F270
function DScriptGetgDbgFloat0: Single; stdcall; // @addr $60F284
procedure DScriptSetgDbgBool0(arg: Boolean); stdcall; // @addr $60F294
function DScriptGetgDbgBool0: Boolean; stdcall; // @addr $60F2A8
procedure DScriptSetgDbgString0(arg: AnsiString); stdcall; // @addr $60F2B0
function DScriptGetgDbgString0: AnsiString; stdcall; // @addr $60F2F8 @ida "void __stdcall $name(char **a_Result);"
procedure DScriptSetgDbgInt1(arg: Integer); stdcall; // @addr $60F310
function DScriptGetgDbgInt1: Integer; stdcall; // @addr $60F324
procedure DScriptSetgDbgFloat1(arg: Single); stdcall; // @addr $60F32C
function DScriptGetgDbgFloat1: Single; stdcall; // @addr $60F340
procedure DScriptSetgDbgBool1(arg: Boolean); stdcall; // @addr $60F350
function DScriptGetgDbgBool1: Boolean; stdcall; // @addr $60F364
procedure DScriptSetgDbgString1(arg: AnsiString); stdcall; // @addr $60F36C
function DScriptGetgDbgString1: AnsiString; stdcall; // @addr $60F3B4 @ida "void __stdcall $name(char **a_Result);"
procedure DScriptSetgDbgInt2(arg: Integer); stdcall; // @addr $60F3CC
function DScriptGetgDbgInt2: Integer; stdcall; // @addr $60F3E0
procedure DScriptSetgDbgFloat2(arg: Single); stdcall; // @addr $60F3E8
function DScriptGetgDbgFloat2: Single; stdcall; // @addr $60F3FC
procedure DScriptSetgDbgBool2(arg: Boolean); stdcall; // @addr $60F40C
function DScriptGetgDbgBool2: Boolean; stdcall; // @addr $60F420
procedure DScriptSetgDbgString2(arg: AnsiString); stdcall; // @addr $60F428
function DScriptGetgDbgString2: AnsiString; stdcall; // @addr $60F470 @ida "void __stdcall $name(char **a_Result);"
procedure DScriptSetgDbgInt3(arg: Integer); stdcall; // @addr $60F488
function DScriptGetgDbgInt3: Integer; stdcall; // @addr $60F49C
procedure DScriptSetgDbgFloat3(arg: Single); stdcall; // @addr $60F4A4
function DScriptGetgDbgFloat3: Single; stdcall; // @addr $60F4B8
procedure DScriptSetgDbgBool3(arg: Boolean); stdcall; // @addr $60F4C8
function DScriptGetgDbgBool3: Boolean; stdcall; // @addr $60F4DC
procedure DScriptSetgDbgString3(arg: AnsiString); stdcall; // @addr $60F4E4
function DScriptGetgDbgString3: AnsiString; stdcall; // @addr $60F52C @ida "void __stdcall $name(char **a_Result);"
procedure DScriptSetgDbgInt4(arg: Integer); stdcall; // @addr $60F544
function DScriptGetgDbgInt4: Integer; stdcall; // @addr $60F558
procedure DScriptSetgDbgFloat4(arg: Single); stdcall; // @addr $60F560
function DScriptGetgDbgFloat4: Single; stdcall; // @addr $60F574
procedure DScriptSetgDbgBool4(arg: Boolean); stdcall; // @addr $60F584
function DScriptGetgDbgBool4: Boolean; stdcall; // @addr $60F598
procedure DScriptSetgDbgString4(arg: AnsiString); stdcall; // @addr $60F5A0
function DScriptGetgDbgString4: AnsiString; stdcall; // @addr $60F5E8 @ida "void __stdcall $name(char **a_Result);"
function DScriptIsDelimiterCharExists(const value: AnsiString; const delimiter: Char): Boolean; stdcall; // @addr $60F600
function DScriptGetDelimiterStringCount(const value: AnsiString; const delimiter, quotechar: Char): Integer; stdcall; // @addr $60F614
function DScriptGetDelimiterStringByIndex(const value: AnsiString; const delimiter, quotechar: Char; index: Integer): AnsiString; stdcall; // @addr $60F62C @ida "void __stdcall $name(char **a_Result, char * a_value, char a_delimiter, char a_quotechar, int a_index);"
procedure DScriptOpenFileStreamForRead(const afilename: AnsiString); stdcall; // @addr $60F6FC
procedure DScriptOpenFileStreamForWrite(const afilename: AnsiString); stdcall; // @addr $60F744
procedure DScriptCloseFileStream; stdcall; // @addr $60F780
procedure DScriptFileStreamWriteInteger(const avalue: Integer); stdcall; // @addr $60F7A4
function DScriptFileStreamReadInteger: Integer; stdcall; // @addr $60F7D0
procedure DScriptSavePresetStatsToBMP(const amapfilename, abmpfilename: AnsiString); stdcall; // @addr $60F7F8
function DScriptGetTriangleCircleCenter(const x1, y1, x2, y2, x3, y3: Single; var xc, yc: Single): Boolean; stdcall; // @addr $60F998
function DScriptGetTriangleCircleCenterTouchSides(const x1, y1, x2, y2, x3, y3: Single; var xc, yc: Single): Boolean; stdcall; // @addr $60F9BC
function DScriptIsPointInHex(const px, py, x0, y0, x1, y1, x2, y2, x3, y3, x4, y4, x5, y5: Single): Boolean; stdcall; // @addr $60F9E0
function DScriptGetTriangleArea(const x0, y0, x1, y1, x2, y2: Single): Single; stdcall; // @addr $60FA4C
procedure DScriptCopyFileStream(const srcfilename, dstfilename: AnsiString); stdcall; // @addr $60FAA0
procedure DScriptDeleteFileStream(const filename: AnsiString); stdcall; // @addr $60FB40
procedure DScriptMoveFileStream(const srcfilename, dstfilename: AnsiString); stdcall; // @addr $60FB50
procedure DScriptRenameFileStream(const oldfilename, newfilename: AnsiString); stdcall; // @addr $60FB70
function DScriptRegExprCreate(const expression: AnsiString): Integer; stdcall; // @addr $60FB84
procedure DScriptRegExprFree(const reghnd: Integer); stdcall; // @addr $60FBA8
procedure DScriptRegExprExpression(const reghnd: Integer; const expression: AnsiString); stdcall; // @addr $60FBD0
function DScriptRegExprExec(const reghnd: Integer; const input: AnsiString): Boolean; stdcall; // @addr $60FBFC
function DScriptRegExprExecPos(const reghnd: Integer; const input: AnsiString; offset: Integer): Boolean; stdcall; // @addr $60FC2C
function DScriptRegExprExecNext(const reghnd: Integer): Boolean; stdcall; // @addr $60FC6C
function DScriptRegExprMatchCount(const reghnd: Integer): Integer; stdcall; // @addr $60FC98
function DScriptRegExprMatchPos(const reghnd, idx: Integer): Integer; stdcall; // @addr $60FCC4
function DScriptRegExprMatchLen(const reghnd, idx: Integer): Integer; stdcall; // @addr $60FCF4
function DScriptRegExprMatch(const reghnd, idx: Integer): AnsiString; stdcall; // @addr $60FD24 @ida "void __stdcall $name(char **a_Result, int a_reghnd, int a_idx);"
procedure DScriptSetLogFileEnabled(val: Boolean); stdcall; // @addr $60FD60
function DScriptGetLogFileEnabled: Boolean; stdcall; // @addr $60FD74
function DScriptGetDetectClassName(const hnd: Integer): AnsiString; stdcall; // @addr $60FD7C @ida "void __stdcall $name(char **a_Result, int a_hnd);"
function DScriptGetDetectClassInstance(const hnd: Integer): Boolean; stdcall; // @addr $60FDC8
function DScriptOpenFileRead(const filename: AnsiString): Integer; stdcall; // @addr $60FDE4
function DScriptOpenFileWrite(const filename: AnsiString): Integer; stdcall; // @addr $60FE0C
procedure DScriptCloseFile(const fs: Integer); stdcall; // @addr $60FE24
function DScriptSizeFile(const fs: Integer): Integer; stdcall; // @addr $60FE60
procedure DScriptWriteInteger(const fs: Integer; const val: Integer); stdcall; // @addr $60FEAC
procedure DScriptWriteFloat(const fs: Integer; const val: Single); stdcall; // @addr $60FEF0
procedure DScriptWriteBoolean(const fs: Integer; const val: Boolean); stdcall; // @addr $60FF34
procedure DScriptWriteString(const fs: Integer; const val: AnsiString); stdcall; // @addr $60FF78
procedure DScriptWriteByte(const fs: Integer; const val: Byte); stdcall; // @addr $60FFB8
procedure DScriptWriteBuffer(const fs: Integer; const val: Pointer; const size: Integer); stdcall; // @addr $60FFFC
procedure DScriptReadInteger(const fs: Integer; var val: Integer); stdcall; // @addr $610040
procedure DScriptReadFloat(const fs: Integer; var val: Single); stdcall; // @addr $610084
procedure DScriptReadBoolean(const fs: Integer; var val: Boolean); stdcall; // @addr $6100C8
procedure DScriptReadString(const fs: Integer; var val: AnsiString); stdcall; // @addr $61010C
procedure DScriptReadByte(const fs: Integer; var val: Byte); stdcall; // @addr $610188
procedure DScriptReadBuffer(const fs: Integer; var val: Pointer; const size: Integer); stdcall; // @addr $6101CC
procedure DScriptSeekInteger(const fs: Integer); stdcall; // @addr $610210
procedure DScriptSeekFloat(const fs: Integer); stdcall; // @addr $610254
procedure DScriptSeekBoolean(const fs: Integer); stdcall; // @addr $610298
procedure DScriptSeekString(const fs: Integer); stdcall; // @addr $6102DC
procedure DScriptSeekByte(const fs: Integer); stdcall; // @addr $610318
procedure DScriptSeekBuffer(const fs, size: Integer); stdcall; // @addr $61035C
function DScriptCreateBitmap: Integer; stdcall; // @addr $6103A4
function DScriptCreateBitmapTGA: Integer; stdcall; // @addr $6103B4
procedure DScriptFreeBitmap(const bitmap: Integer); stdcall; // @addr $6103C4
procedure DScriptLoadBitmap(const bitmap: Integer; const filename: AnsiString); stdcall; // @addr $610400
procedure DScriptSaveBitmap(const bitmap: Integer; const filename: AnsiString); stdcall; // @addr $610440
procedure DScriptSetBitmapSize(const bitmap, AWidth, AHeight: Integer); stdcall; // @addr $610480
procedure DScriptGetBitmapSize(const bitmap: Integer; var AWidth, AHeight: Integer); stdcall; // @addr $6104CC
procedure DScriptSetBitmapFormat(const bitmap, numbit: Integer); stdcall; // @addr $61051C
function DScriptGetBitmapFormat(const bitmap: Integer): Integer; stdcall; // @addr $6105F0
procedure DScriptSetBitmapPixel(const bitmap, x, y: Integer; const r, g, b, a: Single); stdcall; // @addr $61063C
procedure DScriptGetBitmapPixel(const bitmap, x, y: Integer; var r, g, b, a: Single); stdcall; // @addr $610750
procedure DScriptGetHardwareCPUInfo(var cpuvendor: AnsiString; var mmx, sse, sse2, sse3, sse4, htt, amdmmx, _3dnow, _3dnow2: Boolean; var numlogproc, numcores, maxmhz, curmhz: Integer); stdcall; // @addr $6108D0
procedure DScriptGetHardwareRAMInfo(var totalphys, availphys, totalvirt, availvirt: Integer); stdcall; // @addr $610938
procedure DScriptGetWin32VideoControllerInfo(const parser: Integer); stdcall; // @addr $6109B4
function DScriptGetApplicationFileName: AnsiString; stdcall; // @addr $61121C @ida "void __stdcall $name(char **a_Result);"
function DScriptWindowsRegistryReadString(root: Integer; const key, name: AnsiString): AnsiString; stdcall; // @addr $611234 @ida "void __stdcall $name(char **a_Result, int a_root, char * a_key, char * a_name);"
function DScriptIsAppInDEPExceptionList: Boolean; stdcall; // @addr $611250
function DScriptGetSystemDEPPolicy: Integer; stdcall; // @addr $611258
function DScriptGetProcessDEPEnabled: Boolean; stdcall; // @addr $611260
function DScriptGetDEPExcepted: Boolean; stdcall; // @addr $611268
function DScriptGetVirtualProtectFails: Integer; stdcall; // @addr $611270
function DScriptGetProcessID(const processname: AnsiString; var processid: Integer): Boolean; stdcall; // @addr $611278
function DScriptIsProcessesExist(const processes, delimiter: AnsiString; usage: Integer): Boolean; stdcall; // @addr $6113A8
procedure DScriptProcessesToParserStruct(const parser: Integer); stdcall; // @addr $611554
function DScriptGetProcessMemoryInfo: Integer; stdcall; // @addr $6116C0
function DScriptCanSupportPerMonitorDpi(autoenable: Boolean): Boolean; stdcall; // @addr $6116D4
function DScriptCanSupportOldDpiAwareness(autoenable: Boolean): Boolean; stdcall; // @addr $6116E4
function DScriptIsWindows81OrLater: Boolean; stdcall; // @addr $6116F4
function DScriptGetPrimaryMonitorDPI: Integer; stdcall; // @addr $6116FC
function DScriptGetWindowMonitorDPI: Integer; stdcall; // @addr $611704
function DScriptGetMonitorDPIFromPoint(screenx, screeny: Integer): Integer; stdcall; // @addr $61171C
function DScriptGetLastOSError: Integer; stdcall; // @addr $61173C
function DScriptGetOSErrorMessage(code: Integer): AnsiString; stdcall; // @addr $611744 @ida "void __stdcall $name(char **a_Result, int a_code);"
function DScriptLoadLibrary(const libname: AnsiString): Integer; stdcall; // @addr $611758
function DScriptFreeLibrary(handle: Integer): Boolean; stdcall; // @addr $61179C
function DScriptGetProcAddress(handle: Integer; const funcname: AnsiString; var addr: Pointer): Boolean; stdcall; // @addr $6117E0
function DScriptAddProcAddress(handle: Integer; const funcname, funcargsdesc: AnsiString): Boolean; stdcall; // @addr $611844
function DScriptCreateFunction(const funcargsdesc: AnsiString; const addr: Pointer): Boolean; stdcall; // @addr $6118C4
function DScriptIsFunctionExists(const funcargsdesc: AnsiString): Boolean; stdcall; // @addr $611920
function DScriptRemoveFunction(const funcargsdesc: AnsiString): Boolean; stdcall; // @addr $6119E0

var
  gIntRegister0: PtrInt; // @addr $904464 @indirect $8FCB10
  gIntRegister1: PtrInt; // @addr $904468
  gIntRegister2: PtrInt; // @addr $90446C
  gIntRegister3: PtrInt; // @addr $904470
  gIntRegister4: PtrInt; // @addr $904474
  gIntRegister5: PtrInt; // @addr $904478
  gIntRegister6: PtrInt; // @addr $90447C
  gIntRegister7: PtrInt; // @addr $904480
  gBoolRegister0: Boolean; // @addr $904484 @indirect $8FBBD4
  gBoolRegister1: Boolean; // @addr $904485
  gBoolRegister2: Boolean; // @addr $904486
  gBoolRegister3: Boolean; // @addr $904487
  gBoolRegister4: Boolean; // @addr $904488
  gBoolRegister5: Boolean; // @addr $904489
  gBoolRegister6: Boolean; // @addr $90448A
  gBoolRegister7: Boolean; // @addr $90448B
  gFloatRegister0: Single; // @addr $90448C @indirect $8FC508
  gFloatRegister1: Single; // @addr $904490 @indirect $8FBE6C
  gFloatRegister2: Single; // @addr $904494 @indirect $8FBF40
  gFloatRegister3: Single; // @addr $904498
  gFloatRegister4: Single; // @addr $90449C
  gFloatRegister5: Single; // @addr $9044A0
  gFloatRegister6: Single; // @addr $9044A4
  gFloatRegister7: Single; // @addr $9044A8
  gStringRegister0: AnsiString; // @addr $9044AC
  gStringRegister1: AnsiString; // @addr $9044B0
  gStringRegister2: AnsiString; // @addr $9044B4
  gStringRegister3: AnsiString; // @addr $9044B8
  gStringRegister4: AnsiString; // @addr $9044BC
  gStringRegister5: AnsiString; // @addr $9044C0
  gStringRegister6: AnsiString; // @addr $9044C4
  gStringRegister7: AnsiString; // @addr $9044C8
  gIntStateMachineResult: Integer; // @addr $9044CC
  gIntSafeSleepTime: Integer = {$IFDEF FPC}0{$ELSE}1{$ENDIF}; // @addr $8FA30C

var
  gWideStrings: array[0..255] of WideString; // @addr $9044D0


implementation

uses {$IFNDEF LINUX}dsDep, {$ENDIF}XMisc, OSWVectorTypes, {$IFNDEF LINUX}XRegDep, {$ENDIF}Forms,
  {$IFDEF LINUX}DynLibs, FileUtil{$ELSE}Windows{$ENDIF}, OSWRegExpr, OSWUtils, dsBase, OSWMisc, Classes, Graphics, XMath, {$IFDEF LINUX}BMP, {$ENDIF}TGA,
  {$IFNDEF LINUX}XMonitorApi, {$ENDIF}OSWCrossPlatform, Types, XMapCover, XMapGenerator,
  {$IFNDEF LINUX}ActiveX, ComObj, Variants, TlHelp32, {$ENDIF}dsCommon, dsPasTokenizer, XHardwareUtils, OSWSerializer, OSWApplicationFileIO, OSWFileStream{$IFDEF FPC}, GraphType{$ENDIF}{$IFDEF CPUX86_64}{$IFDEF FPC}, XScriptHandleTable{$ENDIF}{$ENDIF}{$IFDEF MISC_WIN64_FAST}, XPortSettings, OSWPersistentClasses, OSWScene, XGameObject, XPlayer, XSpacePartition{$ENDIF};

function MiscObjToScriptHandle(Obj: TObject): Integer; {$IFDEF FPC}inline;{$ENDIF}
begin
  {$IFDEF CPUX86_64}{$IFDEF FPC}
  Result := ScriptObjToHandle(Obj);
  {$ELSE}
  Result := PtrInt(Obj);
  {$ENDIF}{$ELSE}
  Result := PtrInt(Obj);
  {$ENDIF}
end;

function ResolveMiscRegExpr(Handle: Integer): TRegExpr; {$IFDEF FPC}inline;{$ENDIF}
begin
  {$IFDEF CPUX86_64}{$IFDEF FPC}
  Result := TRegExpr(ScriptHandleToObj(Handle, TRegExpr));
  {$ELSE}
  if (Handle <> 0) and (TObject(PtrInt(Handle)) is TRegExpr) then
    Result := TRegExpr(PtrInt(Handle))
  else
    Result := nil;
  {$ENDIF}{$ELSE}
  {$IFDEF LINUX}
  if IsValidObjectAddr(Handle, TRegExpr) then
    Result := TRegExpr(PtrInt(Handle))
  else
    Result := nil;
  {$ELSE}
  if (Handle <> 0) and (TObject(PtrInt(Handle)) is TRegExpr) then
    Result := TRegExpr(PtrInt(Handle))
  else
    Result := nil;
  {$ENDIF}
  {$ENDIF}
end;

function ResolveMiscStream(Handle: Integer): TStream; {$IFDEF FPC}inline;{$ENDIF}
begin
  {$IFDEF CPUX86_64}{$IFDEF FPC}
  Result := TStream(ScriptHandleToObj(Handle, TStream));
  {$ELSE}
  Result := TStream(PtrInt(Handle));
  {$ENDIF}{$ELSE}
  Result := TStream(PtrInt(Handle));
  {$ENDIF}
end;

function ResolveMiscBitmap(Handle: Integer): TBitmap; {$IFDEF FPC}inline;{$ENDIF}
begin
  {$IFDEF CPUX86_64}{$IFDEF FPC}
  Result := TBitmap(ScriptHandleToObj(Handle, TBitmap));
  {$ELSE}
  Result := TBitmap(PtrInt(Handle));
  {$ENDIF}{$ELSE}
  Result := TBitmap(PtrInt(Handle));
  {$ENDIF}
end;

{$IFDEF FPC}
const
  MISC_BMP_CACHE_SIZE = 4;

type
  TMiscHackBitmap = class(TBitmap);
  TMiscHackSharedImage = class(TSharedImage);

  PMiscBmpCacheEntry = ^TMiscBmpCacheEntry;
  TMiscBmpCacheEntry = record
    Handle: Integer;
    Bmp: TBitmap;
    Data: PByte;
    BytesPerLine: PtrUInt;
    Width: Integer;
    Height: Integer;
    BytesPerPixel: Byte;
    RIdx: Byte;
    GIdx: Byte;
    BIdx: Byte;
    AIdx: Byte;
    HasAlpha: Boolean;
    ZeroAlphaOnWrite: Boolean;
    BottomUp: Boolean;
    Writable: Boolean;
  end;

var
  gMiscBmpCache: array[0..MISC_BMP_CACHE_SIZE - 1] of TMiscBmpCacheEntry;
  gMiscBmpCacheNext: Integer = 0;
  gByteToUnitSingle: array[0..255] of Single;

procedure MiscBmpCacheInvalidate(Handle: Integer); {$IFDEF FPC}inline;{$ENDIF}
var
  I: Integer;
begin
  for I := 0 to MISC_BMP_CACHE_SIZE - 1 do
    if gMiscBmpCache[I].Handle = Handle then
    begin
      gMiscBmpCache[I].Handle := 0;
      gMiscBmpCache[I].Bmp := nil;
      gMiscBmpCache[I].Data := nil;
      gMiscBmpCache[I].Writable := False;
    end;
end;

procedure MiscBmpCacheClear;
begin
  FillChar(gMiscBmpCache, SizeOf(gMiscBmpCache), 0);
  gMiscBmpCacheNext := 0;
end;

function MiscBmpCacheFind(Handle: Integer): PMiscBmpCacheEntry; inline;
begin
  if gMiscBmpCache[0].Handle = Handle then begin Result := @gMiscBmpCache[0]; Exit; end;
  if gMiscBmpCache[1].Handle = Handle then begin Result := @gMiscBmpCache[1]; Exit; end;
  if gMiscBmpCache[2].Handle = Handle then begin Result := @gMiscBmpCache[2]; Exit; end;
  if gMiscBmpCache[3].Handle = Handle then begin Result := @gMiscBmpCache[3]; Exit; end;
  Result := nil;
end;

function MiscPrepareRawImageForWrite(Bmp: TBitmap): PRawImage; inline;
begin
  Result := TMiscHackBitmap(Bmp).GetRawImagePtr;
  if (Result = nil) or (Result^.Data = nil) then Exit;
  if Bmp.BitmapHandleAllocated or
     (TMiscHackBitmap(Bmp).FSharedImage.SaveStream <> nil) or
     (TMiscHackSharedImage(TMiscHackBitmap(Bmp).FSharedImage).RefCount > 1) then
  begin
    Bmp.BeginUpdate(False);
    Bmp.EndUpdate(False);
    Result := TMiscHackBitmap(Bmp).GetRawImagePtr;
  end;
end;

function MiscBmpCachePopulate(Handle: Integer; Bmp: TBitmap; ForWrite: Boolean): PMiscBmpCacheEntry;
var
  RawImg: PRawImage;
  Desc: PRawImageDescription;
  RIdx, GIdx, BIdx, AIdx, BPP: Byte;
  HasAlpha, ZeroAlpha: Boolean;
  Slot, I: Integer;
begin
  Result := nil;
  if (Handle = 0) or (Bmp = nil) then Exit;
  if ForWrite then
    RawImg := MiscPrepareRawImageForWrite(Bmp)
  else
  begin
    if Bmp.BitmapHandleAllocated then
    begin
      { Sync any GDI Canvas drawings back into RawImage ONCE on cache miss }
      if Bmp.RawImage.Data = nil then Exit;
    end;
    RawImg := TMiscHackBitmap(Bmp).GetRawImagePtr;
  end;
  if (RawImg = nil) or (RawImg^.Data = nil) then Exit;
  Desc := @RawImg^.Description;
  if (Desc^.Width = 0) or (Desc^.Height = 0) then Exit;

  RIdx := 0;
  GIdx := 0;
  BIdx := 0;
  AIdx := 0;
  ZeroAlpha := False;
  HasAlpha := Bmp.PixelFormat = pf32bit;

  if (Desc^.PaletteColorCount = 0) and
     (Desc^.RedPrec = 8) and (Desc^.GreenPrec = 8) and (Desc^.BluePrec = 8) then
  begin
    if Desc^.BitsPerPixel = 32 then
    begin
      BPP := 4;
      if Desc^.ByteOrder = riboMSBFirst then
      begin
        RIdx := (Desc^.RedShift shr 3) xor 3;
        GIdx := (Desc^.GreenShift shr 3) xor 3;
        BIdx := (Desc^.BlueShift shr 3) xor 3;
        if Desc^.AlphaPrec = 8 then
          AIdx := (Desc^.AlphaShift shr 3) xor 3
        else
          AIdx := Byte(6 - RIdx - GIdx - BIdx);
      end
      else
      begin
        RIdx := Desc^.RedShift shr 3;
        GIdx := Desc^.GreenShift shr 3;
        BIdx := Desc^.BlueShift shr 3;
        if Desc^.AlphaPrec = 8 then
          AIdx := Desc^.AlphaShift shr 3
        else
          AIdx := Byte(6 - RIdx - GIdx - BIdx);
      end;
      ZeroAlpha := (not HasAlpha) and (Desc^.AlphaPrec = 0);
    end
    else if Desc^.BitsPerPixel = 24 then
    begin
      BPP := 3;
      if Desc^.ByteOrder = riboMSBFirst then
      begin
        RIdx := Byte(2 - (Desc^.RedShift shr 3));
        GIdx := Byte(2 - (Desc^.GreenShift shr 3));
        BIdx := Byte(2 - (Desc^.BlueShift shr 3));
      end
      else
      begin
        RIdx := Desc^.RedShift shr 3;
        GIdx := Desc^.GreenShift shr 3;
        BIdx := Desc^.BlueShift shr 3;
      end;
      HasAlpha := False;
    end
    else
      Exit;
  end
  else if (Desc^.BitsPerPixel = 8) and (Desc^.PaletteColorCount = 0) and
          (Desc^.Format = ricfGray) and (Desc^.RedPrec = 8) then
  begin
    BPP := 1;
    HasAlpha := False;
  end
  else
    Exit;

  Slot := -1;
  for I := 0 to MISC_BMP_CACHE_SIZE - 1 do
    if gMiscBmpCache[I].Handle = Handle then
    begin
      Slot := I;
      Break;
    end;
  if Slot < 0 then
  begin
    for I := 0 to MISC_BMP_CACHE_SIZE - 1 do
      if gMiscBmpCache[I].Handle = 0 then
      begin
        Slot := I;
        Break;
      end;
    if Slot < 0 then
    begin
      Slot := gMiscBmpCacheNext;
      gMiscBmpCacheNext := (gMiscBmpCacheNext + 1) and (MISC_BMP_CACHE_SIZE - 1);
    end;
  end;

  Result := @gMiscBmpCache[Slot];
  Result^.Handle := Handle;
  Result^.Bmp := Bmp;
  Result^.Data := RawImg^.Data;
  Result^.BytesPerLine := Desc^.BytesPerLine;
  Result^.Width := Integer(Desc^.Width);
  Result^.Height := Integer(Desc^.Height);
  Result^.BytesPerPixel := BPP;
  Result^.RIdx := RIdx;
  Result^.GIdx := GIdx;
  Result^.BIdx := BIdx;
  Result^.AIdx := AIdx;
  Result^.HasAlpha := HasAlpha;
  Result^.ZeroAlphaOnWrite := ZeroAlpha;
  Result^.BottomUp := Desc^.LineOrder = riloBottomToTop;
  Result^.Writable := ForWrite;
end;

function MiscFastSetBitmapPixelRGBA(Bmp: TBitmap; X, Y: Integer;
  R, G, B, A: Byte; WriteAlpha: Boolean): Boolean;
var
  RawImg: PRawImage;
  Desc: PRawImageDescription;
  LineY: Integer;
  PixelPtr: PByte;
  RIdx, GIdx, BIdx, AIdx: Byte;
begin
  Result := False;
  RawImg := MiscPrepareRawImageForWrite(Bmp);
  if (RawImg = nil) or (RawImg^.Data = nil) then Exit;
  Desc := @RawImg^.Description;
  if (X < 0) or (Y < 0) or
     (Cardinal(X) >= Desc^.Width) or (Cardinal(Y) >= Desc^.Height) then
    Exit;
  if Desc^.LineOrder = riloBottomToTop then
    LineY := Integer(Desc^.Height) - 1 - Y
  else
    LineY := Y;
  PixelPtr := RawImg^.Data;
  Inc(PixelPtr, PtrUInt(LineY) * Desc^.BytesPerLine);
  if (Desc^.PaletteColorCount = 0) and
     (Desc^.RedPrec = 8) and (Desc^.GreenPrec = 8) and (Desc^.BluePrec = 8) then
  begin
    if Desc^.BitsPerPixel = 32 then
    begin
      if Desc^.ByteOrder = riboMSBFirst then
      begin
        RIdx := (Desc^.RedShift shr 3) xor 3;
        GIdx := (Desc^.GreenShift shr 3) xor 3;
        BIdx := (Desc^.BlueShift shr 3) xor 3;
        if Desc^.AlphaPrec = 8 then
          AIdx := (Desc^.AlphaShift shr 3) xor 3
        else
          AIdx := Byte(6 - RIdx - GIdx - BIdx);
      end
      else
      begin
        RIdx := Desc^.RedShift shr 3;
        GIdx := Desc^.GreenShift shr 3;
        BIdx := Desc^.BlueShift shr 3;
        if Desc^.AlphaPrec = 8 then
          AIdx := Desc^.AlphaShift shr 3
        else
          AIdx := Byte(6 - RIdx - GIdx - BIdx);
      end;
      Inc(PixelPtr, PtrUInt(X) * 4);
      PByteArray(PixelPtr)^[RIdx] := R;
      PByteArray(PixelPtr)^[GIdx] := G;
      PByteArray(PixelPtr)^[BIdx] := B;
      if WriteAlpha then
        PByteArray(PixelPtr)^[AIdx] := A
      else if Desc^.AlphaPrec = 0 then
        PByteArray(PixelPtr)^[AIdx] := 0;
      Result := True;
      Exit;
    end
    else if Desc^.BitsPerPixel = 24 then
    begin
      if Desc^.ByteOrder = riboMSBFirst then
      begin
        RIdx := Byte(2 - (Desc^.RedShift shr 3));
        GIdx := Byte(2 - (Desc^.GreenShift shr 3));
        BIdx := Byte(2 - (Desc^.BlueShift shr 3));
      end
      else
      begin
        RIdx := Desc^.RedShift shr 3;
        GIdx := Desc^.GreenShift shr 3;
        BIdx := Desc^.BlueShift shr 3;
      end;
      Inc(PixelPtr, PtrUInt(X) * 3);
      PByteArray(PixelPtr)^[RIdx] := R;
      PByteArray(PixelPtr)^[GIdx] := G;
      PByteArray(PixelPtr)^[BIdx] := B;
      Result := True;
      Exit;
    end;
  end
  else if (Desc^.BitsPerPixel = 8) and (Desc^.PaletteColorCount = 0) and
          (Desc^.Format = ricfGray) and (Desc^.RedPrec = 8) and
          (R = G) and (G = B) then
  begin
    Inc(PixelPtr, PtrUInt(X));
    PixelPtr^ := R;
    Result := True;
  end;
end;

function MiscFastGetBitmapPixelRGBA(Bmp: TBitmap; X, Y: Integer;
  ReadAlpha: Boolean; out R, G, B, A: Byte): Boolean;
var
  RawImg: PRawImage;
  Desc: PRawImageDescription;
  LineY: Integer;
  PixelPtr: PByte;
  RIdx, GIdx, BIdx, AIdx, GrayVal: Byte;
begin
  Result := False;
  if Bmp.BitmapHandleAllocated then
  begin
    { Sync any GDI Canvas drawings back into RawImage before direct reads }
    if Bmp.RawImage.Data = nil then Exit;
  end;
  RawImg := TMiscHackBitmap(Bmp).GetRawImagePtr;
  if (RawImg = nil) or (RawImg^.Data = nil) then Exit;
  Desc := @RawImg^.Description;
  if (X < 0) or (Y < 0) or
     (Cardinal(X) >= Desc^.Width) or (Cardinal(Y) >= Desc^.Height) then
    Exit;
  if Desc^.LineOrder = riloBottomToTop then
    LineY := Integer(Desc^.Height) - 1 - Y
  else
    LineY := Y;
  PixelPtr := RawImg^.Data;
  Inc(PixelPtr, PtrUInt(LineY) * Desc^.BytesPerLine);
  if (Desc^.PaletteColorCount = 0) and
     (Desc^.RedPrec = 8) and (Desc^.GreenPrec = 8) and (Desc^.BluePrec = 8) then
  begin
    if Desc^.BitsPerPixel = 32 then
    begin
      if Desc^.ByteOrder = riboMSBFirst then
      begin
        RIdx := (Desc^.RedShift shr 3) xor 3;
        GIdx := (Desc^.GreenShift shr 3) xor 3;
        BIdx := (Desc^.BlueShift shr 3) xor 3;
        if Desc^.AlphaPrec = 8 then
          AIdx := (Desc^.AlphaShift shr 3) xor 3
        else
          AIdx := Byte(6 - RIdx - GIdx - BIdx);
      end
      else
      begin
        RIdx := Desc^.RedShift shr 3;
        GIdx := Desc^.GreenShift shr 3;
        BIdx := Desc^.BlueShift shr 3;
        if Desc^.AlphaPrec = 8 then
          AIdx := Desc^.AlphaShift shr 3
        else
          AIdx := Byte(6 - RIdx - GIdx - BIdx);
      end;
      Inc(PixelPtr, PtrUInt(X) * 4);
      R := PByteArray(PixelPtr)^[RIdx];
      G := PByteArray(PixelPtr)^[GIdx];
      B := PByteArray(PixelPtr)^[BIdx];
      if ReadAlpha then
        A := PByteArray(PixelPtr)^[AIdx]
      else
        A := 0;
      Result := True;
      Exit;
    end
    else if Desc^.BitsPerPixel = 24 then
    begin
      if Desc^.ByteOrder = riboMSBFirst then
      begin
        RIdx := Byte(2 - (Desc^.RedShift shr 3));
        GIdx := Byte(2 - (Desc^.GreenShift shr 3));
        BIdx := Byte(2 - (Desc^.BlueShift shr 3));
      end
      else
      begin
        RIdx := Desc^.RedShift shr 3;
        GIdx := Desc^.GreenShift shr 3;
        BIdx := Desc^.BlueShift shr 3;
      end;
      Inc(PixelPtr, PtrUInt(X) * 3);
      R := PByteArray(PixelPtr)^[RIdx];
      G := PByteArray(PixelPtr)^[GIdx];
      B := PByteArray(PixelPtr)^[BIdx];
      A := 0;
      Result := True;
      Exit;
    end;
  end
  else if (Desc^.BitsPerPixel = 8) and (Desc^.PaletteColorCount = 0) and
          (Desc^.Format = ricfGray) and (Desc^.RedPrec = 8) then
  begin
    Inc(PixelPtr, PtrUInt(X));
    GrayVal := PixelPtr^;
    R := GrayVal;
    G := GrayVal;
    B := GrayVal;
    A := 0;
    Result := True;
  end;
end;
{$ENDIF}

var
  RandomExtKey: Int64; // @addr $9048D4
  gSmallIntStr: array[0..255] of AnsiString;
  {$IFDEF MISC_WIN64_FAST}
  gIntStrCache: array[-16..4095] of AnsiString;
  gBoolStrTrue: AnsiString;
  gBoolStrFalse: AnsiString;
  gAsciiLowerLUT: array[0..255] of Byte;
  gAsciiUpperLUT: array[0..255] of Byte;
  gIsSingleByteCodePage: Boolean = False;
  gSpatialSyncInputs: TSpatialUnitInputExArray;
  gSpatialQueryOut: TSpatialLongIntArray;
  {$ENDIF}

{$IFDEF MISC_WIN64_FAST}
procedure MiscFreeSpatialScratch;
begin
  gSpatialSyncInputs := nil;
  gSpatialQueryOut := nil;
  InvalidateSharedSpatialGrid;
end;

procedure MiscInvalidateFastSpatialGrid;
begin
  InvalidateSharedSpatialGrid;
end;

function MiscBuildEnemyTeamMask(SourcePlayer: TXPlayer): LongWord; inline;
var
  I, EnCount, PIdx: Integer;
  EnPl: TXPlayer;
begin
  Result := 0;
  if (SourcePlayer = nil) or (SourcePlayer.FEnemies = nil) then
    Exit;
  EnCount := SourcePlayer.FEnemies.Count;
  for I := 0 to EnCount - 1 do
  begin
    EnPl := TXPlayer(SourcePlayer.FEnemies.List^[I]);
    if EnPl <> nil then
    begin
      PIdx := EnPl.GetPlayerIndex;
      if (PIdx >= 0) and (PIdx < SPATIAL_MAX_TEAMS) then
        Result := Result or (LongWord(1) shl PIdx);
    end;
  end;
end;

function MiscSyncFastSpatialGrid(SimTickStamp: Int64): TFastSpatialGrid;
var
  Proj: TXProject;
  Part: TXSpacePartition;
  PlayersList: TPersistentObjectList;
  ObjList: TPersistentObjectList;
  Pl: TXPlayer;
  Obj: TXGameObject;
  WorldW, WorldH, MinX, MinZ, CellSz, PosX, PosZ, BRad: Single;
  PosPtr: PVector4f;
  PI, OI, PlCount, ObjCount, TotalCount, NeedCap, TeamIdx, Uid: Integer;
  WorldTag: PtrUInt;
  UFlags, UKind: LongWord;
  Dst: PSpatialUnitInputEx;
begin
  Result := nil;
  if (not gPortSettings.FastPathAndSpatial) or (DMScript = nil) or
     (DMScript.FProject = nil) then
    Exit;

  Proj := DMScript.FProject;
  if (Proj.FPlayers = nil) or (Proj.FPlayers.FItems = nil) then
    Exit;

  WorldTag := PtrUInt(Proj);
  if (SimTickStamp >= 0) and IsSharedSpatialGridFresh(SimTickStamp, WorldTag) then
  begin
    Result := GetSharedSpatialGrid;
    Exit;
  end;

  Part := Proj.GetSpacePartition;
  if Part <> nil then
  begin
    WorldW := Part.FWidth;
    WorldH := Part.FHeight;
    if WorldW <= 1.0 then WorldW := 1024.0;
    if WorldH <= 1.0 then WorldH := 1024.0;
    MinX := -WorldW * 0.5;
    MinZ := -WorldH * 0.5;
    CellSz := Part.FCellWidth;
    if (CellSz < 4.0) or (CellSz > 32.0) then
      CellSz := 8.0;
  end
  else
  begin
    MinX := -512.0;
    MinZ := -512.0;
    WorldW := 1024.0;
    WorldH := 1024.0;
    CellSz := 8.0;
  end;

  PlayersList := Proj.FPlayers.FItems;
  PlCount := PlayersList.Count;
  TotalCount := 0;
  for PI := 0 to PlCount - 1 do
  begin
    Pl := TXPlayer(PlayersList.List^[PI]);
    if (Pl <> nil) and (Pl.FObjectPartition <> nil) and
       (Pl.FObjectPartition.FObjects <> nil) then
      Inc(TotalCount, Pl.FObjectPartition.FObjects.Count);
  end;

  NeedCap := TotalCount;
  if NeedCap < 256 then
    NeedCap := 256;
  if Length(gSpatialSyncInputs) < NeedCap then
    SetLength(gSpatialSyncInputs, NeedCap + (NeedCap shr 2));

  Result := AcquireSharedSpatialGrid(MinX, MinZ, WorldW, WorldH, CellSz, NeedCap);

  TotalCount := 0;
  for PI := 0 to PlCount - 1 do
  begin
    Pl := TXPlayer(PlayersList.List^[PI]);
    if (Pl = nil) or (Pl.FObjectPartition = nil) or
       (Pl.FObjectPartition.FObjects = nil) then
      Continue;
    TeamIdx := PI;
    if TeamIdx >= SPATIAL_MAX_TEAMS then
      TeamIdx := SPATIAL_MAX_TEAMS - 1;

    ObjList := Pl.FObjectPartition.FObjects;
    ObjCount := ObjList.Count;
    for OI := 0 to ObjCount - 1 do
    begin
      Obj := TXGameObject(ObjList.List^[OI]);
      if (Obj = nil) or (not Obj.FActive) then
        Continue;

      { Direct FAbsoluteMatrix^[3] read when clean avoids matrix virtuals }
      if (not (ocAbsoluteMatrix in Obj.FChanges)) and (Obj.FAbsoluteMatrix <> nil) then
      begin
        PosX := Obj.FAbsoluteMatrix^[3][0];
        PosZ := Obj.FAbsoluteMatrix^[3][2];
      end
      else
      begin
        PosPtr := Obj.AbsolutePositionAsAddress;
        PosX := PosPtr^[0];
        PosZ := PosPtr^[2];
      end;

      UFlags := UNIT_FLAG_ALIVE;
      if Obj.FVisible then
        UFlags := UFlags or UNIT_FLAG_SELECTABLE;
      if Obj.GetPlayableObject then
        UFlags := UFlags or UNIT_FLAG_ATTACKABLE;
      if Obj.FGroup <> nil then
        UFlags := UFlags or UNIT_FLAG_FORMATION;
      if Obj.FCollisionParticipation then
        UFlags := UFlags or UNIT_FLAG_MILITARY;

      UKind := SPATIAL_KIND_OTHER;
      if Obj.FGroup <> nil then
        UKind := UKind or SPATIAL_KIND_INFANTRY
      else if (not Obj.GetPlayableObject) and Obj.FCollisionParticipation then
        UKind := UKind or SPATIAL_KIND_BUILDING;

      if Obj.FSpatialData <> nil then
        BRad := TXSpaceChild(Obj.FSpatialData).FRadius
      else
        BRad := 0.0;

      Uid := Obj.FUniqueID;
      if Uid <= 0 then
        Uid := TotalCount + 1;

      if TotalCount >= Length(gSpatialSyncInputs) then
        SetLength(gSpatialSyncInputs, Length(gSpatialSyncInputs) * 2);

      Dst := @gSpatialSyncInputs[TotalCount];
      Dst^.UnitId := Uid;
      Dst^.PosX := PosX;
      Dst^.PosY := PosZ;
      Dst^.BoundRad := BRad;
      Dst^.Team := Byte(TeamIdx);
      Dst^.Reserved1 := 0;
      Dst^.Reserved2 := 0;
      Dst^.Flags := UFlags;
      Dst^.KindMask := UKind;
      Dst^.ObjPtr := Pointer(Obj);
      Inc(TotalCount);
    end;
  end;

  if TotalCount > 0 then
    Result.RebuildFromUnitsEx(@gSpatialSyncInputs[0], TotalCount)
  else
    Result.Clear;

  if SimTickStamp >= 0 then
    MarkSharedSpatialGridFresh(SimTickStamp, WorldTag);
end;

function MiscFastFindNearestEnemy(CenterX, CenterZ, MinRadius, MaxRadius: Single;
  SourcePlayer: TObject; KindMask: LongWord; ExcludeObj: TObject;
  out Res: TSpatialNearestResult): Boolean;
var
  Grid: TFastSpatialGrid;
  Filter: TSpatialQueryFilter;
  ExclId: LongInt;
begin
  Result := False;
  Res.Found := False;
  Res.SlotIndex := SPATIAL_INVALID_INDEX;
  Res.UnitId := SPATIAL_INVALID_INDEX;
  Res.ObjPtr := nil;
  if (not gPortSettings.FastPathAndSpatial) or (SourcePlayer = nil) then
    Exit;
  Grid := GetSharedSpatialGrid;
  if (Grid = nil) or (Grid.UnitCount <= 0) then
    Exit;
  Filter.TeamMask := MiscBuildEnemyTeamMask(TXPlayer(SourcePlayer));
  if Filter.TeamMask = 0 then
    Exit;
  Filter.RequiredFlags := UNIT_FLAG_ALIVE or UNIT_FLAG_ATTACKABLE;
  Filter.ExcludedFlags := UNIT_FLAG_NONE;
  if (ExcludeObj <> nil) and (TXGameObject(ExcludeObj).FUniqueID > 0) then
    ExclId := TXGameObject(ExcludeObj).FUniqueID
  else
    ExclId := SPATIAL_INVALID_INDEX;
  Filter.ExcludeUnitId := ExclId;
  Result := Grid.FindNearestKind(CenterX, CenterZ, MinRadius, MaxRadius,
    Filter, KindMask, Res);
end;

function MiscFastHasEnemyInRadius(CenterX, CenterZ, Radius: Single;
  SourcePlayer: TObject; KindMask: LongWord): Boolean;
var
  Grid: TFastSpatialGrid;
  Filter: TSpatialQueryFilter;
begin
  Result := False;
  if (not gPortSettings.FastPathAndSpatial) or (SourcePlayer = nil) then
    Exit;
  Grid := GetSharedSpatialGrid;
  if (Grid = nil) or (Grid.UnitCount <= 0) then
    Exit;
  Filter.TeamMask := MiscBuildEnemyTeamMask(TXPlayer(SourcePlayer));
  if Filter.TeamMask = 0 then
    Exit;
  Filter.RequiredFlags := UNIT_FLAG_ALIVE or UNIT_FLAG_ATTACKABLE;
  Filter.ExcludedFlags := UNIT_FLAG_NONE;
  Filter.ExcludeUnitId := SPATIAL_INVALID_INDEX;
  Result := Grid.HasAnyInRadius(CenterX, CenterZ, Radius, Filter, KindMask);
end;

function MiscFastQueryObjectsInRadius(CenterX, CenterZ, Radius: Single;
  TeamMask, RequiredFlags, ExcludedFlags, KindMask: LongWord;
  UseObjectBounds: Boolean; var OutCount: LongInt): PSpatialLongIntBuf;
var
  Grid: TFastSpatialGrid;
  Filter: TSpatialQueryFilter;
  Cap: LongInt;
begin
  OutCount := 0;
  Result := nil;
  if not gPortSettings.FastPathAndSpatial then
    Exit;
  Grid := GetSharedSpatialGrid;
  if (Grid = nil) or (Grid.UnitCount <= 0) then
    Exit;
  Cap := Grid.UnitCount;
  if Length(gSpatialQueryOut) < Cap then
    SetLength(gSpatialQueryOut, Cap + (Cap shr 2));
  Filter.TeamMask := TeamMask;
  Filter.RequiredFlags := RequiredFlags;
  Filter.ExcludedFlags := ExcludedFlags;
  Filter.ExcludeUnitId := SPATIAL_INVALID_INDEX;
  if UseObjectBounds then
    OutCount := Grid.QueryRadiusWithBounds(CenterX, CenterZ, Radius, Filter,
      KindMask, gSpatialQueryOut, Length(gSpatialQueryOut), True)
  else
    OutCount := Grid.QueryRadiusKind(CenterX, CenterZ, 0.0, Radius, Filter,
      KindMask, gSpatialQueryOut, Length(gSpatialQueryOut), True, True);
  if OutCount > 0 then
    Result := @gSpatialQueryOut[0];
end;

procedure SkipQuotedTokenSBCS(var P: PByte; QuoteByte: Byte); inline;
begin
  Inc(P);
  while P^ <> 0 do
  begin
    if P^ = QuoteByte then
    begin
      Inc(P);
      if P^ <> QuoteByte then
        Exit;
    end;
    Inc(P);
  end;
end;

function FastIsDelimiterCharExistsSBCS(const Value: AnsiString; Delim: Char): Boolean; inline;
var
  P: PByte;
  Target: Byte;
begin
  Result := False;
  if Length(Value) = 0 then
    Exit;
  P := PByte(Pointer(Value));
  Target := Byte(Delim);
  while (P^ >= 1) and (P^ <= 32) do
    Inc(P);
  while P^ <> 0 do
  begin
    if P^ = Target then
    begin
      Result := True;
      Exit;
    end;
    Inc(P);
  end;
end;

function FastGetDelimiterStringCountSBCS(const Value: AnsiString;
  Sep, Quote: Char): Integer; inline;
var
  P: PByte;
  SepByte, QuoteByte: Byte;
begin
  Result := 0;
  if Length(Value) = 0 then
    Exit;
  P := PByte(Pointer(Value));
  SepByte := Byte(Sep);
  QuoteByte := Byte(Quote);
  while (P^ >= 1) and (P^ <= 32) do
    Inc(P);
  while P^ <> 0 do
  begin
    if P^ = QuoteByte then
      SkipQuotedTokenSBCS(P, QuoteByte)
    else
    begin
      while (P^ > 32) and (P^ <> SepByte) do
        Inc(P);
    end;
    Inc(Result);
    while (P^ >= 1) and (P^ <= 32) do
      Inc(P);
    if P^ = SepByte then
    begin
      if (P + 1)^ = 0 then
        Inc(Result);
      Inc(P);
      while (P^ >= 1) and (P^ <= 32) do
        Inc(P);
    end;
  end;
end;

function FastGetDelimiterStringByIndexSBCS(const Value: AnsiString;
  Sep, Quote: Char; TargetIndex: Integer): AnsiString;
var
  P, StartP: PByte;
  PC: PChar;
  SepByte, QuoteByte: Byte;
  ItemIndex: Integer;
begin
  Result := '';
  if (TargetIndex < 0) or (Length(Value) = 0) then
    Exit;
  ItemIndex := 0;
  P := PByte(Pointer(Value));
  SepByte := Byte(Sep);
  QuoteByte := Byte(Quote);
  while (P^ >= 1) and (P^ <= 32) do
    Inc(P);
  while P^ <> 0 do
  begin
    if ItemIndex = TargetIndex then
    begin
      if P^ = QuoteByte then
      begin
        PC := PChar(P);
        Result := AnsiExtractQuotedStr(PC, Quote);
      end
      else
      begin
        StartP := P;
        while (P^ > 32) and (P^ <> SepByte) do
          Inc(P);
        SetString(Result, PChar(StartP), Integer(PtrUInt(P) - PtrUInt(StartP)));
      end;
      Exit;
    end;
    if P^ = QuoteByte then
      SkipQuotedTokenSBCS(P, QuoteByte)
    else
    begin
      while (P^ > 32) and (P^ <> SepByte) do
        Inc(P);
    end;
    Inc(ItemIndex);
    while (P^ >= 1) and (P^ <= 32) do
      Inc(P);
    if P^ = SepByte then
    begin
      if (P + 1)^ = 0 then
      begin
        if ItemIndex = TargetIndex then
          Exit;
        Inc(ItemIndex);
      end;
      Inc(P);
      while (P^ >= 1) and (P^ <= 32) do
        Inc(P);
    end;
  end;
end;
{$ENDIF}

function FastAsciiPosEx(const SubStr, Source: AnsiString; PosFrom: Integer): Integer; {$IFDEF FPC}inline;{$ENDIF}
var
  SubLen, SrcLen, MaxStart, I, J: Integer;
  PSub, PSrc: PByte;
  FirstSub, CSrc, CSub: Byte;
begin
  Result := 0;
  SubLen := Length(SubStr);
  SrcLen := Length(Source);
  if (SubLen = 0) or (SrcLen = 0) or (PosFrom < 1) then Exit;
  MaxStart := SrcLen - SubLen;
  if PosFrom - 1 > MaxStart then Exit;
  PSub := PByte(Pointer(SubStr));
  PSrc := PByte(Pointer(Source));
  {$IFDEF MISC_WIN64_FAST}
  if gPortSettings.FastPathAndSpatial then
  begin
    FirstSub := gAsciiLowerLUT[PSub^];
    if SubLen = 1 then
    begin
      for I := PosFrom - 1 to MaxStart do
        if gAsciiLowerLUT[PByteArray(PSrc)^[I]] = FirstSub then
        begin
          Result := I + 1;
          Exit;
        end;
      Exit;
    end;
    for I := PosFrom - 1 to MaxStart do
    begin
      if gAsciiLowerLUT[PByteArray(PSrc)^[I]] = FirstSub then
      begin
        J := 1;
        while J < SubLen do
        begin
          CSrc := PByteArray(PSrc)^[I + J];
          CSub := PByteArray(PSub)^[J];
          if (CSrc <> CSub) and (gAsciiLowerLUT[CSrc] <> gAsciiLowerLUT[CSub]) then
            Break;
          Inc(J);
        end;
        if J = SubLen then
        begin
          Result := I + 1;
          Exit;
        end;
      end;
    end;
    Exit;
  end;
  {$ENDIF}
  FirstSub := PSub^;
  if (FirstSub >= Ord('A')) and (FirstSub <= Ord('Z')) then Inc(FirstSub, 32);
  for I := PosFrom - 1 to MaxStart do
  begin
    CSrc := PByteArray(PSrc)^[I];
    if (CSrc >= Ord('A')) and (CSrc <= Ord('Z')) then Inc(CSrc, 32);
    if CSrc = FirstSub then
    begin
      J := 1;
      while J < SubLen do
      begin
        CSrc := PByteArray(PSrc)^[I + J];
        CSub := PByteArray(PSub)^[J];
        if CSrc <> CSub then
        begin
          if (CSrc >= Ord('A')) and (CSrc <= Ord('Z')) then Inc(CSrc, 32);
          if (CSub >= Ord('A')) and (CSub <= Ord('Z')) then Inc(CSub, 32);
          if CSrc <> CSub then Break;
        end;
        Inc(J);
      end;
      if J = SubLen then
      begin
        Result := I + 1;
        Exit;
      end;
    end;
  end;
end;

{ @routine $608238 RegisterUnit }
function RegisterUnit(ScriptUnit: TDSUnit): Boolean;
begin
  Result := False;
  ScriptUnit.CreateFunction(' function ExtractFileName(const afile: String): String', @DScriptExtractFileName);
  ScriptUnit.CreateFunction(' function ExtractFileExt(const afile: String): String', @DScriptExtractFileExt);
  ScriptUnit.CreateFunction(' function ExtractFilePath(const afile: String): String', @DScriptExtractFilePath);
  ScriptUnit.CreateFunction(' function IsFileExists(const afile: String): Boolean', @DScriptIsFileExists);
  ScriptUnit.CreateFunction(' function FileAge(const filename: String): Integer', @DScriptFileAge);
  ScriptUnit.CreateFunction(' function DateTimeNow(const format: String): String', @DScriptDateTimeNow);
  ScriptUnit.CreateFunction(' function DateTimeFormat(const format: String; const datetime: Integer): String', @DScriptDateTimeFormat);
  ScriptUnit.CreateFunction('procedure Sleep(const milisecvalue: Integer)', @DScriptSleep);
  ScriptUnit.CreateFunction('procedure SafeTrace(const msg: String)', @DScriptSafeTrace);
  ScriptUnit.CreateFunction('procedure SafeLog(const msg: String)', @DScriptSafeLog);
  ScriptUnit.CreateFunction('procedure SafeLogEx(const msg: String)', @DScriptSafeLogEx);
  ScriptUnit.CreateFunction('procedure SafeErrorLog(const msg: String)', @DScriptSafeErrorLog);
  ScriptUnit.CreateFunction('procedure SafeTimeLog(const msg: String)', @DScriptSafeTimeLog);
  ScriptUnit.CreateFunction('procedure SafeLogOpen(const msg: String)', @DScriptSafeLogOpen);
  ScriptUnit.CreateFunction('procedure SafeLogClose()', @DScriptSafeLogClose);
  ScriptUnit.CreateFunction('procedure Trace(const msg: String)', @DScriptTrace);
  ScriptUnit.CreateFunction('procedure Log(const msg: String)', @DScriptLog);
  ScriptUnit.CreateFunction('procedure LogEx(const msg: String)', @DScriptLogEx);
  ScriptUnit.CreateFunction('procedure ErrorLog(const msg: String)', @DScriptErrorLog);
  ScriptUnit.CreateFunction('procedure TimeLog(const msg: String)', @DScriptTimeLog);
  ScriptUnit.CreateFunction('procedure LogOpen(const msg: String)', @DScriptLogOpen);
  ScriptUnit.CreateFunction('procedure LogClose()', @DScriptLogClose);
  ScriptUnit.CreateFunction('procedure TimeLogReset()', @DScriptTimeLogReset);
  ScriptUnit.CreateFunction('procedure LogClear()', @DScriptLogClear);
  ScriptUnit.CreateFunction('procedure LogCreateWnd()', @DScriptLogCreateWnd);
  ScriptUnit.CreateFunction('procedure LogReleaseWnd()', @DScriptLogReleaseWnd);
  ScriptUnit.CreateFunction(' function IsLogWndCreated: Boolean', @DScriptIsLogWndCreated);
  ScriptUnit.CreateFunction('procedure LogDisabled(dis: Boolean)', @DScriptLogDisabled);
  ScriptUnit.CreateFunction(' function IsLogDisabled: Boolean', @DScriptIsLogDisabled);
  ScriptUnit.CreateFunction('procedure LogGlobalDisabled(dis: Boolean)', @DScriptLogGlobalDisabled);
  ScriptUnit.CreateFunction(' function IsLogGlobalDisabled: Boolean', @DScriptIsLogGlobalDisabled);
  ScriptUnit.CreateFunction('procedure LogVisible(vis: Boolean)', @DScriptLogVisible);
  ScriptUnit.CreateFunction(' function IsLogVisible: Boolean', @DScriptIsLogVisible);
  ScriptUnit.CreateFunction(' function IsGameObjectByHandle(gohandle: Integer): Boolean', @DScriptIsGameObjectByHandle);
  ScriptUnit.CreateFunction(' function IsGroupByHandle(grhandle: Integer): Boolean', @DScriptIsGroupByHandle);
  ScriptUnit.CreateFunction(' function IsPlayerByHandle(plhandle: Integer): Boolean', @DScriptIsPlayerByHandle);
  ScriptUnit.CreateFunction(' function IsElementByHandle(index: Integer): Boolean', @DScriptIsElementByHandle);
  ScriptUnit.CreateFunction(' function GetObjectClassNameByHandle(ahandle: Integer): String', @DScriptGetObjectClassNameByHandle);
  ScriptUnit.CreateFunction(' function SameText(const s1: String; const s2: String): Boolean', @DScriptSameText);
  ScriptUnit.CreateFunction(' function StrPos(const substr: String; const source: String): Integer', @DScriptStrPos);
  ScriptUnit.CreateFunction(' function StrPosEx(const substr: String; const source: String; posfrom: Integer): Integer', @DScriptStrPosEx);
  ScriptUnit.CreateFunction(' function StrExists(const source: String; const substr: String): Boolean', @DScriptStrExists);
  ScriptUnit.CreateFunction(' function SubStr(const source: String; aindex, acount: Integer): String', @DScriptSubStr);
  ScriptUnit.CreateFunction(' function StrReplace(const instr, whatstr, tostr: String): String', @DScriptStrReplace);
  ScriptUnit.CreateFunction(' function StrLength(const str: String): Integer', @DScriptStrLength);
  ScriptUnit.CreateFunction(' function StrToUpperCase(const str: String): String', @DScriptStrToUpperCase);
  ScriptUnit.CreateFunction(' function StrToLowerCase(const str: String): String', @DScriptStrToLowerCase);
  ScriptUnit.CreateFunction(' function StrTrim(const str: String): String', @DScriptStrTrim);
  ScriptUnit.CreateFunction(' function Chr(const val: Byte): Char', @DScriptChr);
  ScriptUnit.CreateFunction(' function Ord(const val: String): Byte', @DScriptOrd);
  ScriptUnit.CreateFunction(' function UIntToStr(const n: pointer): string', @DScriptUIntToStr);
  ScriptUnit.CreateFunction(' function Int64ToStr(const n: pointer): string', @DScriptInt64ToStr);
  ScriptUnit.CreateFunction(' function UInt64ToStr(const n: pointer): string', @DScriptUInt64ToStr);
  ScriptUnit.CreateFunction(' function IntToStr(val: Integer): String', @DScriptIntToStr);
  ScriptUnit.CreateFunction(' function BoolToStr(val: Boolean): String', @DScriptBoolToStr);
  ScriptUnit.CreateFunction(' function FloatToStr(val: Float): String', @DScriptFloatToStr);
  ScriptUnit.CreateFunction(' function StrToInt(const val: String): Integer', @DScriptStrToInt);
  ScriptUnit.CreateFunction(' function StrToBool(const val: String): Boolean', @DScriptStrToBool);
  ScriptUnit.CreateFunction(' function StrToFloat(const val: String): Float', @DScriptStrToFloat);
  ScriptUnit.CreateFunction(' function Round(const val: Float): Integer', @DScriptRound);
  ScriptUnit.CreateFunction(' function Trunc(const val: Float): Integer', @DScriptTrunc);
  ScriptUnit.CreateFunction(' function Floor(const val: Float): Integer', @DScriptFloor);
  ScriptUnit.CreateFunction(' function Ceil(const val: Float): Integer', @DScriptCeil);
  ScriptUnit.CreateFunction(' function MathCeil(const val: Float): Integer', @DScriptMathCeil);
  ScriptUnit.CreateFunction(' function Abs(const val: Float): Float', @DScriptAbs);
  ScriptUnit.CreateFunction(' function Max(const a, b: Integer): Integer', @DScriptMax);
  ScriptUnit.CreateFunction(' function Min(const a, b: Integer): Integer', @DScriptMin);
  ScriptUnit.CreateFunction(' function MaxFloat(const a, b: Float): Float', @DScriptMaxFloat);
  ScriptUnit.CreateFunction(' function MinFloat(const a, b: Float): Float', @DScriptMinFloat);
  ScriptUnit.CreateFunction('procedure Inc(var a: Integer; b: Integer)', @DScriptInc);
  ScriptUnit.CreateFunction('procedure Dec(var a: Integer; b: Integer)', @DScriptDec);
  ScriptUnit.CreateFunction(' function Lerp(const a, b, t: Float): Float', @DScriptLerp);
  ScriptUnit.CreateFunction(' function RandomExt(): Float', @DScriptRandomExt);
  ScriptUnit.CreateFunction(' function GetRandomKey: Integer', @DScriptGetRandomKey);
  ScriptUnit.CreateFunction('procedure SetRandomKey(key: Integer)', @DScriptSetRandomKey);
  ScriptUnit.CreateFunction('procedure GetRandomExtKey64(var key0: Integer; var key1: Integer)', @DScriptGetRandomExtKey64);
  ScriptUnit.CreateFunction('procedure SetRandomExtKey64(const key0, key1: Integer)', @DScriptSetRandomExtKey64);
  ScriptUnit.CreateFunction(' function Sqrt(const val: Float): Float', @DScriptSqrt);
  ScriptUnit.CreateFunction(' function Sqr(const val: Float): Float', @DScriptSqr);
  ScriptUnit.CreateFunction(' function Sin(const val: Float): Float', @DScriptSin);
  ScriptUnit.CreateFunction(' function Cos(const val: Float): Float', @DScriptCos);
  ScriptUnit.CreateFunction(' function Tan(const val: Float): Float', @DScriptTan);
  ScriptUnit.CreateFunction(' function ArcSin(const val: Float): Float', @DScriptArcSin);
  ScriptUnit.CreateFunction(' function ArcCos(const val: Float): Float', @DScriptArcCos);
  ScriptUnit.CreateFunction(' function ArcTan(const val: Float): Float', @DScriptArcTan);
  ScriptUnit.CreateFunction(' function Clamp(const val, min, max: Float): Float', @DScriptClamp);
  ScriptUnit.CreateFunction(' function ClampInt(const val, min, max: Integer): Integer', @DScriptClampInt);
  ScriptUnit.CreateFunction(' function IsInRange(const val, min, max: Float): Boolean', @DScriptIsInRange);
  ScriptUnit.CreateFunction(' function IsInRangeInt(const val, min, max: Integer): Boolean', @DScriptIsInRangeInt);
  ScriptUnit.CreateFunction(' function Pow(const base, exponent: Float): Float', @DScriptPow);
  ScriptUnit.CreateFunction(' function Ln(const val: Float): Float', @DScriptLn);
  ScriptUnit.CreateFunction(' function Exp(const val: Float): Float', @DScriptExp);
  ScriptUnit.CreateFunction(' function VectorAngle(x1, y1, z1: Float; x2, y2, z2: Float): Float', @DScriptVectorAngle);
  ScriptUnit.CreateFunction(' function VectorDot(x1, y1, z1: Float; x2, y2, z2: Float): Float', @DScriptVectorDot);
  ScriptUnit.CreateFunction('procedure VectorCross(x1, y1, z1: Float; x2, y2, z2: Float; var rx, ry, rz: Float)', @DScriptVectorCross);
  ScriptUnit.CreateFunction(' function VectorDistance(x1, y1, z1: Float; x2, y2, z2: Float): Float', @DScriptVectorDistance);
  ScriptUnit.CreateFunction(' function VectorLength(x1, y1, z1: Float): Float', @DScriptVectorLength);
  ScriptUnit.CreateFunction('procedure VectorRotateX(var x1, y1, z1: Float; angle: Float)', @DScriptVectorRotateX);
  ScriptUnit.CreateFunction('procedure VectorRotateY(var x1, y1, z1: Float; angle: Float)', @DScriptVectorRotateY);
  ScriptUnit.CreateFunction('procedure VectorRotateZ(var x1, y1, z1: Float; angle: Float)', @DScriptVectorRotateZ);
  ScriptUnit.CreateFunction('procedure VectorRotateAxis(var x, y, z: Float; axisx, axisy, axisz: Float; angle: Float)', @DScriptVectorRotateAxis);
  ScriptUnit.CreateFunction('procedure VectorNormalize(var x, y, z: Float)', @DScriptVectorNormalize);
  ScriptUnit.CreateFunction('procedure VectorReflect(var vx, vy, vz: Float; nx, ny, nz: Float)', @DScriptVectorReflect);
  ScriptUnit.CreateFunction(' function PointInSector(cx, cy: Float; sx1, sy1: Float; sx2, sy2: Float; px, py: Float): Boolean', @DScriptPointInSector);
  ScriptUnit.CreateFunction('procedure PointLineClosestPoint(const px, py, pz, lpx, ply, lpz, ldx, ldy, ldz: Float; var x, y, z: Float)', @DScriptPointLineClosestPoint);
  ScriptUnit.CreateFunction(' function GetAngleToPosition(const x, y, z, tx, ty, tz, nulldirx, nulldiry, nulldirz: Float): Float', @DScriptGetAngleToPosition);
  ScriptUnit.CreateFunction(' function Random: Float', @DScriptRandom);
  ScriptUnit.CreateFunction(' function GetBuildVersion: String', @DScriptGetBuildVersion);
  ScriptUnit.CreateFunction(' function GetMapVersion: String', @DScriptGetMapVersion);
  ScriptUnit.CreateFunction(' function GetCoreVersion: Integer', @DScriptGetCoreVersion);
  ScriptUnit.CreateFunction(' function GetMapCoreVersion: Integer', @DScriptGetMapCoreVersion);
  ScriptUnit.CreateFunction(' function GetCirclesCountAroundCircle(const insideradius, outsideradius: Float): Integer', @DScriptGetCirclesCountAroundCircle);
  ScriptUnit.CreateFunction('procedure WideStringLoadWideLocaleTableItem(argres: Integer; const skey: String)', @DScriptWideStringLoadWideLocaleTableItem);
  ScriptUnit.CreateFunction('procedure WideStringLoadStringLocaleTableItem(argres: Integer; const skey: String)', @DScriptWideStringLoadStringLocaleTableItem);
  ScriptUnit.CreateFunction('procedure WideStringLoadWideLocaleTableListItemByIndex(argres, ind: Integer; const skey: String)', @DScriptWideStringLoadWideLocaleTableListItemByIndex);
  ScriptUnit.CreateFunction('procedure WideStringLoadStringLocaleTableListItemByIndex(argres, ind: Integer; const skey: String)', @DScriptWideStringLoadStringLocaleTableListItemByIndex);
  ScriptUnit.CreateFunction('procedure WideStringLoadWideLocaleTableListItemByID(argres: Integer; const sid, skey: String)', @DScriptWideStringLoadWideLocaleTableListItemByID);
  ScriptUnit.CreateFunction('procedure WideStringLoadStringLocaleTableListItemByID(argres: Integer; const sid, skey: String)', @DScriptWideStringLoadStringLocaleTableListItemByID);
  ScriptUnit.CreateFunction('procedure WideStringLoadToString(var str: String; argres: Integer)', @DScriptWideStringLoadToString);
  ScriptUnit.CreateFunction('procedure WideStringLoadToStringCoded(var str: String; argres: Integer)', @DScriptWideStringLoadToStringCoded);
  ScriptUnit.CreateFunction('procedure WideStringAssignString(argres: Integer; const str: String)', @DScriptWideStringAssignString);
  ScriptUnit.CreateFunction('procedure WideStringAssignStringCoded(argres: Integer; const str: String)', @DScriptWideStringAssignStringCoded);
  ScriptUnit.CreateFunction('procedure WideStringAssign(argres: Integer; arg1: Integer)', @DScriptWideStringAssign);
  ScriptUnit.CreateFunction('procedure WideStringAdd(argres: Integer; arg1: Integer; arg2: Integer)', @DScriptWideStringAdd);
  ScriptUnit.CreateFunction('procedure WideStringEmpty(argres: Integer)', @DScriptWideStringEmpty);
  ScriptUnit.CreateFunction('procedure WideStringReplace(argres: Integer; argsource: Integer; argwhat: Integer; argwith: Integer)', @DScriptWideStringReplace);
  ScriptUnit.CreateFunction(' function WideStringLength(arg: Integer): Integer', @DScriptWideStringLength);
  ScriptUnit.CreateFunction(' function WideStringToString(arg, codepage: Integer): String', @DScriptWideStringToString);
  ScriptUnit.CreateFunction(' function DefaultSystemCodePage: Integer', @DScriptDefaultSystemCodePage);
  ScriptUnit.CreateFunction('procedure SetgDbgInt0(arg: Integer)', @DScriptSetgDbgInt0);
  ScriptUnit.CreateFunction(' function GetgDbgInt0: Integer', @DScriptGetgDbgInt0);
  ScriptUnit.CreateFunction('procedure SetgDbgFloat0(arg: Float)', @DScriptSetgDbgFloat0);
  ScriptUnit.CreateFunction(' function GetgDbgFloat0: Float', @DScriptGetgDbgFloat0);
  ScriptUnit.CreateFunction('procedure SetgDbgBool0(arg: Boolean)', @DScriptSetgDbgBool0);
  ScriptUnit.CreateFunction(' function GetgDbgBool0: Boolean', @DScriptGetgDbgBool0);
  ScriptUnit.CreateFunction('procedure DScriptSetgDbgString0(arg: String)', @DScriptSetgDbgString0);
  ScriptUnit.CreateFunction(' function DScriptGetgDbgString0: String', @DScriptGetgDbgString0);
  ScriptUnit.CreateFunction('procedure SetgDbgInt1(arg: Integer)', @DScriptSetgDbgInt1);
  ScriptUnit.CreateFunction(' function GetgDbgInt1: Integer', @DScriptGetgDbgInt1);
  ScriptUnit.CreateFunction('procedure SetgDbgFloat1(arg: Float)', @DScriptSetgDbgFloat1);
  ScriptUnit.CreateFunction(' function GetgDbgFloat1: Float', @DScriptGetgDbgFloat1);
  ScriptUnit.CreateFunction('procedure SetgDbgBool1(arg: Boolean)', @DScriptSetgDbgBool1);
  ScriptUnit.CreateFunction(' function GetgDbgBool1: Boolean', @DScriptGetgDbgBool1);
  ScriptUnit.CreateFunction('procedure SetgDbgString1(arg: String)', @DScriptSetgDbgString1);
  ScriptUnit.CreateFunction(' function GetgDbgString1: String', @DScriptGetgDbgString1);
  ScriptUnit.CreateFunction('procedure SetgDbgInt2(arg: Integer)', @DScriptSetgDbgInt2);
  ScriptUnit.CreateFunction(' function GetgDbgInt2: Integer', @DScriptGetgDbgInt2);
  ScriptUnit.CreateFunction('procedure SetgDbgFloat2(arg: Float)', @DScriptSetgDbgFloat2);
  ScriptUnit.CreateFunction(' function GetgDbgFloat2: Float', @DScriptGetgDbgFloat2);
  ScriptUnit.CreateFunction('procedure SetgDbgBool2(arg: Boolean)', @DScriptSetgDbgBool2);
  ScriptUnit.CreateFunction(' function GetgDbgBool2: Boolean', @DScriptGetgDbgBool2);
  ScriptUnit.CreateFunction('procedure SetgDbgString2(arg: String)', @DScriptSetgDbgString2);
  ScriptUnit.CreateFunction(' function GetgDbgString2: String', @DScriptGetgDbgString2);
  ScriptUnit.CreateFunction('procedure SetgDbgInt3(arg: Integer)', @DScriptSetgDbgInt3);
  ScriptUnit.CreateFunction(' function GetgDbgInt3: Integer', @DScriptGetgDbgInt3);
  ScriptUnit.CreateFunction('procedure SetgDbgFloat3(arg: Float)', @DScriptSetgDbgFloat3);
  ScriptUnit.CreateFunction(' function GetgDbgFloat3: Float', @DScriptGetgDbgFloat3);
  ScriptUnit.CreateFunction('procedure SetgDbgBool3(arg: Boolean)', @DScriptSetgDbgBool3);
  ScriptUnit.CreateFunction(' function GetgDbgBool3: Boolean', @DScriptGetgDbgBool3);
  ScriptUnit.CreateFunction('procedure SetgDbgString3(arg: String)', @DScriptSetgDbgString3);
  ScriptUnit.CreateFunction(' function GetgDbgString3: String', @DScriptGetgDbgString3);
  ScriptUnit.CreateFunction('procedure SetgDbgInt4(arg: Integer)', @DScriptSetgDbgInt4);
  ScriptUnit.CreateFunction(' function GetgDbgInt4: Integer', @DScriptGetgDbgInt4);
  ScriptUnit.CreateFunction('procedure SetgDbgFloat4(arg: Float)', @DScriptSetgDbgFloat4);
  ScriptUnit.CreateFunction(' function GetgDbgFloat4: Float', @DScriptGetgDbgFloat4);
  ScriptUnit.CreateFunction('procedure SetgDbgBool4(arg: Boolean)', @DScriptSetgDbgBool4);
  ScriptUnit.CreateFunction(' function GetgDbgBool4: Boolean', @DScriptGetgDbgBool4);
  ScriptUnit.CreateFunction('procedure SetgDbgString4(arg: String)', @DScriptSetgDbgString4);
  ScriptUnit.CreateFunction(' function GetgDbgString4: String', @DScriptGetgDbgString4);
  ScriptUnit.CreateFunction(' function IsDelimiterCharExists(const value: String; const delimiter: Char): Boolean', @DScriptIsDelimiterCharExists);
  ScriptUnit.CreateFunction(' function GetDelimiterStringCount(const value: String; const delimiter, quotechar: Char): Integer', @DScriptGetDelimiterStringCount);
  ScriptUnit.CreateFunction(' function GetDelimiterStringByIndex(const value: String; const delimiter, quotechar: Char; index: Integer): String', @DScriptGetDelimiterStringByIndex);
  ScriptUnit.CreateFunction('procedure OpenFileStreamForRead(const afilename: String)', @DScriptOpenFileStreamForRead);
  ScriptUnit.CreateFunction('procedure OpenFileStreamForWrite(const afilename: String)', @DScriptOpenFileStreamForWrite);
  ScriptUnit.CreateFunction('procedure CloseFileStream', @DScriptCloseFileStream);
  ScriptUnit.CreateFunction('procedure FileStreamWriteInteger(const avalue: Integer)', @DScriptFileStreamWriteInteger);
  ScriptUnit.CreateFunction(' function FileStreamReadInteger: Integer', @DScriptFileStreamReadInteger);
  ScriptUnit.CreateFunction('procedure SavePresetStatsToBMP(const amapfilename, abmpfilename: String)', @DScriptSavePresetStatsToBMP);
  ScriptUnit.CreateFunction(' function GetTriangleCircleCenter(const x1, y1, x2, y2, x3, y3: Float; var xc, yc: Float): Boolean', @DScriptGetTriangleCircleCenter);
  ScriptUnit.CreateFunction(' function GetTriangleCircleCenterTouchSides(const x1, y1, x2, y2, x3, y3: Float; var xc, yc: Float): Boolean', @DScriptGetTriangleCircleCenterTouchSides);
  ScriptUnit.CreateFunction(' function IsPointInHex(const px, py, x0, y0, x1, y1, x2, y2, x3, y3, x4, y4, x5, y5: Float): Boolean', @DScriptIsPointInHex);
  ScriptUnit.CreateFunction(' function GetTriangleArea(const x0, y0, x1, y1, x2, y2: Float): Float', @DScriptGetTriangleArea);
  ScriptUnit.CreateFunction('procedure CopyFileStream(const srcfilename, dstfilename: String)', @DScriptCopyFileStream);
  ScriptUnit.CreateFunction('procedure DeleteFileStream(const filename: String)', @DScriptDeleteFileStream);
  ScriptUnit.CreateFunction('procedure MoveFileStream(const srcfilename, dstfilename: String)', @DScriptMoveFileStream);
  ScriptUnit.CreateFunction('procedure RenameFileStream(const oldfilename, newfilename: String)', @DScriptRenameFileStream);
  ScriptUnit.CreateFunction(' function RegExprCreate(const expression: String): Integer', @DScriptRegExprCreate);
  ScriptUnit.CreateFunction('procedure RegExprFree(const reghnd: Integer)', @DScriptRegExprFree);
  ScriptUnit.CreateFunction('procedure RegExprExpression(const reghnd: Integer; const expression: String)', @DScriptRegExprExpression);
  ScriptUnit.CreateFunction(' function RegExprExec(const reghnd: Integer; const input: String): Boolean', @DScriptRegExprExec);
  ScriptUnit.CreateFunction(' function RegExprExecPos(const reghnd: Integer; const input: String; offset: Integer): Boolean', @DScriptRegExprExecPos);
  ScriptUnit.CreateFunction(' function RegExprExecNext(const reghnd: Integer): Boolean', @DScriptRegExprExecNext);
  ScriptUnit.CreateFunction(' function RegExprMatchCount(const reghnd: Integer): Integer', @DScriptRegExprMatchCount);
  ScriptUnit.CreateFunction(' function RegExprMatchPos(const reghnd, idx: Integer): Integer', @DScriptRegExprMatchPos);
  ScriptUnit.CreateFunction(' function RegExprMatchLen(const reghnd, idx: Integer): Integer', @DScriptRegExprMatchLen);
  ScriptUnit.CreateFunction(' function RegExprMatch(const reghnd, idx: Integer): String', @DScriptRegExprMatch);
  ScriptUnit.CreateFunction('procedure SetLogFileEnabled(val: Boolean)', @DScriptSetLogFileEnabled);
  ScriptUnit.CreateFunction(' function GetLogFileEnabled: Boolean', @DScriptGetLogFileEnabled);
  ScriptUnit.CreateFunction(' function GetDetectClassName(const hnd: Integer): String', @DScriptGetDetectClassName);
  ScriptUnit.CreateFunction(' function GetDetectClassInstance(const hnd: Integer): Boolean', @DScriptGetDetectClassInstance);
  ScriptUnit.CreateFunction(' function OpenFileRead(const filename: String): Integer', @DScriptOpenFileRead);
  ScriptUnit.CreateFunction(' function OpenFileWrite(const filename: String): Integer', @DScriptOpenFileWrite);
  ScriptUnit.CreateFunction('procedure CloseFile(const fs: Integer)', @DScriptCloseFile);
  ScriptUnit.CreateFunction(' function SizeFile(const fs: Integer): Integer', @DScriptSizeFile);
  ScriptUnit.CreateFunction('procedure WriteInteger(const fs: Integer; const val: Integer)', @DScriptWriteInteger);
  ScriptUnit.CreateFunction('procedure WriteFloat(const fs: Integer; const val: Float)', @DScriptWriteFloat);
  ScriptUnit.CreateFunction('procedure WriteBoolean(const fs: Integer; const val: Boolean)', @DScriptWriteBoolean);
  ScriptUnit.CreateFunction('procedure WriteString(const fs: Integer; const val: String)', @DScriptWriteString);
  ScriptUnit.CreateFunction('procedure WriteByte(const fs: Integer; const val: Byte)', @DScriptWriteByte);
  ScriptUnit.CreateFunction('procedure WriteBuffer(const fs: Integer; const val: Pointer; const size: Integer)', @DScriptWriteBuffer);
  ScriptUnit.CreateFunction('procedure ReadInteger(const fs: Integer; var val: Integer)', @DScriptReadInteger);
  ScriptUnit.CreateFunction('procedure ReadFloat(const fs: Integer; var val: Float)', @DScriptReadFloat);
  ScriptUnit.CreateFunction('procedure ReadBoolean(const fs: Integer; var val: Boolean)', @DScriptReadBoolean);
  ScriptUnit.CreateFunction('procedure ReadString(const fs: Integer; var val: String)', @DScriptReadString);
  ScriptUnit.CreateFunction('procedure ReadByte(const fs: Integer; var val: Byte)', @DScriptReadByte);
  ScriptUnit.CreateFunction('procedure ReadBuffer(const fs: Integer; var val: Pointer; const size: Integer)', @DScriptReadBuffer);
  ScriptUnit.CreateFunction('procedure SeekInteger(const fs: Integer)', @DScriptSeekInteger);
  ScriptUnit.CreateFunction('procedure SeekFloat(const fs: Integer)', @DScriptSeekFloat);
  ScriptUnit.CreateFunction('procedure SeekBoolean(const fs: Integer)', @DScriptSeekBoolean);
  ScriptUnit.CreateFunction('procedure SeekString(const fs: Integer)', @DScriptSeekString);
  ScriptUnit.CreateFunction('procedure SeekByte(const fs: Integer)', @DScriptSeekByte);
  ScriptUnit.CreateFunction('procedure SeekBuffer(const fs, size: Integer)', @DScriptSeekBuffer);
  ScriptUnit.CreateFunction(' function CreateBitmap: Integer', @DScriptCreateBitmap);
  ScriptUnit.CreateFunction(' function CreateBitmapTGA: Integer', @DScriptCreateBitmapTGA);
  ScriptUnit.CreateFunction('procedure FreeBitmap(const bitmap: Integer)', @DScriptFreeBitmap);
  ScriptUnit.CreateFunction('procedure LoadBitmap(const bitmap: Integer; const filename: String)', @DScriptLoadBitmap);
  ScriptUnit.CreateFunction('procedure SaveBitmap(const bitmap: Integer; const filename: String)', @DScriptSaveBitmap);
  ScriptUnit.CreateFunction('procedure SetBitmapSize(const bitmap, width, height: Integer)', @DScriptSetBitmapSize);
  ScriptUnit.CreateFunction('procedure GetBitmapSize(const bitmap: Integer; var width, height: Integer)', @DScriptGetBitmapSize);
  ScriptUnit.CreateFunction('procedure SetBitmapFormat(const bitmap, numbit: Integer)', @DScriptSetBitmapFormat);
  ScriptUnit.CreateFunction(' function GetBitmapFormat(const bitmap: Integer): Integer', @DScriptGetBitmapFormat);
  ScriptUnit.CreateFunction('procedure SetBitmapPixel(const bitmap, x, y: Integer; const r, g, b, a: Float)', @DScriptSetBitmapPixel);
  ScriptUnit.CreateFunction('procedure GetBitmapPixel(const bitmap, x, y: Integer; var r, g, b, a: Float)', @DScriptGetBitmapPixel);
  ScriptUnit.CreateFunction('procedure GetHardwareCPUInfo(var cpuvendor: string; var mmx, sse, sse2, sse3, sse4, htt, amdmmx, _3dnow, _3dnow2: boolean; var numlogproc, numcores, maxmhz, curmhz: integer)', @DScriptGetHardwareCPUInfo);
  ScriptUnit.CreateFunction('procedure GetHardwareRAMInfo(var totalphys, availphys, totalvirt, availvirt: integer)', @DScriptGetHardwareRAMInfo);
  ScriptUnit.CreateFunction('procedure GetWin32VideoControllerInfo(const parser: integer)', @DScriptGetWin32VideoControllerInfo);
  ScriptUnit.CreateFunction(' function GetApplicationFileName: string', @DScriptGetApplicationFileName);
  ScriptUnit.CreateFunction(' function WindowsRegistryReadString(root: integer; const key, name: string): string', @DScriptWindowsRegistryReadString);
  ScriptUnit.CreateFunction(' function IsAppInDEPExceptionList: boolean', @DScriptIsAppInDEPExceptionList);
  ScriptUnit.CreateFunction(' function GetSystemDEPPolicy: integer', @DScriptGetSystemDEPPolicy);
  ScriptUnit.CreateFunction(' function GetProcessDEPEnabled: boolean', @DScriptGetProcessDEPEnabled);
  ScriptUnit.CreateFunction(' function GetDEPExcepted: boolean', @DScriptGetDEPExcepted);
  ScriptUnit.CreateFunction(' function GetVirtualProtectFails: integer', @DScriptGetVirtualProtectFails);
  ScriptUnit.CreateFunction(' function GetProcessID(const processname: string; var processid: integer): boolean', @DScriptGetProcessID);
  ScriptUnit.CreateFunction(' function IsProcessesExist(const processes, delimiter: string; usage: integer): boolean', @DScriptIsProcessesExist);
  ScriptUnit.CreateFunction('procedure ProcessesToParserStruct(const parser: integer)', @DScriptProcessesToParserStruct);
  ScriptUnit.CreateFunction(' function GetProcessMemoryInfo: integer', @DScriptGetProcessMemoryInfo);
  ScriptUnit.CreateFunction(' function CanSupportPerMonitorDpi(autoenable: boolean): boolean', @DScriptCanSupportPerMonitorDpi);
  ScriptUnit.CreateFunction(' function CanSupportOldDpiAwareness(autoenable: boolean): boolean', @DScriptCanSupportOldDpiAwareness);
  ScriptUnit.CreateFunction(' function IsWindows81OrLater: boolean', @DScriptIsWindows81OrLater);
  ScriptUnit.CreateFunction(' function GetPrimaryMonitorDPI: integer', @DScriptGetPrimaryMonitorDPI);
  ScriptUnit.CreateFunction(' function GetWindowMonitorDPI: integer', @DScriptGetWindowMonitorDPI);
  ScriptUnit.CreateFunction(' function GetMonitorDPIFromPoint(screenx, screeny: integer): integer', @DScriptGetMonitorDPIFromPoint);
  ScriptUnit.CreateFunction(' function GetLastOSError: integer', @DScriptGetLastOSError);
  ScriptUnit.CreateFunction(' function GetOSErrorMessage(code: integer): string', @DScriptGetOSErrorMessage);
  ScriptUnit.CreateFunction(' function LoadLibrary(const libname: string): integer', @DScriptLoadLibrary);
  ScriptUnit.CreateFunction(' function FreeLibrary(handle: integer): boolean', @DScriptFreeLibrary);
  ScriptUnit.CreateFunction(' function GetProcAddress(handle: integer; const funcname: string; var addr: pointer): boolean', @DScriptGetProcAddress);
  ScriptUnit.CreateFunction(' function AddProcAddress(handle: integer; const funcname, funcargsdesc: string): boolean', @DScriptAddProcAddress);
  ScriptUnit.CreateFunction(' function CreateFunction(const funcargsdesc: string; const addr: pointer): boolean', @DScriptCreateFunction);
  ScriptUnit.CreateFunction(' function IsFunctionExists(const funcargsdesc: string): boolean', @DScriptIsFunctionExists);
  ScriptUnit.CreateFunction(' function RemoveFunction(const funcargsdesc: string): boolean', @DScriptRemoveFunction);
  ScriptUnit.CreateConstant('pi=3.14159265358979');
  ScriptUnit.CreateVariable('IntRegister0', BuiltInOrignTypeInteger, @gIntRegister0);
  ScriptUnit.CreateVariable('IntRegister1', BuiltInOrignTypeInteger, @gIntRegister1);
  ScriptUnit.CreateVariable('IntRegister2', BuiltInOrignTypeInteger, @gIntRegister2);
  ScriptUnit.CreateVariable('IntRegister3', BuiltInOrignTypeInteger, @gIntRegister3);
  ScriptUnit.CreateVariable('IntRegister4', BuiltInOrignTypeInteger, @gIntRegister4);
  ScriptUnit.CreateVariable('IntRegister5', BuiltInOrignTypeInteger, @gIntRegister5);
  ScriptUnit.CreateVariable('IntRegister6', BuiltInOrignTypeInteger, @gIntRegister6);
  ScriptUnit.CreateVariable('IntRegister7', BuiltInOrignTypeInteger, @gIntRegister7);
  ScriptUnit.CreateVariable('BoolRegister0', BuiltInOrignTypeBool, @gBoolRegister0);
  ScriptUnit.CreateVariable('BoolRegister1', BuiltInOrignTypeBool, @gBoolRegister1);
  ScriptUnit.CreateVariable('BoolRegister2', BuiltInOrignTypeBool, @gBoolRegister2);
  ScriptUnit.CreateVariable('BoolRegister3', BuiltInOrignTypeBool, @gBoolRegister3);
  ScriptUnit.CreateVariable('BoolRegister4', BuiltInOrignTypeBool, @gBoolRegister4);
  ScriptUnit.CreateVariable('BoolRegister5', BuiltInOrignTypeBool, @gBoolRegister5);
  ScriptUnit.CreateVariable('BoolRegister6', BuiltInOrignTypeBool, @gBoolRegister6);
  ScriptUnit.CreateVariable('BoolRegister7', BuiltInOrignTypeBool, @gBoolRegister7);
  ScriptUnit.CreateVariable('FloatRegister0', BuiltInOrignTypeFloat, @gFloatRegister0);
  ScriptUnit.CreateVariable('FloatRegister1', BuiltInOrignTypeFloat, @gFloatRegister1);
  ScriptUnit.CreateVariable('FloatRegister2', BuiltInOrignTypeFloat, @gFloatRegister2);
  ScriptUnit.CreateVariable('FloatRegister3', BuiltInOrignTypeFloat, @gFloatRegister3);
  ScriptUnit.CreateVariable('FloatRegister4', BuiltInOrignTypeFloat, @gFloatRegister4);
  ScriptUnit.CreateVariable('FloatRegister5', BuiltInOrignTypeFloat, @gFloatRegister5);
  ScriptUnit.CreateVariable('FloatRegister6', BuiltInOrignTypeFloat, @gFloatRegister6);
  ScriptUnit.CreateVariable('FloatRegister7', BuiltInOrignTypeFloat, @gFloatRegister7);
  ScriptUnit.CreateVariable('StringRegister0', BuiltInOrignTypeString, @gStringRegister0);
  ScriptUnit.CreateVariable('StringRegister1', BuiltInOrignTypeString, @gStringRegister1);
  ScriptUnit.CreateVariable('StringRegister2', BuiltInOrignTypeString, @gStringRegister2);
  ScriptUnit.CreateVariable('StringRegister3', BuiltInOrignTypeString, @gStringRegister3);
  ScriptUnit.CreateVariable('StringRegister4', BuiltInOrignTypeString, @gStringRegister4);
  ScriptUnit.CreateVariable('StringRegister5', BuiltInOrignTypeString, @gStringRegister5);
  ScriptUnit.CreateVariable('StringRegister6', BuiltInOrignTypeString, @gStringRegister6);
  ScriptUnit.CreateVariable('StringRegister7', BuiltInOrignTypeString, @gStringRegister7);
  ScriptUnit.CreateVariable('IntStateMachineResult', BuiltInOrignTypeInteger, @gIntStateMachineResult);
  ScriptUnit.CreateVariable('IntSafeSleepTime', BuiltInOrignTypeInteger, @gIntSafeSleepTime);
  Result := True;
end;
{ @end $608238 }

{ @routine $60D9F4 DScriptSleep }
procedure DScriptSleep(const milisecvalue: Integer); stdcall;
begin
  OSWCrossPlatform.Sleep(milisecvalue);
end;
{ @end $60D9F4 }

{ @routine $60DA04 DScriptSafeTrace }
procedure DScriptSafeTrace(const msg: AnsiString); stdcall;
begin
end;
{ @end $60DA04 }

{ @routine $60DA0C DScriptSafeLog }
procedure DScriptSafeLog(const msg: AnsiString); stdcall;
begin
  {$IFDEF UTILITY}if gLogFileEnabled then {$ENDIF}ScriptLog(msg);
  {$IFNDEF UTILITY}
  {$IFDEF FPC}if gIntSafeSleepTime > 0 then {$ENDIF}OSWCrossPlatform.Sleep(gIntSafeSleepTime);
  {$ENDIF}
end;
{ @end $60DA0C }

{ @routine $60DA58 DScriptSafeLogEx }
procedure DScriptSafeLogEx(const msg: AnsiString); stdcall;
begin
  {$IFDEF UTILITY}if gLogFileEnabled then {$ENDIF}LogEx(msg);
  {$IFNDEF UTILITY}
  {$IFDEF FPC}if gIntSafeSleepTime > 0 then {$ENDIF}OSWCrossPlatform.Sleep(gIntSafeSleepTime);
  {$ENDIF}
end;
{ @end $60DA58 }

{ @routine $60DAA4 DScriptSafeErrorLog }
procedure DScriptSafeErrorLog(const msg: AnsiString); stdcall;
begin
  {$IFDEF UTILITY}if gLogFileEnabled then {$ENDIF}ScriptErrLog(msg);
  {$IFNDEF UTILITY}
  {$IFDEF FPC}if gIntSafeSleepTime > 0 then {$ENDIF}OSWCrossPlatform.Sleep(gIntSafeSleepTime);
  {$ENDIF}
end;
{ @end $60DAA4 }

{ @routine $60DAF0 DScriptSafeTimeLog }
procedure DScriptSafeTimeLog(const msg: AnsiString); stdcall;
begin
  {$IFDEF UTILITY}if gLogFileEnabled then {$ENDIF}ScriptTimeLog(msg);
  {$IFNDEF UTILITY}
  {$IFDEF FPC}if gIntSafeSleepTime > 0 then {$ENDIF}OSWCrossPlatform.Sleep(gIntSafeSleepTime);
  {$ENDIF}
end;
{ @end $60DAF0 }

{ @routine $60DB3C DScriptSafeLogOpen }
procedure DScriptSafeLogOpen(const msg: AnsiString); stdcall;
begin
  {$IFDEF UTILITY}if gLogFileEnabled then {$ENDIF}oLog('----- ' + msg + ' -----');
  {$IFNDEF UTILITY}
  {$IFDEF FPC}if gIntSafeSleepTime > 0 then {$ENDIF}OSWCrossPlatform.Sleep(gIntSafeSleepTime);
  {$ENDIF}
end;
{ @end $60DB3C }

{ @routine $60DBC0 DScriptSafeLogClose }
procedure DScriptSafeLogClose; stdcall;
begin
  {$IFDEF UTILITY}if gLogFileEnabled then {$ENDIF}cLog;
  {$IFNDEF UTILITY}
  {$IFDEF FPC}if gIntSafeSleepTime > 0 then {$ENDIF}OSWCrossPlatform.Sleep(gIntSafeSleepTime);
  {$ENDIF}
end;
{ @end $60DBC0 }

{ @routine $60DBD0 DScriptTrace }
procedure DScriptTrace(const msg: AnsiString); stdcall;
begin
end;
{ @end $60DBD0 }

{ @routine $60DBD8 DScriptLog }
procedure DScriptLog(const msg: AnsiString); stdcall;
begin
  {$IFDEF UTILITY}if gLogFileEnabled then {$ENDIF}ScriptLog(msg);
end;
{ @end $60DBD8 }

{ @routine $60DC18 DScriptLogEx }
procedure DScriptLogEx(const msg: AnsiString); stdcall;
begin
  {$IFDEF UTILITY}if gLogFileEnabled then {$ENDIF}LogEx(msg);
end;
{ @end $60DC18 }

{ @routine $60DC58 DScriptErrorLog }
procedure DScriptErrorLog(const msg: AnsiString); stdcall;
begin
  {$IFDEF UTILITY}if gLogFileEnabled then {$ENDIF}ScriptErrLog(msg);
end;
{ @end $60DC58 }

{ @routine $60DC98 DScriptTimeLog }
procedure DScriptTimeLog(const msg: AnsiString); stdcall;
begin
  {$IFDEF UTILITY}if gLogFileEnabled then {$ENDIF}ScriptTimeLog(msg);
end;
{ @end $60DC98 }

{ @routine $60DCD8 DScriptLogOpen }
procedure DScriptLogOpen(const msg: AnsiString); stdcall;
begin
  {$IFDEF UTILITY}if gLogFileEnabled then {$ENDIF}oLog('----- ' + msg + ' -----');
end;
{ @end $60DCD8 }

{ @routine $60DD50 DScriptLogClose }
procedure DScriptLogClose; stdcall;
begin
  {$IFDEF UTILITY}if gLogFileEnabled then {$ENDIF}cLog;
end;
{ @end $60DD50 }

{ @routine $60DD58 DScriptTimeLogReset }
procedure DScriptTimeLogReset; stdcall;
begin
  {$IFDEF UTILITY}if gLogFileEnabled then {$ENDIF}ResetTLog;
end;
{ @end $60DD58 }

{ @routine $60DD60 DScriptLogClear }
procedure DScriptLogClear; stdcall;
begin
  {$IFNDEF UTILITY}
  ClearLog;
  {$ENDIF}
end;
{ @end $60DD60 }

{ @routine $60DD68 DScriptLogCreateWnd }
procedure DScriptLogCreateWnd; stdcall;
begin
  {$IFNDEF UTILITY}
  InitLogWnd(nil);
  {$ENDIF}
end;
{ @end $60DD68 }

{ @routine $60DD70 DScriptLogReleaseWnd }
procedure DScriptLogReleaseWnd; stdcall;
begin
  {$IFNDEF UTILITY}
  ReleaseLogWnd;
  {$ENDIF}
end;
{ @end $60DD70 }

{ @routine $60DD78 DScriptIsLogWndCreated }
function DScriptIsLogWndCreated: Boolean; stdcall;
begin
  {$IFDEF UTILITY}
  Result := False;
  {$ELSE}
  Result := FormDebug <> nil;
  {$ENDIF}
end;
{ @end $60DD78 }

{ @routine $60DD84 DScriptLogDisabled }
procedure DScriptLogDisabled(dis: Boolean); stdcall;
begin
  {$IFNDEF UTILITY}
  DisabledLog(dis);
  {$ENDIF}
end;
{ @end $60DD84 }

{ @routine $60DD94 DScriptIsLogDisabled }
function DScriptIsLogDisabled: Boolean; stdcall;
begin
  {$IFDEF UTILITY}
  Result := False;
  {$ELSE}
  Result := IsDisabledLog;
  {$ENDIF}
end;
{ @end $60DD94 }

{ @routine $60DD9C DScriptLogGlobalDisabled }
procedure DScriptLogGlobalDisabled(dis: Boolean); stdcall;
begin
  {$IFNDEF UTILITY}
  DisabledLogGlobal(dis);
  {$ENDIF}
end;
{ @end $60DD9C }

{ @routine $60DDAC DScriptIsLogGlobalDisabled }
function DScriptIsLogGlobalDisabled: Boolean; stdcall;
begin
  {$IFDEF UTILITY}
  Result := False;
  {$ELSE}
  Result := IsDisabledLogGlobal;
  {$ENDIF}
end;
{ @end $60DDAC }

{ @routine $60DDB4 DScriptLogVisible }
procedure DScriptLogVisible(vis: Boolean); stdcall;
begin
  {$IFNDEF UTILITY}
  if FormDebug <> nil then
    if vis then FormDebug.Show else FormDebug.Hide;
  {$ENDIF}
end;
{ @end $60DDB4 }

{ @routine $60DDE0 DScriptIsLogVisible }
function DScriptIsLogVisible: Boolean; stdcall;
begin
  {$IFDEF UTILITY}
  Result := False;
  {$ELSE}
  Result := FormDebug.Visible;
  {$ENDIF}
end;
{ @end $60DDE0 }

{ @routine $60DDEC DScriptIsGameObjectByHandle }
function DScriptIsGameObjectByHandle(gohandle: Integer): Boolean; stdcall;
begin
  {$IFDEF MISC_WIN64_FAST}
  if gPortSettings.FastPathAndSpatial then
  begin
    if gohandle <= 0 then
    begin
      Result := False;
      Exit;
    end;
    {$IFDEF CPUX86_64}
    Result := ScriptHandleToObj(TScriptHandle(gohandle), TXGameObject) <> nil;
    Exit;
    {$ENDIF}
  end;
  {$ENDIF}
  Result := DMScript.GetGameObjectByHandle(gohandle) <> nil;
end;
{ @end $60DDEC }

{ @routine $60DE08 DScriptIsGroupByHandle }
function DScriptIsGroupByHandle(grhandle: Integer): Boolean; stdcall;
begin
  {$IFDEF MISC_WIN64_FAST}
  if gPortSettings.FastPathAndSpatial then
  begin
    if (LongWord(grhandle) and LongWord($80008000)) <> LongWord($80008000) then
    begin
      Result := False;
      Exit;
    end;
  end;
  {$ENDIF}
  Result := DMScript.GetGroupByHandle(grhandle) <> nil;
end;
{ @end $60DE08 }

{ @routine $60DE24 DScriptIsPlayerByHandle }
function DScriptIsPlayerByHandle(plhandle: Integer): Boolean; stdcall;
begin
  {$IFDEF MISC_WIN64_FAST}
  if gPortSettings.FastPathAndSpatial then
  begin
    if plhandle <= 0 then
    begin
      Result := False;
      Exit;
    end;
    {$IFDEF CPUX86_64}
    Result := ScriptHandleToObj(TScriptHandle(plhandle), TXPlayer) <> nil;
    Exit;
    {$ENDIF}
  end;
  {$ENDIF}
  Result := DMScript.GetPlayerByHandle(plhandle) <> nil;
end;
{ @end $60DE24 }

{ @routine $60DE40 DScriptIsElementByHandle }
function DScriptIsElementByHandle(index: Integer): Boolean; stdcall;
var
  Control: TOSWBaseGuiControl;
begin
  Control := DMScript.GetDetectElementByHandle(index);
  Result := Control <> nil;
end;
{ @end $60DE40 }

{ @routine $60DE5C DScriptGetObjectClassNameByHandle }
function DScriptGetObjectClassNameByHandle(ahandle: Integer): AnsiString; stdcall;
{$IFDEF CPUX86_64}{$IFDEF FPC}
var
  Obj: TObject;
{$ENDIF}{$ENDIF}
begin
  {$IFDEF CPUX86_64}{$IFDEF FPC}
  Obj := ScriptHandleToObj(ahandle);
  if Obj <> nil then Result := Obj.ClassName
  else Result := '';
  {$ELSE}
  if (ahandle > 0) and (TObject(PtrInt(ahandle)) <> nil) then Result := TObject(PtrInt(ahandle)).ClassName
  else Result := '';
  {$ENDIF}{$ELSE}
  {$IFDEF LINUX}
  try
    if IsValidObjectAddr(ahandle, TObject) then Result := TObject(PtrInt(ahandle)).ClassName
    else Result := '';
  except
    Result := '';
  end;
  {$ELSE}
  if (ahandle > 0) and (TObject(PtrInt(ahandle)) <> nil) then Result := TObject(PtrInt(ahandle)).ClassName
  else Result := '';
  {$ENDIF}
  {$ENDIF}
end;
{ @end $60DE5C }

{ @routine $60DEA0 DScriptSameText }
function DScriptSameText(const s1: AnsiString; const s2: AnsiString): Boolean; stdcall;
{$IFDEF MISC_WIN64_FAST}
var
  Len, I: Integer;
  P1, P2: PByte;
  B1, B2: Byte;
{$ENDIF}
begin
  {$IFDEF MISC_WIN64_FAST}
  if gPortSettings.FastPathAndSpatial then
  begin
    if Pointer(s1) = Pointer(s2) then
    begin
      Result := True;
      Exit;
    end;
    Len := Length(s1);
    if Len <> Length(s2) then
    begin
      Result := False;
      Exit;
    end;
    P1 := PByte(Pointer(s1));
    P2 := PByte(Pointer(s2));
    for I := 0 to Len - 1 do
    begin
      B1 := PByteArray(P1)^[I];
      B2 := PByteArray(P2)^[I];
      if (B1 <> B2) and (gAsciiLowerLUT[B1] <> gAsciiLowerLUT[B2]) then
      begin
        Result := False;
        Exit;
      end;
    end;
    Result := True;
    Exit;
  end;
  {$ENDIF}
  Result := SameText(s1, s2);
end;
{ @end $60DEA0 }

{ @routine $60DEB4 DScriptStrPos }
function DScriptStrPos(const substr: AnsiString; const source: AnsiString): Integer; stdcall;
begin
  Result := FastAsciiPosEx(substr, source, 1);
end;
{ @end $60DEB4 }

{ @routine $60DF1C DScriptStrPosEx }
function DScriptStrPosEx(const substr: AnsiString; const source: AnsiString; posfrom: Integer): Integer; stdcall;
begin
  Result := FastAsciiPosEx(substr, source, posfrom);
end;
{ @end $60DF1C }

{ @routine $60DF88 DScriptStrExists }
function DScriptStrExists(const source: AnsiString; const substr: AnsiString): Boolean; stdcall;
begin
  Result := FastAsciiPosEx(substr, source, 1) > 0;
end;
{ @end $60DF88 }

{ @routine $60DFF4 DScriptSubStr }
function DScriptSubStr(const source: AnsiString; aindex, acount: Integer): AnsiString; stdcall;
begin
  Result := Copy(source, aindex, acount);
end;
{ @end $60DFF4 }

{ @routine $60E010 DScriptStrReplace }
function DScriptStrReplace(const instr: AnsiString; const whatstr: AnsiString; const tostr: AnsiString): AnsiString; stdcall;
begin
  Result := SysUtils.StringReplace(instr, whatstr, tostr, [rfReplaceAll, rfIgnoreCase]);
end;
{ @end $60E010 }

{ @routine $60E034 DScriptStrLength }
function DScriptStrLength(const str: AnsiString): Integer; stdcall;
begin
  Result := Length(str);
end;
{ @end $60E034 }

{ @routine $60E044 DScriptStrToUpperCase }
function DScriptStrToUpperCase(const str: AnsiString): AnsiString; stdcall;
{$IFDEF MISC_WIN64_FAST}
var
  Len, I: Integer;
  SrcP, DstP: PByte;
{$ENDIF}
begin
  {$IFDEF MISC_WIN64_FAST}
  if gPortSettings.FastPathAndSpatial then
  begin
    Len := Length(str);
    if Len = 0 then
    begin
      Result := '';
      Exit;
    end;
    SetLength(Result, Len);
    SrcP := PByte(Pointer(str));
    DstP := PByte(Pointer(Result));
    for I := 0 to Len - 1 do
      PByteArray(DstP)^[I] := gAsciiUpperLUT[PByteArray(SrcP)^[I]];
    Exit;
  end;
  {$ENDIF}
  Result := UpperCase(str);
end;
{ @end $60E044 }

{ @routine $60E058 DScriptStrToLowerCase }
function DScriptStrToLowerCase(const str: AnsiString): AnsiString; stdcall;
{$IFDEF MISC_WIN64_FAST}
var
  Len, I: Integer;
  SrcP, DstP: PByte;
{$ENDIF}
begin
  {$IFDEF MISC_WIN64_FAST}
  if gPortSettings.FastPathAndSpatial then
  begin
    Len := Length(str);
    if Len = 0 then
    begin
      Result := '';
      Exit;
    end;
    SetLength(Result, Len);
    SrcP := PByte(Pointer(str));
    DstP := PByte(Pointer(Result));
    for I := 0 to Len - 1 do
      PByteArray(DstP)^[I] := gAsciiLowerLUT[PByteArray(SrcP)^[I]];
    Exit;
  end;
  {$ENDIF}
  Result := LowerCase(str);
end;
{ @end $60E058 }

{ @routine $60E06C DScriptStrTrim }
function DScriptStrTrim(const str: AnsiString): AnsiString; stdcall;
begin
  Result := Trim(str);
end;
{ @end $60E06C }

{ @routine $60E080 DScriptChr }
function DScriptChr(const val: Byte): Char; stdcall;
begin
  Result := Char(val);
end;
{ @end $60E080 }

{ @routine $60E08C DScriptOrd }
function DScriptOrd(const val: AnsiString): Byte; stdcall;
begin
  if Length(val) > 0 then
    Result := Ord(val[1])
  else
    Result := 0;
end;
{ @end $60E08C }

{ @routine $60E0AC DScriptUIntToStr }
function DScriptUIntToStr(const n: Pointer): AnsiString; stdcall;
begin
  Str(PCardinal(n)^, Result);
end;
{ @end $60E0AC }

{ @routine $60E0E0 DScriptInt64ToStr }
function DScriptInt64ToStr(const n: Pointer): AnsiString; stdcall;
begin
  Str(PInt64(n)^, Result);
end;
{ @end $60E0E0 }

{ @routine $60E110 DScriptUInt64ToStr }
function DScriptUInt64ToStr(const n: Pointer): AnsiString; stdcall;
type
  PUInt64 = ^UInt64;
begin
  Str(PUInt64(n)^, Result);
end;
{ @end $60E110 }

{ @routine $60E140 DScriptIntToStr }
function DScriptIntToStr(val: Integer): AnsiString; stdcall;
begin
  {$IFDEF MISC_WIN64_FAST}
  if gPortSettings.FastPathAndSpatial and (val >= -16) and (val <= 4095) then
  begin
    Result := gIntStrCache[val];
    Exit;
  end;
  {$ENDIF}
  if Cardinal(val) <= 255 then
    Result := gSmallIntStr[val]
  else
    Result := IntToStr(val);
end;
{ @end $60E140 }

{ @routine $60E154 DScriptBoolToStr }
function DScriptBoolToStr(val: Boolean): AnsiString; stdcall;
begin
  {$IFDEF MISC_WIN64_FAST}
  if gPortSettings.FastPathAndSpatial then
  begin
    if val then
      Result := gBoolStrTrue
    else
      Result := gBoolStrFalse;
    Exit;
  end;
  {$ENDIF}
  Result := BoolToStr(val, True);
end;
{ @end $60E154 }

{ @routine $60E168 DScriptFloatToStr }
function DScriptFloatToStr(val: Single): AnsiString; stdcall;
begin
  Result := FloatToStrDot(val);
end;
{ @end $60E168 }

{ @routine $60E184 DScriptStrToInt }
function DScriptStrToInt(const val: AnsiString): Integer; stdcall;
{$IFDEF MISC_WIN64_FAST}
var
  Len, I, StartIdx, Acc: Integer;
  P: PByte;
  Neg: Boolean;
  Ch: Byte;
{$ENDIF}
begin
  {$IFDEF MISC_WIN64_FAST}
  if gPortSettings.FastPathAndSpatial then
  begin
    Len := Length(val);
    if (Len > 0) and (Len <= 10) then
    begin
      P := PByte(Pointer(val));
      Neg := P^ = Ord('-');
      if Neg then
        StartIdx := 1
      else
        StartIdx := 0;
      if (Len > StartIdx) and ((Len - StartIdx) <= 9) then
      begin
        Acc := 0;
        I := StartIdx;
        while I < Len do
        begin
          Ch := PByteArray(P)^[I];
          if (Ch < Ord('0')) or (Ch > Ord('9')) then
            Break;
          Acc := Acc * 10 + Integer(Ch - Ord('0'));
          Inc(I);
        end;
        if I = Len then
        begin
          if Neg then
            Result := -Acc
          else
            Result := Acc;
          Exit;
        end;
      end;
    end;
  end;
  {$ENDIF}
  Result := StrToIntDef(val, 0);
end;
{ @end $60E184 }

{ @routine $60E198 DScriptStrToBool }
function DScriptStrToBool(const val: AnsiString): Boolean; stdcall;
begin
  Result := StrToBoolDef(val, False);
end;
{ @end $60E198 }

{ @routine $60E1AC DScriptStrToFloat }
function DScriptStrToFloat(const val: AnsiString): Single; stdcall;
begin
  Result := OSWUtils.StrToFloatDef(val, 0);
end;
{ @end $60E1AC }

{ @routine $60E1CC DScriptRound }
function DScriptRound(const val: Single): Integer; stdcall;
begin
  {$IFDEF CPUX86_64}
  Result := System.Round(val);
  {$ELSE}
  Result := OSWGeometry.Round(val);
  {$ENDIF}
end;
{ @end $60E1CC }

{ @routine $60E1DC DScriptTrunc }
function DScriptTrunc(const val: Single): Integer; stdcall;
begin
  {$IFDEF CPUX86_64}
  Result := System.Trunc(val);
  {$ELSE}
  Result := OSWGeometry.Trunc(val);
  {$ENDIF}
end;
{ @end $60E1DC }

{ @routine $60E1EC DScriptFloor }
function DScriptFloor(const val: Single): Integer; stdcall;
begin
  {$IFDEF CPUX86_64}
  Result := System.Trunc(val);
  if val < Result then Dec(Result);
  {$ELSE}
  Result := OSWGeometry.Floor(val);
  {$ENDIF}
end;
{ @end $60E1EC }

{ @routine $60E1FC DScriptCeil }
function DScriptCeil(const val: Single): Integer; stdcall;
begin
  {$IFDEF CPUX86_64}
  Result := System.Trunc(val);
  if val > Result then Inc(Result);
  {$ELSE}
  Result := OSWGeometry.Ceil(val);
  {$ENDIF}
end;
{ @end $60E1FC }

{ @routine $60E20C DScriptMathCeil }
function DScriptMathCeil(const val: Single): Integer; stdcall;
begin
  Result := Math.Ceil(val);
end;
{ @end $60E20C }

{ @routine $60E224 DScriptAbs }
function DScriptAbs(const val: Single): Single; stdcall;
begin
  Result := Abs(val);
end;
{ @end $60E224 }

{ @routine $60E23C DScriptMax }
function DScriptMax(const a, b: Integer): Integer; stdcall;
begin
  if a > b then
    Result := a
  else
    Result := b;
end;
{ @end $60E23C }

{ @routine $60E250 DScriptMin }
function DScriptMin(const a, b: Integer): Integer; stdcall;
begin
  if a < b then
    Result := a
  else
    Result := b;
end;
{ @end $60E250 }

{ @routine $60E264 DScriptMaxFloat }
function DScriptMaxFloat(const a, b: Single): Single; stdcall;
begin
  if a > b then
    Result := a
  else
    Result := b;
end;
{ @end $60E264 }

{ @routine $60E28C DScriptMinFloat }
function DScriptMinFloat(const a, b: Single): Single; stdcall;
begin
  if a < b then
    Result := a
  else
    Result := b;
end;
{ @end $60E28C }

{ @routine $60E2B4 DScriptInc }
procedure DScriptInc(var a: Integer; b: Integer); stdcall;
begin
  a := a + b;
end;
{ @end $60E2B4 }

{ @routine $60E2C4 DScriptDec }
procedure DScriptDec(var a: Integer; b: Integer); stdcall;
begin
  a := a - b;
end;
{ @end $60E2C4 }

{ @routine $60E2D4 DScriptLerp }
function DScriptLerp(const a, b, t: Single): Single; stdcall;
begin
  Result := (b - a) * t + a;
end;
{ @end $60E2D4 }

{ @routine $60E2F4 DScriptSqrt }
function DScriptSqrt(const val: Single): Single; stdcall;
begin
  Result := Sqrt(val);
end;
{ @end $60E2F4 }

{ @routine $60E30C DScriptSqr }
function DScriptSqr(const val: Single): Single; stdcall;
begin
  Result := (val * val);
end;
{ @end $60E30C }

{ @routine $60E324 DScriptSin }
function DScriptSin(const val: Single): Single; stdcall;
begin
  Result := Sin(val);
end;
{ @end $60E324 }

{ @routine $60E33C DScriptCos }
function DScriptCos(const val: Single): Single; stdcall;
begin
  Result := Cos(val);
end;
{ @end $60E33C }

{ @routine $60E354 DScriptTan }
function DScriptTan(const val: Single): Single; stdcall;
begin
  Result := OSWGeometry.Tan(val);
end;
{ @end $60E354 }

{ @routine $60E36C DScriptArcSin }
function DScriptArcSin(const val: Single): Single; stdcall;
begin
  Result := OSWGeometry.ArcSin(val);
end;
{ @end $60E36C }

{ @routine $60E384 DScriptArcCos }
function DScriptArcCos(const val: Single): Single; stdcall;
begin
  Result := OSWGeometry.ArcCos(val);
end;
{ @end $60E384 }

{ @routine $60E39C DScriptArcTan }
function DScriptArcTan(const val: Single): Single; stdcall;
begin
  Result := ArcTan(val);
end;
{ @end $60E39C }

{ @routine $60E3B4 DScriptClamp }
function DScriptClamp(const val, min, max: Single): Single; stdcall;
begin
  if val < min then Result := min
  else if val > max then Result := max
  else Result := val;
end;
{ @end $60E3B4 }

{ @routine $60E3D4 DScriptClampInt }
function DScriptClampInt(const val, min, max: Integer): Integer; stdcall;
begin
  if val < min then Result := min
  else if val > max then Result := max
  else Result := val;
end;
{ @end $60E3D4 }

{ @routine $60E3EC DScriptIsInRange }
function DScriptIsInRange(const val, min, max: Single): Boolean; stdcall;
begin
  Result := (val >= min) and (val <= max);
end;
{ @end $60E3EC }

{ @routine $60E410 DScriptIsInRangeInt }
function DScriptIsInRangeInt(const val, min, max: Integer): Boolean; stdcall;
begin
  Result := (val >= min) and (val <= max);
end;
{ @end $60E410 }

{ @routine $60E42C DScriptPow }
function DScriptPow(const base, exponent: Single): Single; stdcall;
begin
  Result := OSWGeometry.Power(base, exponent);
end;
{ @end $60E42C }

{ @routine $60E448 DScriptLn }
function DScriptLn(const val: Single): Single; stdcall;
begin
  Result := Ln(val);
end;
{ @end $60E448 }

{ @routine $60E464 DScriptExp }
function DScriptExp(const val: Single): Single; stdcall;
begin
  Result := Exp(val);
end;
{ @end $60E464 }

{ @routine $60E47C DScriptRandom }
function DScriptRandom: Single; stdcall;
begin
  Result := Random;
end;
{ @end $60E47C }

{ @routine $60E48C DScriptVectorAngle }
function DScriptVectorAngle(x1: Single; y1: Single; z1: Single; x2: Single; y2: Single; z2: Single): Single; stdcall;
var
  A: TVector3f;
  B: TVector3f;
  {$IFDEF MISC_WIN64_FAST}
  AX, AY, AZ, BX, BY, BZ: Double;
  CosVal: Single;
  {$ENDIF}
begin
  {$IFDEF MISC_WIN64_FAST}
  if gPortSettings.FastPathAndSpatial then
  begin
    AX := x1; AY := y1; AZ := z1;
    BX := x2; BY := y2; BZ := z2;
    CosVal := (AX * BX + AY * BY + AZ * BZ) /
      System.Sqrt((AX * AX + AY * AY + AZ * AZ) *
                  (BX * BX + BY * BY + BZ * BZ));
    Result := RadToDeg(ArcCos(CosVal));
    Exit;
  end;
  {$ENDIF}
  A := AffineVectorMake(x1, y1, z1);
  B := AffineVectorMake(x2, y2, z2);
  Result := RadToDeg(ArcCos(VectorAngleCosine(A, B)));
end;
{ @end $60E48C }

{ @routine $60E4E4 DScriptVectorDot }
function DScriptVectorDot(x1: Single; y1: Single; z1: Single; x2: Single; y2: Single; z2: Single): Single; stdcall;
var
  A: TVector3f;
  B: TVector3f;
begin
  {$IFDEF MISC_WIN64_FAST}
  if gPortSettings.FastPathAndSpatial then
  begin
    Result := x1 * x2 + y1 * y2 + z1 * z2;
    Exit;
  end;
  {$ENDIF}
  A := AffineVectorMake(x1, y1, z1);
  B := AffineVectorMake(x2, y2, z2);
  Result := VectorDotProduct(A, B);
end;
{ @end $60E4E4 }

{ @routine $60E524 DScriptVectorCross }
procedure DScriptVectorCross(x1: Single; y1: Single; z1: Single; x2: Single; y2: Single; z2: Single; var rx: Single; var ry: Single; var rz: Single); stdcall;
var
  A, B, Cross: TAffineVector;
begin
  {$IFDEF MISC_WIN64_FAST}
  if gPortSettings.FastPathAndSpatial then
  begin
    rx := y1 * z2 - z1 * y2;
    ry := z1 * x2 - x1 * z2;
    rz := x1 * y2 - y1 * x2;
    Exit;
  end;
  {$ENDIF}
  A := AffineVectorMake(x1, y1, z1);
  B := AffineVectorMake(x2, y2, z2);
  Cross := VectorCrossProduct(A, B);
  rx := Cross[0];
  ry := Cross[1];
  rz := Cross[2];
end;
{ @end $60E524 }

{ @routine $60E578 DScriptVectorDistance }
function DScriptVectorDistance(x1: Single; y1: Single; z1: Single; x2: Single; y2: Single; z2: Single): Single; stdcall;
var
  A: TAffineVector;
  B: TAffineVector;
  {$IFDEF MISC_WIN64_FAST}
  DX, DY, DZ: Single;
  {$ENDIF}
begin
  {$IFDEF MISC_WIN64_FAST}
  if gPortSettings.FastPathAndSpatial then
  begin
    DX := x1 - x2;
    DY := y1 - y2;
    DZ := z1 - z2;
    Result := System.Sqrt(DX * DX + DY * DY + DZ * DZ);
    Exit;
  end;
  {$ENDIF}
  A := AffineVectorMake(x1, y1, z1);
  B := AffineVectorMake(x2, y2, z2);
  Result := VectorDistance(A, B);
end;
{ @end $60E578 }

{ @routine $60E5B8 DScriptVectorLength }
function DScriptVectorLength(x1, y1, z1: Single): Single; stdcall;
begin
  {$IFDEF MISC_WIN64_FAST}
  if gPortSettings.FastPathAndSpatial then
  begin
    Result := System.Sqrt(x1 * x1 + y1 * y1 + z1 * z1);
    Exit;
  end;
  {$ENDIF}
  Result := OSWGeometry.VectorLength(x1, y1, z1);
end;
{ @end $60E5B8 }

{ @routine $60E5D8 DScriptVectorRotateX }
procedure DScriptVectorRotateX(var x1, y1, z1: Single; angle: Single); stdcall;
var
  V: TAffineVector;
  {$IFDEF MISC_WIN64_FAST}
  S, C, VY, VZ: Single;
  {$ENDIF}
begin
  if angle = 0 then Exit;
  {$IFDEF MISC_WIN64_FAST}
  if gPortSettings.FastPathAndSpatial then
  begin
    OSWGeometry.SinCos(OSWGeometry.DegToRad(angle), S, C);
    VY := y1;
    VZ := z1;
    y1 := C * VY + S * VZ;
    z1 := C * VZ - S * VY;
    Exit;
  end;
  {$ENDIF}
  V := AffineVectorMake(x1, y1, z1);
  V := VectorRotateAroundX(V, OSWGeometry.DegToRad(angle));
  x1 := V[0];
  y1 := V[1];
  z1 := V[2];
end;
{ @end $60E5D8 }

{ @routine $60E63C DScriptVectorRotateY }
procedure DScriptVectorRotateY(var x1, y1, z1: Single; angle: Single); stdcall;
var
  V: TAffineVector;
  {$IFDEF MISC_WIN64_FAST}
  S, C, VX, VZ: Single;
  {$ENDIF}
begin
  if angle = 0 then Exit;
  {$IFDEF MISC_WIN64_FAST}
  if gPortSettings.FastPathAndSpatial then
  begin
    OSWGeometry.SinCos(OSWGeometry.DegToRad(angle), S, C);
    VX := x1;
    VZ := z1;
    x1 := C * VX + S * VZ;
    z1 := C * VZ - S * VX;
    Exit;
  end;
  {$ENDIF}
  V := AffineVectorMake(x1, y1, z1);
  V := VectorRotateAroundY(V, OSWGeometry.DegToRad(angle));
  x1 := V[0];
  y1 := V[1];
  z1 := V[2];
end;
{ @end $60E63C }

{ @routine $60E6A0 DScriptVectorRotateZ }
procedure DScriptVectorRotateZ(var x1, y1, z1: Single; angle: Single); stdcall;
var
  V: TAffineVector;
  {$IFDEF MISC_WIN64_FAST}
  S, C, VX, VY: Single;
  {$ENDIF}
begin
  if angle = 0 then Exit;
  {$IFDEF MISC_WIN64_FAST}
  if gPortSettings.FastPathAndSpatial then
  begin
    OSWGeometry.SinCos(OSWGeometry.DegToRad(angle), S, C);
    VX := x1;
    VY := y1;
    x1 := C * VX + S * VY;
    y1 := C * VY - S * VX;
    Exit;
  end;
  {$ENDIF}
  V := AffineVectorMake(x1, y1, z1);
  V := VectorRotateAroundZ(V, OSWGeometry.DegToRad(angle));
  x1 := V[0];
  y1 := V[1];
  z1 := V[2];
end;
{ @end $60E6A0 }

{ @routine $60E704 DScriptVectorRotateAxis }
procedure DScriptVectorRotateAxis(var x: Single; var y: Single; var z: Single; axisx: Single; axisy: Single; axisz: Single; angle: Single); stdcall;
var
  Position, Axis: TAffineVector;
begin
  Position := AffineVectorMake(x, y, z);
  Axis := AffineVectorMake(axisx, axisy, axisz);
  Position := VectorRotate(Position, Axis, DegToRad(angle));
  x := Position[0];
  y := Position[1];
  z := Position[2];
end;
{ @end $60E704 }

{ @routine $60E77C DScriptVectorNormalize }
procedure DScriptVectorNormalize(var x: Single; var y: Single; var z: Single); stdcall;
var
  {$IFDEF CPUX86_64}
  Norm, InvLen: Single;
  {$ELSE}
  V: TAffineVector;
  {$ENDIF}
begin
  {$IFDEF CPUX86_64}
  Norm := x * x + y * y + z * z;
  if Norm > 0.000001 then
  begin
    InvLen := 1.0 / System.Sqrt(Norm);
    x := x * InvLen;
    y := y * InvLen;
    z := z * InvLen;
  end;
  {$ELSE}
  V[0] := x;
  V[1] := y;
  V[2] := z;
  if VectorNorm(V) > 0.000001 then V := VectorNormalize(V);
  x := V[0];
  y := V[1];
  z := V[2];
  {$ENDIF}
end;
{ @end $60E77C }

{ @routine $60E7F4 DScriptVectorReflect }
procedure DScriptVectorReflect(var vx: Single; var vy: Single; var vz: Single; nx: Single; ny: Single; nz: Single); stdcall;
var
  Reflected: TAffineVector;
  {$IFDEF MISC_WIN64_FAST}
  Scale: Single;
  {$ENDIF}
begin
  {$IFDEF MISC_WIN64_FAST}
  if gPortSettings.FastPathAndSpatial then
  begin
    Scale := -2.0 * (vx * nx + vy * ny + vz * nz);
    vx := vx + Scale * nx;
    vy := vy + Scale * ny;
    vz := vz + Scale * nz;
    Exit;
  end;
  {$ENDIF}
  Reflected := VectorReflect(AffineVectorMake(vx, vy, vz), AffineVectorMake(nx, ny, nz));
  vx := Reflected[0];
  vy := Reflected[1];
  vz := Reflected[2];
end;
{ @end $60E7F4 }

{ @routine $60E850 DScriptPointInSector }
function DScriptPointInSector(cx, cy: Single; sx1, sy1: Single; sx2, sy2: Single; px, py: Single): Boolean; stdcall;
begin
  px := px - cx;
  py := py - cy;
  Result := (((sy1 - cy) * px + (cx - sx1) * py) < 0) and
    (((sy2 - cy) * px + (cx - sx2) * py) > 0);
end;
{ @end $60E850 }

{ @routine $60E8B4 DScriptPointLineClosestPoint }
procedure DScriptPointLineClosestPoint(const px, py, pz, lpx, ply, lpz, ldx, ldy, ldz: Single; var x, y, z: Single); stdcall;
var
  ClosestPoint: TAffineVector;
  {$IFDEF MISC_WIN64_FAST}
  C1S, C2S, TS: Single;
  C1, C2, TVal: Double;
  {$ENDIF}
begin
  {$IFDEF MISC_WIN64_FAST}
  if gPortSettings.FastPathAndSpatial then
  begin
    C1S := (px - lpx) * ldx + (py - ply) * ldy + (pz - lpz) * ldz;
    C2S := ldx * ldx + ldy * ldy + ldz * ldz;
    C1 := C1S;
    C2 := C2S;
    if C2 = 0.0 then
    begin
      x := lpx;
      y := ply;
      z := lpz;
    end
    else
    begin
      TVal := C1 / C2;
      TS := TVal;
      x := lpx + ldx * TS;
      y := ply + ldy * TS;
      z := lpz + ldz * TS;
    end;
    Exit;
  end;
  {$ENDIF}
  ClosestPoint := PointLineClosestPoint(AffineVectorMake(px, py, pz),
    AffineVectorMake(lpx, ply, lpz), AffineVectorMake(ldx, ldy, ldz));
  x := ClosestPoint[0];
  y := ClosestPoint[1];
  z := ClosestPoint[2];
end;
{ @end $60E8B4 }

{ @routine $60E924 DScriptGetAngleToPosition }
function DScriptGetAngleToPosition(const x: Single; const y: Single; const z: Single; const tx: Single; const ty: Single; const tz: Single; const nulldirx: Single; const nulldiry: Single; const nulldirz: Single): Single; stdcall;
var
  Origin, Target, Direction, Reference: TAffineVector;
  {$IFDEF MISC_WIN64_FAST}
  DXS, DYS, DZS, CosVal: Single;
  DX, DY, DZ, RX, RY, RZ, DirLenSq, RefLenSq, Prod: Double;
  {$ENDIF}
begin
  {$IFDEF MISC_WIN64_FAST}
  { Single-Sqrt collapse skips intermediate Single normalization rounding (~1 ULP);
    strictly gated by not gSimDecoupleBlocked so MP/replays remain bit-exact. }
  if gPortSettings.FastPathAndSpatial and (not gSimDecoupleBlocked) then
  begin
    DXS := tx - x;
    DYS := ty - y;
    DZS := tz - z;
    DX := DXS;
    DY := DYS;
    DZ := DZS;
    RX := nulldirx;
    RY := nulldiry;
    RZ := nulldirz;
    DirLenSq := DX * DX + DY * DY + DZ * DZ;
    RefLenSq := RX * RX + RY * RY + RZ * RZ;
    Prod := RefLenSq * DirLenSq;
    if Prod > 0.0 then
    begin
      CosVal := (RX * DX + RY * DY + RZ * DZ) / System.Sqrt(Prod);
      if CosVal > 1.0 then CosVal := 1.0
      else if CosVal < -1.0 then CosVal := -1.0;
      Result := ArcCos(CosVal);
      if (RZ * DX - RX * DZ) < 0.0 then
        Result := 2 * Pi - Result;
      Result := RadToDeg(Result);
      Exit;
    end;
  end;
  {$ENDIF}
  Reference := AffineVectorMake(nulldirx, nulldiry, nulldirz);
  Origin := AffineVectorMake(x, y, z);
  Target := AffineVectorMake(tx, ty, tz);
  Direction := VectorSubtract(Target, Origin);
  Direction := VectorNormalize(Direction);
  Result := ArcCos(VectorAngleCosine(Reference, Direction));
  if VectorCrossProduct(Reference, Direction)[1] < 0 then Result := 2 * Pi - Result;
  Result := RadToDeg(Result);
end;
{ @end $60E924 }

{ @routine $60E9F4 DScriptExtractFileName }
function DScriptExtractFileName(const afile: AnsiString): AnsiString; stdcall;
var
  I: Integer;
begin
  Result := XMisc.ExtractFileName(afile);
  for I := Length(Result) downto 1 do
    if Result[I] in ['/', ':', '\'] then Break
    else if Result[I] = '.' then
    begin
      Delete(Result, I, Length(Result));
      Exit;
    end;
end;
{ @end $60E9F4 }

{ @routine $60EA50 DScriptExtractFileExt }
function DScriptExtractFileExt(const afile: AnsiString): AnsiString; stdcall;
begin
  Result := ExtractFileExt(afile);
end;
{ @end $60EA50 }

{ @routine $60EA64 DScriptExtractFilePath }
function DScriptExtractFilePath(const afile: AnsiString): AnsiString; stdcall;
begin
  Result := ExtractFilePath(afile);
end;
{ @end $60EA64 }

{ @routine $60EA78 DScriptIsFileExists }
function DScriptIsFileExists(const afile: AnsiString): Boolean; stdcall;
begin
  Result := FileStreamExists(afile);
end;
{ @end $60EA78 }

{ @routine $60EA88 DScriptFileAge }
function DScriptFileAge(const filename: AnsiString): Integer; stdcall;
begin
  {$IFDEF FPC}{$IFNDEF LINUX}
  Result := FileAge(OSWPathToSystemEncoding(filename));
  {$ELSE}
  Result := FileAge(filename);
  {$ENDIF}{$ELSE}
  Result := FileAge(filename);
  {$ENDIF}
end;
{ @end $60EA88 }

{ @routine $60EA98 DScriptDateTimeNow }
function DScriptDateTimeNow(const format: AnsiString): AnsiString; stdcall;
begin
  Result := FormatDateTime(format, Now);
end;
{ @end $60EA98 }

{ @routine $60EAB8 DScriptDateTimeFormat }
function DScriptDateTimeFormat(const format: AnsiString; const datetime: Integer): AnsiString; stdcall;
begin
  Result := FormatDateTime(format, FileDateToDateTime(datetime));
end;
{ @end $60EAB8 }

{ @routine $60EADC DScriptGetBuildVersion }
function DScriptGetBuildVersion: AnsiString; stdcall;
begin
  Result := DMScript.FProject.FBuildVersion;
end;
{ @end $60EADC }

{ @routine $60EAFC DScriptGetMapVersion }
function DScriptGetMapVersion: AnsiString; stdcall;
begin
  Result := DMScript.FProject.FVersion;
end;
{ @end $60EAFC }

{ @routine $60EB1C DScriptGetCoreVersion }
function DScriptGetCoreVersion: Integer; stdcall;
begin
  Result := 1;
end;
{ @end $60EB1C }

{ @routine $60EB24 DScriptGetMapCoreVersion }
function DScriptGetMapCoreVersion: Integer; stdcall;
begin
  Result := DMScript.FProject.FCoreVersion;
end;
{ @end $60EB24 }

{ @routine $60EB34 DScriptGetCirclesCountAroundCircle }
function DScriptGetCirclesCountAroundCircle(const insideradius, outsideradius: Single): Integer; stdcall;
begin
  Result := GetCirclesCountAroundCircle(insideradius, outsideradius);
end;
{ @end $60EB34 }

{ @routine $60EB48 DScriptWideStringLoadWideLocaleTableItem }
procedure DScriptWideStringLoadWideLocaleTableItem(argres: Integer; const skey: AnsiString); stdcall;
begin
  argres := ClampValue(argres, 0, 255);
  gWideStrings[argres] := DMScript.FProject.Resources.FWideTable.GetValueByKey(skey);
end;
{ @end $60EB48 }

{ @routine $60EBC0 DScriptWideStringLoadStringLocaleTableItem }
procedure DScriptWideStringLoadStringLocaleTableItem(argres: Integer; const skey: AnsiString); stdcall;
begin
  argres := ClampValue(argres, 0, 255);
  gWideStrings[argres] := DMScript.FProject.Resources.FLocaleTable.GetValueByKey(skey);
end;
{ @end $60EBC0 }

{ @routine $60EC38 DScriptWideStringLoadWideLocaleTableListItemByIndex }
procedure DScriptWideStringLoadWideLocaleTableListItemByIndex(argres, ind: Integer; const skey: AnsiString); stdcall;
begin
  argres := ClampValue(argres, 0, 255);
  gWideStrings[argres] := DMScript.FProject.Resources.FWideTableList.GetValues(ind, skey);
end;
{ @end $60EC38 }

{ @routine $60ECB4 DScriptWideStringLoadStringLocaleTableListItemByIndex }
procedure DScriptWideStringLoadStringLocaleTableListItemByIndex(argres, ind: Integer; const skey: AnsiString); stdcall;
begin
  argres := ClampValue(argres, 0, 255);
  gWideStrings[argres] := TXLocaleTableList(DMScript.FProject.Resources.FLocaleTableList).GetValues(ind, skey, False);
end;
{ @end $60ECB4 }

{ @routine $60ED30 DScriptWideStringLoadWideLocaleTableListItemByID }
procedure DScriptWideStringLoadWideLocaleTableListItemByID(argres: Integer; const sid, skey: AnsiString); stdcall;
begin
  argres := ClampValue(argres, 0, 255);
  gWideStrings[argres] := DMScript.FProject.Resources.FWideTableList.GetValues(sid, skey);
end;
{ @end $60ED30 }

{ @routine $60EDAC DScriptWideStringLoadStringLocaleTableListItemByID }
procedure DScriptWideStringLoadStringLocaleTableListItemByID(argres: Integer; const sid, skey: AnsiString); stdcall;
begin
  argres := ClampValue(argres, 0, 255);
  gWideStrings[argres] := TXLocaleTableList(DMScript.FProject.Resources.FLocaleTableList).GetValues(sid, skey, False);
end;
{ @end $60EDAC }

{ @routine $60EE28 DScriptWideStringLoadToString }
procedure DScriptWideStringLoadToString(var str: AnsiString; argres: Integer); stdcall;
begin
  argres := ClampValue(argres, 0, 255);
  str := gWideStrings[argres];
end;
{ @end $60EE28 }

{ @routine $60EE54 DScriptWideStringLoadToStringCoded }
procedure DScriptWideStringLoadToStringCoded(var str: AnsiString; argres: Integer); stdcall;
const
  HexDigits: array[0..15] of AnsiChar = '0123456789ABCDEF';
var
  Index, Len, Code: Integer;
  WS: WideString;
begin
  argres := ClampValue(argres, 0, 255);
  WS := gWideStrings[argres];
  Len := Length(WS);
  SetLength(str, Len * 4);
  for Index := 1 to Len do
  begin
    Code := Ord(WS[Index]);
    str[(Index - 1) * 4 + 1] := HexDigits[(Code shr 12) and $F];
    str[(Index - 1) * 4 + 2] := HexDigits[(Code shr 8) and $F];
    str[(Index - 1) * 4 + 3] := HexDigits[(Code shr 4) and $F];
    str[(Index - 1) * 4 + 4] := HexDigits[Code and $F];
  end;
end;
{ @end $60EE54 }

{ @routine $60EEF0 DScriptWideStringAssignString }
procedure DScriptWideStringAssignString(argres: Integer; const str: AnsiString); stdcall;
begin
  argres := ClampValue(argres, 0, 255);
  gWideStrings[argres] := str;
end;
{ @end $60EEF0 }

{ @routine $60EF44 DScriptWideStringAssignStringCoded }
procedure DScriptWideStringAssignStringCoded(argres: Integer; const str: AnsiString); stdcall;
var
  Index, Digit1, Digit2, Digit3, Digit4: Integer;

  // @nested $60EF1C HexToInt
  function HexToInt(C: Char): Byte; // @addr $60EF1C
  begin
    case C of
      '0'..'9': Result := Ord(C) - Ord('0');
      'A'..'F': Result := Ord(C) - (Ord('A') - 10);
      'a'..'f': Result := Ord(C) - (Ord('a') - 10);
    else
      Result := $FF;
    end;
  end;

begin
  argres := ClampValue(argres, 0, 255);
  SetLength(gWideStrings[argres], Length(str) div 4);
  for Index := 1 to Length(gWideStrings[argres]) do
  begin
    Digit1 := HexToInt(str[(Index - 1) * 4 + 1]);
    Digit2 := HexToInt(str[(Index - 1) * 4 + 2]);
    Digit3 := HexToInt(str[(Index - 1) * 4 + 3]);
    Digit4 := HexToInt(str[(Index - 1) * 4 + 4]);
    if (Digit1 = $FF) or (Digit2 = $FF) or (Digit3 = $FF) or (Digit4 = $FF) then
    begin
      gWideStrings[argres] := str;
      Break;
    end;
    gWideStrings[argres][Index] := WideChar(Digit4 or (Digit3 shl 4) or (Digit2 shl 8) or (Digit1 shl 12));
  end;
end;
{ @end $60EF44 }

{ @routine $60F060 DScriptWideStringAssign }
procedure DScriptWideStringAssign(argres: Integer; arg1: Integer); stdcall;
begin
  argres := ClampValue(argres, 0, 255);
  arg1 := ClampValue(arg1, 0, 255);
  gWideStrings[argres] := gWideStrings[arg1];
end;
{ @end $60F060 }

{ @routine $60F0A4 DScriptWideStringAdd }
procedure DScriptWideStringAdd(argres: Integer; arg1: Integer; arg2: Integer); stdcall;
begin
  argres := ClampValue(argres, 0, 255);
  arg1 := ClampValue(arg1, 0, 255);
  arg2 := ClampValue(arg2, 0, 255);
  gWideStrings[argres] := gWideStrings[arg1] + gWideStrings[arg2];
end;
{ @end $60F0A4 }

{ @routine $60F104 DScriptWideStringEmpty }
procedure DScriptWideStringEmpty(argres: Integer); stdcall;
begin
  argres := ClampValue(argres, 0, 255);
  gWideStrings[argres] := EmptyWideStr;
end;
{ @end $60F104 }

{ @routine $60F134 DScriptWideStringReplace }
procedure DScriptWideStringReplace(argres: Integer; argsource: Integer; argwhat: Integer; argwith: Integer); stdcall;
begin
  argres := ClampValue(argres, 0, 255);
  argsource := ClampValue(argsource, 0, 255);
  argwhat := ClampValue(argwhat, 0, 255);
  argwith := ClampValue(argwith, 0, 255);
  gWideStrings[argres] := WStringReplace(gWideStrings[argsource], gWideStrings[argwhat], gWideStrings[argwith], [rfReplaceAll], False);
end;
{ @end $60F134 }

{ @routine $60F1F8 DScriptWideStringLength }
function DScriptWideStringLength(arg: Integer): Integer; stdcall;
begin
  arg := ClampValue(arg, 0, 255);
  Result := Length(gWideStrings[arg]);
end;
{ @end $60F1F8 }

{ @routine $60F21C DScriptWideStringToString }
function DScriptWideStringToString(arg, codepage: Integer): AnsiString; stdcall;
begin
  arg := ClampValue(arg, 0, 255);
  Result := WStringToString(gWideStrings[arg], codepage);
end;
{ @end $60F21C }

{ @routine $60F24C DScriptDefaultSystemCodePage }
function DScriptDefaultSystemCodePage: Integer; stdcall;
begin
  Result := XWideStrUtils.DefSystemCodePage;
end;
{ @end $60F24C }

{ @routine $60F254 DScriptSetgDbgInt0 }
procedure DScriptSetgDbgInt0(arg: Integer); stdcall;
begin
  gDbgInt0 := arg;
end;
{ @end $60F254 }

{ @routine $60F268 DScriptGetgDbgInt0 }
function DScriptGetgDbgInt0: Integer; stdcall;
begin
  Result := gDbgInt0;
end;
{ @end $60F268 }

{ @routine $60F270 DScriptSetgDbgFloat0 }
procedure DScriptSetgDbgFloat0(arg: Single); stdcall;
begin
  gDbgFloat0 := arg;
end;
{ @end $60F270 }

{ @routine $60F284 DScriptGetgDbgFloat0 }
function DScriptGetgDbgFloat0: Single; stdcall;
begin
  Result := gDbgFloat0;
end;
{ @end $60F284 }

{ @routine $60F294 DScriptSetgDbgBool0 }
procedure DScriptSetgDbgBool0(arg: Boolean); stdcall;
begin
  gDbgBool0 := arg;
end;
{ @end $60F294 }

{ @routine $60F2A8 DScriptGetgDbgBool0 }
function DScriptGetgDbgBool0: Boolean; stdcall;
begin
  Result := gDbgBool0;
end;
{ @end $60F2A8 }

{ @routine $60F2B0 DScriptSetgDbgString0 }
procedure DScriptSetgDbgString0(arg: AnsiString); stdcall;
begin
  gDbgString0 := arg;
end;
{ @end $60F2B0 }

{ @routine $60F2F8 DScriptGetgDbgString0 }
function DScriptGetgDbgString0: AnsiString; stdcall;
begin
  Result := gDbgString0;
end;
{ @end $60F2F8 }

{ @routine $60F310 DScriptSetgDbgInt1 }
procedure DScriptSetgDbgInt1(arg: Integer); stdcall;
begin
  gDbgInt1 := arg;
end;
{ @end $60F310 }

{ @routine $60F324 DScriptGetgDbgInt1 }
function DScriptGetgDbgInt1: Integer; stdcall;
begin
  Result := gDbgInt1;
end;
{ @end $60F324 }

{ @routine $60F32C DScriptSetgDbgFloat1 }
procedure DScriptSetgDbgFloat1(arg: Single); stdcall;
begin
  gDbgFloat1 := arg;
end;
{ @end $60F32C }

{ @routine $60F340 DScriptGetgDbgFloat1 }
function DScriptGetgDbgFloat1: Single; stdcall;
begin
  Result := gDbgFloat1;
end;
{ @end $60F340 }

{ @routine $60F350 DScriptSetgDbgBool1 }
procedure DScriptSetgDbgBool1(arg: Boolean); stdcall;
begin
  gDbgBool1 := arg;
end;
{ @end $60F350 }

{ @routine $60F364 DScriptGetgDbgBool1 }
function DScriptGetgDbgBool1: Boolean; stdcall;
begin
  Result := gDbgBool1;
end;
{ @end $60F364 }

{ @routine $60F36C DScriptSetgDbgString1 }
procedure DScriptSetgDbgString1(arg: AnsiString); stdcall;
begin
  gDbgString1 := arg;
end;
{ @end $60F36C }

{ @routine $60F3B4 DScriptGetgDbgString1 }
function DScriptGetgDbgString1: AnsiString; stdcall;
begin
  Result := gDbgString1;
end;
{ @end $60F3B4 }

{ @routine $60F3CC DScriptSetgDbgInt2 }
procedure DScriptSetgDbgInt2(arg: Integer); stdcall;
begin
  gDbgInt2 := arg;
end;
{ @end $60F3CC }

{ @routine $60F3E0 DScriptGetgDbgInt2 }
function DScriptGetgDbgInt2: Integer; stdcall;
begin
  Result := gDbgInt2;
end;
{ @end $60F3E0 }

{ @routine $60F3E8 DScriptSetgDbgFloat2 }
procedure DScriptSetgDbgFloat2(arg: Single); stdcall;
begin
  gDbgFloat2 := arg;
end;
{ @end $60F3E8 }

{ @routine $60F3FC DScriptGetgDbgFloat2 }
function DScriptGetgDbgFloat2: Single; stdcall;
begin
  Result := gDbgFloat2;
end;
{ @end $60F3FC }

{ @routine $60F40C DScriptSetgDbgBool2 }
procedure DScriptSetgDbgBool2(arg: Boolean); stdcall;
begin
  gDbgBool2 := arg;
end;
{ @end $60F40C }

{ @routine $60F420 DScriptGetgDbgBool2 }
function DScriptGetgDbgBool2: Boolean; stdcall;
begin
  Result := gDbgBool2;
end;
{ @end $60F420 }

{ @routine $60F428 DScriptSetgDbgString2 }
procedure DScriptSetgDbgString2(arg: AnsiString); stdcall;
begin
  gDbgString2 := arg;
end;
{ @end $60F428 }

{ @routine $60F470 DScriptGetgDbgString2 }
function DScriptGetgDbgString2: AnsiString; stdcall;
begin
  Result := gDbgString2;
end;
{ @end $60F470 }

{ @routine $60F488 DScriptSetgDbgInt3 }
procedure DScriptSetgDbgInt3(arg: Integer); stdcall;
begin
  gDbgInt3 := arg;
end;
{ @end $60F488 }

{ @routine $60F49C DScriptGetgDbgInt3 }
function DScriptGetgDbgInt3: Integer; stdcall;
begin
  Result := gDbgInt3;
end;
{ @end $60F49C }

{ @routine $60F4A4 DScriptSetgDbgFloat3 }
procedure DScriptSetgDbgFloat3(arg: Single); stdcall;
begin
  gDbgFloat3 := arg;
end;
{ @end $60F4A4 }

{ @routine $60F4B8 DScriptGetgDbgFloat3 }
function DScriptGetgDbgFloat3: Single; stdcall;
begin
  Result := gDbgFloat3;
end;
{ @end $60F4B8 }

{ @routine $60F4C8 DScriptSetgDbgBool3 }
procedure DScriptSetgDbgBool3(arg: Boolean); stdcall;
begin
  gDbgBool3 := arg;
end;
{ @end $60F4C8 }

{ @routine $60F4DC DScriptGetgDbgBool3 }
function DScriptGetgDbgBool3: Boolean; stdcall;
begin
  Result := gDbgBool3;
end;
{ @end $60F4DC }

{ @routine $60F4E4 DScriptSetgDbgString3 }
procedure DScriptSetgDbgString3(arg: AnsiString); stdcall;
begin
  gDbgString3 := arg;
end;
{ @end $60F4E4 }

{ @routine $60F52C DScriptGetgDbgString3 }
function DScriptGetgDbgString3: AnsiString; stdcall;
begin
  Result := gDbgString3;
end;
{ @end $60F52C }

{ @routine $60F544 DScriptSetgDbgInt4 }
procedure DScriptSetgDbgInt4(arg: Integer); stdcall;
begin
  gDbgInt4 := arg;
end;
{ @end $60F544 }

{ @routine $60F558 DScriptGetgDbgInt4 }
function DScriptGetgDbgInt4: Integer; stdcall;
begin
  Result := gDbgInt4;
end;
{ @end $60F558 }

{ @routine $60F560 DScriptSetgDbgFloat4 }
procedure DScriptSetgDbgFloat4(arg: Single); stdcall;
begin
  gDbgFloat4 := arg;
end;
{ @end $60F560 }

{ @routine $60F574 DScriptGetgDbgFloat4 }
function DScriptGetgDbgFloat4: Single; stdcall;
begin
  Result := gDbgFloat4;
end;
{ @end $60F574 }

{ @routine $60F584 DScriptSetgDbgBool4 }
procedure DScriptSetgDbgBool4(arg: Boolean); stdcall;
begin
  gDbgBool4 := arg;
end;
{ @end $60F584 }

{ @routine $60F598 DScriptGetgDbgBool4 }
function DScriptGetgDbgBool4: Boolean; stdcall;
begin
  Result := gDbgBool4;
end;
{ @end $60F598 }

{ @routine $60F5A0 DScriptSetgDbgString4 }
procedure DScriptSetgDbgString4(arg: AnsiString); stdcall;
begin
  gDbgString4 := arg;
end;
{ @end $60F5A0 }

{ @routine $60F5E8 DScriptGetgDbgString4 }
function DScriptGetgDbgString4: AnsiString; stdcall;
begin
  Result := gDbgString4;
end;
{ @end $60F5E8 }

{ @routine $60F600 DScriptIsDelimiterCharExists }
function DScriptIsDelimiterCharExists(const value: AnsiString; const delimiter: Char): Boolean; stdcall;
begin
  {$IFDEF MISC_WIN64_FAST}
  if gPortSettings.FastPathAndSpatial and gIsSingleByteCodePage then
  begin
    Result := FastIsDelimiterCharExistsSBCS(value, delimiter);
    Exit;
  end;
  {$ENDIF}
  Result := IsDelimiterCharExists(value, delimiter);
end;
{ @end $60F600 }

{ @routine $60F614 DScriptGetDelimiterStringCount }
function DScriptGetDelimiterStringCount(const value: AnsiString; const delimiter, quotechar: Char): Integer; stdcall;
begin
  {$IFDEF MISC_WIN64_FAST}
  if gPortSettings.FastPathAndSpatial and gIsSingleByteCodePage then
  begin
    Result := FastGetDelimiterStringCountSBCS(value, delimiter, quotechar);
    Exit;
  end;
  {$ENDIF}
  Result := GetDelimiterStringCount(value, delimiter, quotechar);
end;
{ @end $60F614 }

{ @routine $60F62C DScriptGetDelimiterStringByIndex }
function DScriptGetDelimiterStringByIndex(const value: AnsiString; const delimiter: Char; const quotechar: Char; index: Integer): AnsiString; stdcall;
begin
  {$IFDEF MISC_WIN64_FAST}
  if gPortSettings.FastPathAndSpatial and gIsSingleByteCodePage then
  begin
    Result := FastGetDelimiterStringByIndexSBCS(value, delimiter, quotechar, index);
    Exit;
  end;
  {$ENDIF}
  Result := GetDelimiterStringByIndex(value, delimiter, quotechar, index);
end;
{ @end $60F62C }

{ @routine $60F64C DScriptRandomExt }
function DScriptRandomExt: Single; stdcall;
const
  cInvTwoPow32: Double = 1.0 / 4294967296.0;
var
  NextKey: Int64;
begin
  NextKey := $FC0D * RandomExtKey + $3C6EF35F;
  if NextKey >= 0 then
    RandomExtKey := NextKey and $FFFFFFFF
  else
    RandomExtKey := NextKey mod $100000000;
  Result := RandomExtKey * cInvTwoPow32;
end;
{ @end $60F64C }

{ @routine $60F69C DScriptGetRandomKey }
function DScriptGetRandomKey: Integer; stdcall;
begin
  Result := RandomExtKey;
end;
{ @end $60F69C }

{ @routine $60F6A4 DScriptSetRandomKey }
procedure DScriptSetRandomKey(key: Integer); stdcall;
begin
  RandomExtKey := key;
end;
{ @end $60F6A4 }

{ @routine $60F6BC DScriptGetRandomExtKey64 }
procedure DScriptGetRandomExtKey64(var key0: Integer; var key1: Integer); stdcall;
begin
  Int64ToTwoInt32(RandomExtKey, key0, key1);
end;
{ @end $60F6BC }

{ @routine $60F6DC DScriptSetRandomExtKey64 }
procedure DScriptSetRandomExtKey64(const key0, key1: Integer); stdcall;
begin
  RandomExtKey := TwoInt32ToInt64(key0, key1);
end;
{ @end $60F6DC }

{ @routine $60F6FC DScriptOpenFileStreamForRead }
procedure DScriptOpenFileStreamForRead(const afilename: AnsiString); stdcall;
begin
  if DMScript.FFileStream <> nil then DMScript.FFileStream.Free;
  if FileStreamExists(afilename) then
    DMScript.FFileStream := CreateFileStream(afilename, $20, False);
end;
{ @end $60F6FC }

{ @routine $60F744 DScriptOpenFileStreamForWrite }
procedure DScriptOpenFileStreamForWrite(const afilename: AnsiString); stdcall;
begin
  if DMScript.FFileStream <> nil then DMScript.FFileStream.Free;
  DMScript.FFileStream := CreateFileStream(afilename, fmCreate, False);
end;
{ @end $60F744 }

{ @routine $60F780 DScriptCloseFileStream }
procedure DScriptCloseFileStream; stdcall;
begin
  if DMScript.FFileStream <> nil then DMScript.FFileStream.Free;
  DMScript.FFileStream := nil;
end;
{ @end $60F780 }

{ @routine $60F7A4 DScriptFileStreamWriteInteger }
procedure DScriptFileStreamWriteInteger(const avalue: Integer); stdcall;
begin
  if DMScript.FFileStream <> nil then
    DMScript.FFileStream.Write(avalue, SizeOf(avalue));
end;
{ @end $60F7A4 }

{ @routine $60F7D0 DScriptFileStreamReadInteger }
function DScriptFileStreamReadInteger: Integer; stdcall;
begin
  if DMScript.FFileStream <> nil then
    DMScript.FFileStream.Read(Result, SizeOf(Result));
end;
{ @end $60F7D0 }

{ @routine $60F7F8 DScriptSavePresetStatsToBMP }
procedure DScriptSavePresetStatsToBMP(const amapfilename, abmpfilename: AnsiString); stdcall;
var
  ZoneIndex, PresetIndex, Width, Height, X, Y: Integer;
  Image: TBitmap;
  Stream: TStream;
  Zone: TXClimaticZoneItem;
  Preset: TXTerrainLocalPreset;
begin
  if FileStreamExists(amapfilename) then
  begin
    Stream := CreateFileStream(amapfilename, fmOpenRead or fmShareDenyWrite, False);
    Image := TBitmap.Create;
    Stream.Read(Width, SizeOf(Width));
    Stream.Read(Height, SizeOf(Height));
    Image.Width := Width;
    Image.Height := Height;
    for X := 0 to Width - 1 do
      for Y := 0 to Height - 1 do
      begin
        Stream.Read(ZoneIndex, SizeOf(ZoneIndex));
        Stream.Read(PresetIndex, SizeOf(PresetIndex));
        if (ZoneIndex > -1) and (PresetIndex > -1) then
        begin
          Zone := TXMapGenerator(DMScript.FProject.MapGen).ClimaticZonesCollection.GetClimaticZoneItem(ZoneIndex);
          if Zone <> nil then
          begin
            Preset := Zone.LocalPresets.GetTerrainLocalPreset(PresetIndex);
            if Preset <> nil then
              {$IFDEF FPC}
              if not MiscFastSetBitmapPixelRGBA(Image, X, Y,
                Byte(Preset.ColorRed), Byte(Preset.ColorGreen), Byte(Preset.ColorBlue), 0, False) then
                Image.Canvas.Pixels[X, Y] := Preset.ColorRed + (Preset.ColorGreen shl 8) + (Preset.ColorBlue shl 16)
              {$ELSE}
              Image.Canvas.Pixels[X, Y] := Preset.ColorRed + (Preset.ColorGreen shl 8) + (Preset.ColorBlue shl 16)
              {$ENDIF}
            else
              {$IFDEF FPC}
              if not MiscFastSetBitmapPixelRGBA(Image, X, Y, 0, 0, 0, 0, False) then
                Image.Canvas.Pixels[X, Y] := 0;
              {$ELSE}
              Image.Canvas.Pixels[X, Y] := 0;
              {$ENDIF}
          end
          else
            {$IFDEF FPC}
            if not MiscFastSetBitmapPixelRGBA(Image, X, Y, 0, 0, 0, 0, False) then
              Image.Canvas.Pixels[X, Y] := 0;
            {$ELSE}
            Image.Canvas.Pixels[X, Y] := 0;
            {$ENDIF}
        end
        else
          {$IFDEF FPC}
          if not MiscFastSetBitmapPixelRGBA(Image, X, Y, 0, 0, 0, 0, False) then
            Image.Canvas.Pixels[X, Y] := 0;
          {$ELSE}
          Image.Canvas.Pixels[X, Y] := 0;
          {$ENDIF}
      end;
    Image.SaveToFile(abmpfilename);
    Image.Destroy;
    Stream.Free;
  end;
end;
{ @end $60F7F8 }

{ @routine $60F998 DScriptGetTriangleCircleCenter }
function DScriptGetTriangleCircleCenter(const x1, y1, x2, y2, x3, y3: Single; var xc, yc: Single): Boolean; stdcall;
begin
  Result := GetTriangleCircleCenter(x1, y1, x2, y2, x3, y3, xc, yc);
end;
{ @end $60F998 }

{ @routine $60F9BC DScriptGetTriangleCircleCenterTouchSides }
function DScriptGetTriangleCircleCenterTouchSides(const x1, y1, x2, y2, x3, y3: Single; var xc, yc: Single): Boolean; stdcall;
begin
  Result := GetTriangleCircleCenterTouchSides(x1, y1, x2, y2, x3, y3, xc, yc);
end;
{ @end $60F9BC }

{ @routine $60F9E0 DScriptIsPointInHex }
function DScriptIsPointInHex(const px, py, x0, y0, x1, y1, x2, y2, x3, y3, x4, y4, x5, y5: Single): Boolean; stdcall;
var
  XCoords, YCoords: array[0..5] of Single;
  {$IFDEF MISC_WIN64_FAST}
  I, J: Integer;
  MinX, MaxX, MinY, MaxY: Single;
  {$ENDIF}
begin
  XCoords[0] := x0;
  YCoords[0] := y0;
  XCoords[1] := x1;
  YCoords[1] := y1;
  XCoords[2] := x2;
  YCoords[2] := y2;
  XCoords[3] := x3;
  YCoords[3] := y3;
  XCoords[4] := x4;
  YCoords[4] := y4;
  XCoords[5] := x5;
  YCoords[5] := y5;
  {$IFDEF MISC_WIN64_FAST}
  if gPortSettings.FastPathAndSpatial then
  begin
    MinX := x0; MaxX := x0;
    MinY := y0; MaxY := y0;
    for I := 1 to 5 do
    begin
      if XCoords[I] < MinX then MinX := XCoords[I]
      else if XCoords[I] > MaxX then MaxX := XCoords[I];
      if YCoords[I] < MinY then MinY := YCoords[I]
      else if YCoords[I] > MaxY then MaxY := YCoords[I];
    end;
    if (px < MinX) or (px > MaxX) or (py < MinY) or (py > MaxY) then
    begin
      Result := False;
      Exit;
    end;
    Result := False;
    J := 5;
    for I := 0 to 5 do
    begin
      if (((YCoords[I] <= py) and (py < YCoords[J])) or
          ((YCoords[J] <= py) and (py < YCoords[I]))) and
         (px < (XCoords[J] - XCoords[I]) * (py - YCoords[I]) /
           (YCoords[J] - YCoords[I]) + XCoords[I]) then
        Result := not Result;
      J := I;
    end;
    Exit;
  end;
  {$ENDIF}
  Result := PointInPolygon(XCoords, YCoords, px, py);
end;
{ @end $60F9E0 }

{ @routine $60FA4C DScriptGetTriangleArea }
function DScriptGetTriangleArea(const x0, y0, x1, y1, x2, y2: Single): Single; stdcall;
var
  A, B, C: TAffineVector;
begin
  {$IFDEF MISC_WIN64_FAST}
  if gPortSettings.FastPathAndSpatial then
  begin
    { 3D vectors (x, 0, y) have cross product (0, (y1-y0)*(x2-x0) - (x1-x0)*(y2-y0), 0),
      so 0.5 * VectorLength(Cross) = 0.5 * Abs(CrossY) with zero Sqrt. }
    Result := 0.5 * Abs((y1 - y0) * (x2 - x0) - (x1 - x0) * (y2 - y0));
    Exit;
  end;
  {$ENDIF}
  A := AffineVectorMake(x0, 0, y0);
  B := AffineVectorMake(x1, 0, y1);
  C := AffineVectorMake(x2, 0, y2);
  Result := TriangleArea(A, B, C);
end;
{ @end $60FA4C }

{ @routine $60FAA0 DScriptCopyFileStream }
procedure DScriptCopyFileStream(const srcfilename, dstfilename: AnsiString); stdcall;
var
  SourceStream, DestStream: TFileStream;
begin
  SourceStream := TFileStream.Create(OSWDirSeparators(srcfilename), fmOpenRead);
  DestStream := TFileStream.Create(OSWDirSeparators(dstfilename), fmCreate);
  DestStream.CopyFrom(SourceStream, SourceStream.Size);
  SourceStream.Free;
  DestStream.Free;
end;
{ @end $60FAA0 }

{ @routine $60FB40 DScriptDeleteFileStream }
procedure DScriptDeleteFileStream(const filename: AnsiString); stdcall;
begin
  {$IFDEF LINUX}
  DeleteFileUTF8(OSWDirSeparators(filename));
  {$ELSE}
  SysUtils.DeleteFile(filename);
  {$ENDIF}
end;
{ @end $60FB40 }

{ @routine $60FB50 DScriptMoveFileStream }
procedure DScriptMoveFileStream(const srcfilename, dstfilename: AnsiString); stdcall;
begin
  {$IFDEF LINUX}
  RenameFileUTF8(OSWDirSeparators(srcfilename), OSWDirSeparators(dstfilename));
  {$ELSE}
  MoveFileEx(PChar(srcfilename), PChar(dstfilename), 3);
  {$ENDIF}
end;
{ @end $60FB50 }

{ @routine $60FB70 DScriptRenameFileStream }
procedure DScriptRenameFileStream(const oldfilename, newfilename: AnsiString); stdcall;
begin
  {$IFDEF LINUX}
  RenameFileUTF8(OSWDirSeparators(oldfilename), OSWDirSeparators(newfilename));
  {$ELSE}
  RenameFile(oldfilename, newfilename);
  {$ENDIF}
end;
{ @end $60FB70 }

{ @routine $60FB84 DScriptRegExprCreate }
function DScriptRegExprCreate(const expression: AnsiString): Integer; stdcall;
var
  ExpressionObject: TRegExpr;
begin
  ExpressionObject := TRegExpr.Create;
  ExpressionObject.Expression := expression;
  Result := MiscObjToScriptHandle(ExpressionObject);
end;
{ @end $60FB84 }

{ @routine $60FBA8 DScriptRegExprFree }
procedure DScriptRegExprFree(const reghnd: Integer); stdcall;
var
  Expr: TRegExpr;
begin
  Expr := ResolveMiscRegExpr(reghnd);
  if Expr <> nil then
  begin
    {$IFDEF CPUX86_64}{$IFDEF FPC}
    ScriptUnregisterObj(Expr);
    {$ENDIF}{$ENDIF}
    Expr.Free;
  end;
end;
{ @end $60FBA8 }

{ @routine $60FBD0 DScriptRegExprExpression }
procedure DScriptRegExprExpression(const reghnd: Integer; const expression: AnsiString); stdcall;
var
  Expr: TRegExpr;
begin
  Expr := ResolveMiscRegExpr(reghnd);
  if Expr <> nil then
    Expr.Expression := expression;
end;
{ @end $60FBD0 }

{ @routine $60FBFC DScriptRegExprExec }
function DScriptRegExprExec(const reghnd: Integer; const input: AnsiString): Boolean; stdcall;
var
  Expr: TRegExpr;
begin
  Expr := ResolveMiscRegExpr(reghnd);
  if Expr <> nil then Result := Expr.Exec(input)
  else Result := False;
end;
{ @end $60FBFC }

{ @routine $60FC2C DScriptRegExprExecPos }
function DScriptRegExprExecPos(const reghnd: Integer; const input: AnsiString; offset: Integer): Boolean; stdcall;
var
  Expr: TRegExpr;
begin
  Expr := ResolveMiscRegExpr(reghnd);
  if Expr <> nil then
  begin
    Expr.InputString := input;
    Result := Expr.ExecPos(offset);
  end
  else Result := False;
end;
{ @end $60FC2C }

{ @routine $60FC6C DScriptRegExprExecNext }
function DScriptRegExprExecNext(const reghnd: Integer): Boolean; stdcall;
var
  Expr: TRegExpr;
begin
  Expr := ResolveMiscRegExpr(reghnd);
  if Expr <> nil then Result := Expr.ExecNext
  else Result := False;
end;
{ @end $60FC6C }

{ @routine $60FC98 DScriptRegExprMatchCount }
function DScriptRegExprMatchCount(const reghnd: Integer): Integer; stdcall;
var
  Expr: TRegExpr;
begin
  Expr := ResolveMiscRegExpr(reghnd);
  if Expr <> nil then Result := Expr.SubExprMatchCount
  else Result := 0;
end;
{ @end $60FC98 }

{ @routine $60FCC4 DScriptRegExprMatchPos }
function DScriptRegExprMatchPos(const reghnd, idx: Integer): Integer; stdcall;
var
  Expr: TRegExpr;
begin
  Expr := ResolveMiscRegExpr(reghnd);
  if Expr <> nil then Result := Expr.MatchPos[idx]
  else Result := 0;
end;
{ @end $60FCC4 }

{ @routine $60FCF4 DScriptRegExprMatchLen }
function DScriptRegExprMatchLen(const reghnd, idx: Integer): Integer; stdcall;
var
  Expr: TRegExpr;
begin
  Expr := ResolveMiscRegExpr(reghnd);
  if Expr <> nil then Result := Expr.MatchLen[idx]
  else Result := 0;
end;
{ @end $60FCF4 }

{ @routine $60FD24 DScriptRegExprMatch }
function DScriptRegExprMatch(const reghnd, idx: Integer): AnsiString; stdcall;
var
  Expr: TRegExpr;
begin
  Expr := ResolveMiscRegExpr(reghnd);
  if Expr <> nil then Result := Expr.Match[idx]
  else Result := '';
end;
{ @end $60FD24 }

{ @routine $60FD60 DScriptSetLogFileEnabled }
procedure DScriptSetLogFileEnabled(val: Boolean); stdcall;
begin
  gLogFileEnabled := val;
end;
{ @end $60FD60 }

{ @routine $60FD74 DScriptGetLogFileEnabled }
function DScriptGetLogFileEnabled: Boolean; stdcall;
begin
  Result := gLogFileEnabled;
end;
{ @end $60FD74 }

{ @routine $60FD7C DScriptGetDetectClassName }
function DScriptGetDetectClassName(const hnd: Integer): AnsiString; stdcall;
var
  Instance: TClass;
begin
  Instance := DMScript.GetDetectClassInstance(hnd);
  if Instance <> nil then Result := Instance.ClassName else Result := '';
end;
{ @end $60FD7C }

{ @routine $60FDC8 DScriptGetDetectClassInstance }
function DScriptGetDetectClassInstance(const hnd: Integer): Boolean; stdcall;
var
  Obj: TClass;
begin
  Obj := DMScript.GetDetectClassInstance(hnd);
  Result := Obj <> nil;
end;
{ @end $60FDC8 }

{ @routine $60FDE4 DScriptOpenFileRead }
function DScriptOpenFileRead(const filename: AnsiString): Integer; stdcall;
begin
  if FileStreamExists(filename) then
    Result := MiscObjToScriptHandle(CreateFileStream(filename, 32, False))
  else
    Result := 0;
end;
{ @end $60FDE4 }

{ @routine $60FE0C DScriptOpenFileWrite }
function DScriptOpenFileWrite(const filename: AnsiString): Integer; stdcall;
begin
  Result := MiscObjToScriptHandle(CreateFileStream(filename, fmCreate, False));
end;
{ @end $60FE0C }

{ @routine $60FE24 DScriptCloseFile }
procedure DScriptCloseFile(const fs: Integer); stdcall;
var
  Stream: TStream;
begin
  try
    Stream := ResolveMiscStream(fs);
    if Stream <> nil then
    begin
      {$IFDEF CPUX86_64}{$IFDEF FPC}
      ScriptUnregisterObj(Stream);
      {$ENDIF}{$ENDIF}
      Stream.Free;
    end;
  except
  end;
end;
{ @end $60FE24 }

{ @routine $60FE60 DScriptSizeFile }
function DScriptSizeFile(const fs: Integer): Integer; stdcall;
var
  Stream: TStream;
begin
  Result := 0;
  try
    Stream := ResolveMiscStream(fs);
    if Stream <> nil then
      Result := Stream.Size;
  except
  end;
end;
{ @end $60FE60 }

{ @routine $60FEAC DScriptWriteInteger }
procedure DScriptWriteInteger(const fs: Integer; const val: Integer); stdcall;
var
  Stream: TStream;
begin
  try
    Stream := ResolveMiscStream(fs);
    if Stream <> nil then
      Stream.Write(val, SizeOf(val));
  except
  end;
end;
{ @end $60FEAC }

{ @routine $60FEF0 DScriptWriteFloat }
procedure DScriptWriteFloat(const fs: Integer; const val: Single); stdcall;
var
  Stream: TStream;
begin
  try
    Stream := ResolveMiscStream(fs);
    if Stream <> nil then
      Stream.Write(val, SizeOf(val));
  except
  end;
end;
{ @end $60FEF0 }

{ @routine $60FF34 DScriptWriteBoolean }
procedure DScriptWriteBoolean(const fs: Integer; const val: Boolean); stdcall;
var
  Stream: TStream;
begin
  try
    Stream := ResolveMiscStream(fs);
    if Stream <> nil then
      Stream.Write(val, SizeOf(val));
  except
  end;
end;
{ @end $60FF34 }

{ @routine $60FF78 DScriptWriteString }
procedure DScriptWriteString(const fs: Integer; const val: AnsiString); stdcall;
var
  Stream: TStream;
begin
  try
    Stream := ResolveMiscStream(fs);
    if Stream <> nil then
      SaveStrStream(Stream, val);
  except
  end;
end;
{ @end $60FF78 }

{ @routine $60FFB8 DScriptWriteByte }
procedure DScriptWriteByte(const fs: Integer; const val: Byte); stdcall;
var
  Stream: TStream;
begin
  try
    Stream := ResolveMiscStream(fs);
    if Stream <> nil then
      Stream.Write(val, SizeOf(val));
  except
  end;
end;
{ @end $60FFB8 }

{ @routine $60FFFC DScriptWriteBuffer }
procedure DScriptWriteBuffer(const fs: Integer; const val: Pointer; const size: Integer); stdcall;
var
  Stream: TStream;
begin
  try
    Stream := ResolveMiscStream(fs);
    if Stream <> nil then
      Stream.Write(val^, size);
  except
  end;
end;
{ @end $60FFFC }

{ @routine $610040 DScriptReadInteger }
procedure DScriptReadInteger(const fs: Integer; var val: Integer); stdcall;
var
  Stream: TStream;
begin
  try
    Stream := ResolveMiscStream(fs);
    if Stream <> nil then
      Stream.Read(val, SizeOf(val));
  except
  end;
end;
{ @end $610040 }

{ @routine $610084 DScriptReadFloat }
procedure DScriptReadFloat(const fs: Integer; var val: Single); stdcall;
var
  Stream: TStream;
begin
  try
    Stream := ResolveMiscStream(fs);
    if Stream <> nil then
      Stream.Read(val, SizeOf(val));
  except
  end;
end;
{ @end $610084 }

{ @routine $6100C8 DScriptReadBoolean }
procedure DScriptReadBoolean(const fs: Integer; var val: Boolean); stdcall;
var
  Stream: TStream;
begin
  try
    Stream := ResolveMiscStream(fs);
    if Stream <> nil then
      Stream.Read(val, SizeOf(val));
  except
  end;
end;
{ @end $6100C8 }

{ @routine $61010C DScriptReadString }
procedure DScriptReadString(const fs: Integer; var val: AnsiString); stdcall;
var
  Stream: TStream;
begin
  try
    Stream := ResolveMiscStream(fs);
    if Stream <> nil then
      val := LoadStrStream(Stream);
  except
  end;
end;
{ @end $61010C }

{ @routine $610188 DScriptReadByte }
procedure DScriptReadByte(const fs: Integer; var val: Byte); stdcall;
var
  Stream: TStream;
begin
  try
    Stream := ResolveMiscStream(fs);
    if Stream <> nil then
      Stream.Read(val, SizeOf(val));
  except
  end;
end;
{ @end $610188 }

{ @routine $6101CC DScriptReadBuffer }
procedure DScriptReadBuffer(const fs: Integer; var val: Pointer; const size: Integer); stdcall;
var
  Stream: TStream;
begin
  try
    Stream := ResolveMiscStream(fs);
    if Stream <> nil then
      Stream.Read(val^, size);
  except
  end;
end;
{ @end $6101CC }

{ @routine $610210 DScriptSeekInteger }
procedure DScriptSeekInteger(const fs: Integer); stdcall;
var
  Stream: TStream;
begin
  try
    Stream := ResolveMiscStream(fs);
    if Stream <> nil then
      Stream.Seek(Int64(SizeOf(Integer)), soCurrent);
  except
  end;
end;
{ @end $610210 }

{ @routine $610254 DScriptSeekFloat }
procedure DScriptSeekFloat(const fs: Integer); stdcall;
var
  Stream: TStream;
begin
  try
    Stream := ResolveMiscStream(fs);
    if Stream <> nil then
      Stream.Seek(Int64(SizeOf(Single)), soCurrent);
  except
  end;
end;
{ @end $610254 }

{ @routine $610298 DScriptSeekBoolean }
procedure DScriptSeekBoolean(const fs: Integer); stdcall;
var
  Stream: TStream;
begin
  try
    Stream := ResolveMiscStream(fs);
    if Stream <> nil then
      Stream.Seek(Int64(SizeOf(Boolean)), soCurrent);
  except
  end;
end;
{ @end $610298 }

{ @routine $6102DC DScriptSeekString }
procedure DScriptSeekString(const fs: Integer); stdcall;
var
  Stream: TStream;
begin
  try
    Stream := ResolveMiscStream(fs);
    if Stream <> nil then
      SeekStrStream(Stream);
  except
  end;
end;
{ @end $6102DC }

{ @routine $610318 DScriptSeekByte }
procedure DScriptSeekByte(const fs: Integer); stdcall;
var
  Stream: TStream;
begin
  try
    Stream := ResolveMiscStream(fs);
    if Stream <> nil then
      Stream.Seek(Int64(SizeOf(Byte)), soCurrent);
  except
  end;
end;
{ @end $610318 }

{ @routine $61035C DScriptSeekBuffer }
procedure DScriptSeekBuffer(const fs, size: Integer); stdcall;
var
  Stream: TStream;
begin
  try
    Stream := ResolveMiscStream(fs);
    if Stream <> nil then
      Stream.Seek(Int64(size), soCurrent);
  except
  end;
end;
{ @end $61035C }

{ @routine $6103A4 DScriptCreateBitmap }
function DScriptCreateBitmap: Integer; stdcall;
begin
  Result := MiscObjToScriptHandle({$IFDEF LINUX}TBMPImage{$ELSE}TBitmap{$ENDIF}.Create);
end;
{ @end $6103A4 }

{ @routine $6103B4 DScriptCreateBitmapTGA }
function DScriptCreateBitmapTGA: Integer; stdcall;
begin
  Result := MiscObjToScriptHandle(TTGAImage.Create);
end;
{ @end $6103B4 }

{ @routine $6103C4 DScriptFreeBitmap }
procedure DScriptFreeBitmap(const bitmap: Integer); stdcall;
var
  Bmp: TBitmap;
begin
  {$IFDEF FPC}
  MiscBmpCacheInvalidate(bitmap);
  {$ENDIF}
  try
    Bmp := ResolveMiscBitmap(bitmap);
    if Bmp <> nil then
    begin
      {$IFDEF CPUX86_64}{$IFDEF FPC}
      ScriptUnregisterObj(Bmp);
      {$ENDIF}{$ENDIF}
      Bmp.Free;
    end;
  except
  end;
end;
{ @end $6103C4 }

{ @routine $610400 DScriptLoadBitmap }
procedure DScriptLoadBitmap(const bitmap: Integer; const filename: AnsiString); stdcall;
var
  Bmp: TBitmap;
begin
  {$IFDEF FPC}
  MiscBmpCacheInvalidate(bitmap);
  {$ENDIF}
  try
    Bmp := ResolveMiscBitmap(bitmap);
    if Bmp <> nil then
      Bmp.LoadFromFile(filename);
  except
  end;
end;
{ @end $610400 }

{ @routine $610440 DScriptSaveBitmap }
procedure DScriptSaveBitmap(const bitmap: Integer; const filename: AnsiString); stdcall;
var
  Bmp: TBitmap;
begin
  {$IFDEF FPC}
  MiscBmpCacheInvalidate(bitmap);
  {$ENDIF}
  try
    Bmp := ResolveMiscBitmap(bitmap);
    if Bmp <> nil then
      Bmp.SaveToFile(filename);
  except
  end;
end;
{ @end $610440 }

{ @routine $610480 DScriptSetBitmapSize }
procedure DScriptSetBitmapSize(const bitmap, AWidth, AHeight: Integer); stdcall;
var
  Bmp: TBitmap;
begin
  {$IFDEF FPC}
  MiscBmpCacheInvalidate(bitmap);
  {$ENDIF}
  try
    Bmp := ResolveMiscBitmap(bitmap);
    if Bmp <> nil then
    begin
      Bmp.Width := AWidth;
      Bmp.Height := AHeight;
    end;
  except
  end;
end;
{ @end $610480 }

{ @routine $6104CC DScriptGetBitmapSize }
procedure DScriptGetBitmapSize(const bitmap: Integer; var AWidth, AHeight: Integer); stdcall;
var
  Bmp: TBitmap;
begin
  try
    Bmp := ResolveMiscBitmap(bitmap);
    if Bmp <> nil then
    begin
      AWidth := Bmp.Width;
      AHeight := Bmp.Height;
    end;
  except
  end;
end;
{ @end $6104CC }

{ @routine $61051C DScriptSetBitmapFormat }
procedure DScriptSetBitmapFormat(const bitmap, numbit: Integer); stdcall;
var
  Bmp: TBitmap;
begin
  {$IFDEF FPC}
  MiscBmpCacheInvalidate(bitmap);
  {$ENDIF}
  try
    Bmp := ResolveMiscBitmap(bitmap);
    if Bmp <> nil then
      case numbit of
        1: Bmp.PixelFormat := pf1bit;
        4: Bmp.PixelFormat := pf4bit;
        8: Bmp.PixelFormat := pf8bit;
        15: Bmp.PixelFormat := pf15bit;
        16: Bmp.PixelFormat := pf16bit;
        24: Bmp.PixelFormat := pf24bit;
        32: Bmp.PixelFormat := pf32bit;
      end;
  except
  end;
end;
{ @end $61051C }

{ @routine $6105F0 DScriptGetBitmapFormat }
function DScriptGetBitmapFormat(const bitmap: Integer): Integer; stdcall;
var
  Bmp: TBitmap;
begin
  {$IFDEF CPUX86_64}{$IFDEF FPC}
  Result := 0;
  {$ENDIF}{$ENDIF}
  try
    Bmp := ResolveMiscBitmap(bitmap);
    if Bmp <> nil then Result := PixelFormatToColorBits(Bmp.PixelFormat);
  except
  end;
end;
{ @end $6105F0 }

{ @routine $61063C DScriptSetBitmapPixel }
procedure DScriptSetBitmapPixel(const bitmap, x, y: Integer; const r, g, b, a: Single); stdcall;
var
  Bmp: TBitmap;
  Row: PByteArray;
  {$IFDEF FPC}
  Entry: PMiscBmpCacheEntry;
  LineY: Integer;
  PixelPtr: PByte;
  RB, GB, BB: Byte;
  {$ENDIF}
begin
  if bitmap = 0 then Exit;
  {$IFDEF FPC}
  Entry := MiscBmpCacheFind(bitmap);
  if (Entry <> nil) and Entry^.Writable then
  begin
    if (Cardinal(x) >= Cardinal(Entry^.Width)) or (Cardinal(y) >= Cardinal(Entry^.Height)) then
      Exit;
    RB := Byte(OSWGeometry.Round(r * 255));
    GB := Byte(OSWGeometry.Round(g * 255));
    BB := Byte(OSWGeometry.Round(b * 255));
    if Entry^.BottomUp then LineY := Entry^.Height - 1 - y else LineY := y;
    PixelPtr := Entry^.Data;
    case Entry^.BytesPerPixel of
      3:
      begin
        Inc(PixelPtr, PtrUInt(LineY) * Entry^.BytesPerLine + PtrUInt(x) * 3);
        PByteArray(PixelPtr)^[Entry^.RIdx] := RB;
        PByteArray(PixelPtr)^[Entry^.GIdx] := GB;
        PByteArray(PixelPtr)^[Entry^.BIdx] := BB;
        Exit;
      end;
      4:
      begin
        Inc(PixelPtr, PtrUInt(LineY) * Entry^.BytesPerLine + PtrUInt(x) * 4);
        PByteArray(PixelPtr)^[Entry^.RIdx] := RB;
        PByteArray(PixelPtr)^[Entry^.GIdx] := GB;
        PByteArray(PixelPtr)^[Entry^.BIdx] := BB;
        if Entry^.HasAlpha then
          PByteArray(PixelPtr)^[Entry^.AIdx] := Byte(OSWGeometry.Round(a * 255))
        else if Entry^.ZeroAlphaOnWrite then
          PByteArray(PixelPtr)^[Entry^.AIdx] := 0;
        Exit;
      end;
      1:
      begin
        if (RB = GB) and (GB = BB) then
        begin
          Inc(PixelPtr, PtrUInt(LineY) * Entry^.BytesPerLine + PtrUInt(x));
          PixelPtr^ := RB;
          Exit;
        end;
        MiscBmpCacheInvalidate(bitmap);
      end;
    end;
  end;
  {$ENDIF}
  try
    Bmp := ResolveMiscBitmap(bitmap);
    if (Bmp <> nil) and (x >= 0) and (x < Bmp.Width) and
      (y >= 0) and (y < Bmp.Height) then
    begin
      {$IFDEF FPC}
      Entry := MiscBmpCachePopulate(bitmap, Bmp, True);
      if Entry <> nil then
      begin
        RB := Byte(OSWGeometry.Round(r * 255));
        GB := Byte(OSWGeometry.Round(g * 255));
        BB := Byte(OSWGeometry.Round(b * 255));
        if Entry^.BottomUp then LineY := Entry^.Height - 1 - y else LineY := y;
        PixelPtr := Entry^.Data;
        case Entry^.BytesPerPixel of
          3:
          begin
            Inc(PixelPtr, PtrUInt(LineY) * Entry^.BytesPerLine + PtrUInt(x) * 3);
            PByteArray(PixelPtr)^[Entry^.RIdx] := RB;
            PByteArray(PixelPtr)^[Entry^.GIdx] := GB;
            PByteArray(PixelPtr)^[Entry^.BIdx] := BB;
            Exit;
          end;
          4:
          begin
            Inc(PixelPtr, PtrUInt(LineY) * Entry^.BytesPerLine + PtrUInt(x) * 4);
            PByteArray(PixelPtr)^[Entry^.RIdx] := RB;
            PByteArray(PixelPtr)^[Entry^.GIdx] := GB;
            PByteArray(PixelPtr)^[Entry^.BIdx] := BB;
            if Entry^.HasAlpha then
              PByteArray(PixelPtr)^[Entry^.AIdx] := Byte(OSWGeometry.Round(a * 255))
            else if Entry^.ZeroAlphaOnWrite then
              PByteArray(PixelPtr)^[Entry^.AIdx] := 0;
            Exit;
          end;
          1:
          begin
            if (RB = GB) and (GB = BB) then
            begin
              Inc(PixelPtr, PtrUInt(LineY) * Entry^.BytesPerLine + PtrUInt(x));
              PixelPtr^ := RB;
              Exit;
            end;
            MiscBmpCacheInvalidate(bitmap);
          end;
        end;
      end;
      {$ENDIF}
      {$IFDEF LINUX}
      Row := PByteArray(Bmp.RawImage.GetLineStart(y));
      {$ENDIF}
      if Bmp.PixelFormat = pf32bit then
      begin
        {$IFNDEF LINUX}
        Row := Bmp.ScanLine[y];
        {$ENDIF}
        Row^[4 * x] := OSWGeometry.Round(b * 255);
        Row^[4 * x + 1] := OSWGeometry.Round(g * 255);
        Row^[4 * x + 2] := OSWGeometry.Round(r * 255);
        Row^[4 * x + 3] := OSWGeometry.Round(a * 255);
      end
      else
      {$IFDEF LINUX}
      begin
        Row^[3 * x] := OSWGeometry.Round(b * 255);
        Row^[3 * x + 1] := OSWGeometry.Round(g * 255);
        Row^[3 * x + 2] := OSWGeometry.Round(r * 255);
      end;
      {$ELSE}
        Bmp.Canvas.Pixels[x, y] := OSWCrossPlatform.RGB(r, g, b);
      {$ENDIF}
    end;
  except
  end;
end;
{ @end $61063C }

{ @routine $610750 DScriptGetBitmapPixel }
procedure DScriptGetBitmapPixel(const bitmap, x, y: Integer; var r, g, b, a: Single); stdcall;
var
  Bmp: TBitmap;
  Row: PByteArray;
  {$IFNDEF LINUX}Color: Cardinal;{$ENDIF}
  {$IFDEF FPC}
  Entry: PMiscBmpCacheEntry;
  LineY: Integer;
  PixelPtr: PByte;
  GrayVal: Single;
  {$ENDIF}
begin
  if bitmap = 0 then Exit;
  {$IFDEF FPC}
  Entry := MiscBmpCacheFind(bitmap);
  if Entry <> nil then
  begin
    if (Cardinal(x) >= Cardinal(Entry^.Width)) or (Cardinal(y) >= Cardinal(Entry^.Height)) then
      Exit;
    if Entry^.BottomUp then LineY := Entry^.Height - 1 - y else LineY := y;
    PixelPtr := Entry^.Data;
    case Entry^.BytesPerPixel of
      3:
      begin
        Inc(PixelPtr, PtrUInt(LineY) * Entry^.BytesPerLine + PtrUInt(x) * 3);
        r := gByteToUnitSingle[PByteArray(PixelPtr)^[Entry^.RIdx]];
        g := gByteToUnitSingle[PByteArray(PixelPtr)^[Entry^.GIdx]];
        b := gByteToUnitSingle[PByteArray(PixelPtr)^[Entry^.BIdx]];
        a := 0;
        Exit;
      end;
      4:
      begin
        Inc(PixelPtr, PtrUInt(LineY) * Entry^.BytesPerLine + PtrUInt(x) * 4);
        r := gByteToUnitSingle[PByteArray(PixelPtr)^[Entry^.RIdx]];
        g := gByteToUnitSingle[PByteArray(PixelPtr)^[Entry^.GIdx]];
        b := gByteToUnitSingle[PByteArray(PixelPtr)^[Entry^.BIdx]];
        if Entry^.HasAlpha then
          a := gByteToUnitSingle[PByteArray(PixelPtr)^[Entry^.AIdx]]
        else
          a := 0;
        Exit;
      end;
      1:
      begin
        Inc(PixelPtr, PtrUInt(LineY) * Entry^.BytesPerLine + PtrUInt(x));
        GrayVal := gByteToUnitSingle[PixelPtr^];
        r := GrayVal;
        g := GrayVal;
        b := GrayVal;
        a := 0;
        Exit;
      end;
    end;
  end;
  {$ENDIF}
  try
    Bmp := ResolveMiscBitmap(bitmap);
    if (Bmp <> nil) and (x >= 0) and (x < Bmp.Width) and
      (y >= 0) and (y < Bmp.Height) then
    begin
      {$IFDEF FPC}
      Entry := MiscBmpCachePopulate(bitmap, Bmp, False);
      if Entry <> nil then
      begin
        if Entry^.BottomUp then LineY := Entry^.Height - 1 - y else LineY := y;
        PixelPtr := Entry^.Data;
        case Entry^.BytesPerPixel of
          3:
          begin
            Inc(PixelPtr, PtrUInt(LineY) * Entry^.BytesPerLine + PtrUInt(x) * 3);
            r := gByteToUnitSingle[PByteArray(PixelPtr)^[Entry^.RIdx]];
            g := gByteToUnitSingle[PByteArray(PixelPtr)^[Entry^.GIdx]];
            b := gByteToUnitSingle[PByteArray(PixelPtr)^[Entry^.BIdx]];
            a := 0;
            Exit;
          end;
          4:
          begin
            Inc(PixelPtr, PtrUInt(LineY) * Entry^.BytesPerLine + PtrUInt(x) * 4);
            r := gByteToUnitSingle[PByteArray(PixelPtr)^[Entry^.RIdx]];
            g := gByteToUnitSingle[PByteArray(PixelPtr)^[Entry^.GIdx]];
            b := gByteToUnitSingle[PByteArray(PixelPtr)^[Entry^.BIdx]];
            if Entry^.HasAlpha then
              a := gByteToUnitSingle[PByteArray(PixelPtr)^[Entry^.AIdx]]
            else
              a := 0;
            Exit;
          end;
          1:
          begin
            Inc(PixelPtr, PtrUInt(LineY) * Entry^.BytesPerLine + PtrUInt(x));
            GrayVal := gByteToUnitSingle[PixelPtr^];
            r := GrayVal;
            g := GrayVal;
            b := GrayVal;
            a := 0;
            Exit;
          end;
        end;
      end;
      {$ENDIF}
      {$IFDEF LINUX}
      Row := PByteArray(Bmp.RawImage.GetLineStart(y));
      {$ENDIF}
      if Bmp.PixelFormat = pf32bit then
      begin
        {$IFNDEF LINUX}
        Row := Bmp.ScanLine[y];
        {$ENDIF}
        b := Row^[4 * x] / 255;
        g := Row^[4 * x + 1] / 255;
        r := Row^[4 * x + 2] / 255;
        a := Row^[4 * x + 3] / 255;
      end
      else
      begin
        {$IFDEF LINUX}
        b := Row^[3 * x] * (1 / 255);
        g := Row^[3 * x + 1] * (1 / 255);
        r := Row^[3 * x + 2] * (1 / 255);
        a := 0;
        {$ELSE}
        Color := Graphics.ColorToRGB(Bmp.Canvas.Pixels[x, y]);
        r := OSWCrossPlatform.GetRValue(Color) / 255;
        g := OSWCrossPlatform.GetGValue(Color) / 255;
        b := OSWCrossPlatform.GetBValue(Color) / 255;
        a := OSWCrossPlatform.GetAValue(Color) / 255;
        {$ENDIF}
      end;
    end;
  except
  end;
end;
{ @end $610750 }

{ @routine $6108D0 DScriptGetHardwareCPUInfo }
procedure DScriptGetHardwareCPUInfo(var cpuvendor: AnsiString; var mmx, sse, sse2, sse3, sse4,
  htt, amdmmx, _3dnow, _3dnow2: Boolean; var numlogproc, numcores, maxmhz, curmhz: Integer); stdcall;
var
  LogicalProcessors, Cores, MaximumMhz, CurrentMhz: Cardinal;
begin
  GetHardwareCPUInfo(cpuvendor, mmx, sse, sse2, sse3, sse4, htt, amdmmx, _3dnow,
    _3dnow2, LogicalProcessors, Cores, MaximumMhz, CurrentMhz);
  numlogproc := LogicalProcessors;
  numcores := Cores;
  maxmhz := MaximumMhz;
  curmhz := CurrentMhz;
end;
{ @end $6108D0 }

{ @routine $610938 DScriptGetHardwareRAMInfo }
procedure DScriptGetHardwareRAMInfo(var totalphys, availphys, totalvirt, availvirt: Integer); stdcall;
var
  TotalPhysical, AvailablePhysical, TotalVirtual, AvailableVirtual: Int64;
begin
  GetHardwareRAMInfo(TotalPhysical, AvailablePhysical, TotalVirtual, AvailableVirtual);
  totalphys := TotalPhysical div 1024;
  availphys := AvailablePhysical div 1024;
  totalvirt := TotalVirtual div 1024;
  availvirt := AvailableVirtual div 1024;
end;
{ @end $610938 }

{ @routine $6109B4 DScriptGetWin32VideoControllerInfo }
procedure DScriptGetWin32VideoControllerInfo(const parser: Integer); stdcall;
{$IFDEF LINUX}
begin
{$ELSE}
var
  Enumerator: IEnumVariant;
  Fetched: LongWord;
  Locator, Services, Controllers, Controller: OleVariant;
  Root, Node: TOSWParserStruct;
begin
  try
    CoInitialize(nil);
    try
      {$IFDEF CPUX86_64}{$IFDEF FPC}
      Root := DMScript.GetParserStructByHandle(parser);
      if Root = nil then Exit;
      {$ELSE}
      Root := TOSWParserStruct(PtrInt(parser));
      {$ENDIF}{$ELSE}
      Root := TOSWParserStruct(PtrInt(parser));
      {$ENDIF}
      Locator := CreateOleObject('WbemScripting.SWbemLocator');
      Services := Locator.ConnectServer('localhost', 'root\CIMV2', '', '');
      Controllers := Services.ExecQuery(
        'SELECT Name,DeviceID,PNPDeviceID,AdapterRAM,Availability,Status,ConfigManagerErrorCode,' +
        'DriverDate,DriverVersion,InstalledDisplayDrivers,VideoProcessor FROM Win32_VideoController',
        'WQL', $20);
      Enumerator := IUnknown(Controllers._NewEnum) as IEnumVariant;
      while Enumerator.Next(1, Controller, Fetched) = 0 do
      begin
        Node := Root.AddChild('*');
        Node.WriteAsString('Name', Controller.Name);
        Node.WriteAsString('DeviceID', Controller.DeviceID);
        Node.WriteAsString('PNPDeviceID', Controller.PNPDeviceID);
        Node.WriteAsString('AdapterRAM', Controller.AdapterRAM);
        Node.WriteAsString('Availability', Controller.Availability);
        Node.WriteAsString('Status', Controller.Status);
        Node.WriteAsString('ConfigManagerErrorCode', Controller.ConfigManagerErrorCode);
        Node.WriteAsString('DriverDate', Controller.DriverDate);
        Node.WriteAsString('DriverVersion', Controller.DriverVersion);
        Node.WriteAsString('InstalledDisplayDrivers', Controller.InstalledDisplayDrivers);
        Node.WriteAsString('VideoProcessor', Controller.VideoProcessor);
        Controller := Unassigned;
      end;
    finally
      CoUninitialize;
    end;
  except
  end;
{$ENDIF}
end;
{ @end $6109B4 }

{ @routine $61121C DScriptGetApplicationFileName }
function DScriptGetApplicationFileName: AnsiString; stdcall;
begin
  Result := Application.ExeName;
end;
{ @end $61121C }

{ @routine $611234 DScriptWindowsRegistryReadString }
function DScriptWindowsRegistryReadString(root: Integer; const key: AnsiString; const name: AnsiString): AnsiString; stdcall;
begin
  Result := {$IFDEF LINUX}''{$ELSE}ReadRootRegistryString(root, key, name){$ENDIF};
end;
{ @end $611234 }

{ @routine $611250 DScriptIsAppInDEPExceptionList }
function DScriptIsAppInDEPExceptionList: Boolean; stdcall;
begin
  Result := {$IFDEF LINUX}False{$ELSE}gIsAppInDEPExceptionList{$ENDIF};
end;
{ @end $611250 }

{ @routine $611258 DScriptGetSystemDEPPolicy }
function DScriptGetSystemDEPPolicy: Integer; stdcall;
begin
  Result := {$IFDEF LINUX}0{$ELSE}gSystemDEPPolicy{$ENDIF};
end;
{ @end $611258 }

{ @routine $611260 DScriptGetProcessDEPEnabled }
function DScriptGetProcessDEPEnabled: Boolean; stdcall;
begin
  Result := {$IFDEF LINUX}False{$ELSE}gProcessDEPEnabled{$ENDIF};
end;
{ @end $611260 }

{ @routine $611268 DScriptGetDEPExcepted }
function DScriptGetDEPExcepted: Boolean; stdcall;
begin
  Result := {$IFDEF LINUX}False{$ELSE}gDEPExcepted{$ENDIF};
end;
{ @end $611268 }

{ @routine $611270 DScriptGetVirtualProtectFails }
function DScriptGetVirtualProtectFails: Integer; stdcall;
begin
  Result := gVirtualProtectFails;
end;
{ @end $611270 }

{ @routine $611278 DScriptGetProcessID }
function DScriptGetProcessID(const processname: AnsiString; var processid: Integer): Boolean; stdcall;
{$IFDEF LINUX}
begin
  Result := False;
{$ELSE}
var
  Snapshot: THandle;
  Entry: TProcessEntry32;
begin
  Result := False;
  try
    Snapshot := CreateToolhelp32Snapshot(TH32CS_SNAPPROCESS, 0);
    if Snapshot = 0 then Exit;
    try
      Entry.dwSize := SizeOf(Entry);
      if not Process32First(Snapshot, Entry) then Exit;
      repeat
        if AnsiSameText(Entry.szExeFile, processname) then
        begin
          processid := Entry.th32ProcessID;
          Result := True;
          Break;
        end;
      until not Process32Next(Snapshot, Entry);
    finally
      CloseHandle(Snapshot);
    end;
  except
  end;
{$ENDIF}
end;
{ @end $611278 }

{ @routine $6113A8 DScriptIsProcessesExist }
function DScriptIsProcessesExist(const processes, delimiter: AnsiString; usage: Integer): Boolean; stdcall;
{$IFDEF LINUX}
begin
  Result := False;
{$ELSE}
var
  ProcessName: AnsiString;
  Snapshot: THandle;
  Entry: TProcessEntry32;
  I, Count: Integer;
begin
  Result := False;
  try
    Snapshot := CreateToolhelp32Snapshot(TH32CS_SNAPPROCESS, 0);
    if Snapshot = 0 then Exit;
    try
      Entry.dwSize := SizeOf(Entry);
      if not Process32First(Snapshot, Entry) then Exit;
      I := 0;
      Count := GetDelimiterStringCount(processes, delimiter[1], '"');
      if Count > 0 then
        ProcessName := GetDelimiterStringByIndex(processes, delimiter[1], '"', I)
      else
        ProcessName := processes;
      repeat
        repeat
          if AnsiSameText(Entry.szExeFile, ProcessName) or
             ((usage > 0) and (Entry.cntUsage > usage)) then
          begin
            Result := True;
            Break;
          end;
        until not Process32Next(Snapshot, Entry);
        Inc(I);
        ProcessName := GetDelimiterStringByIndex(processes, delimiter[1], '"', I);
      until I >= Count;
    finally
      CloseHandle(Snapshot);
    end;
  except
  end;
{$ENDIF}
end;
{ @end $6113A8 }

{ @routine $611554 DScriptProcessesToParserStruct }
procedure DScriptProcessesToParserStruct(const parser: Integer); stdcall;
{$IFDEF LINUX}
begin
{$ELSE}
var
  Snapshot: THandle;
  Entry: TProcessEntry32;
  Node: TOSWParserStruct;
  {$IFDEF CPUX86_64}{$IFDEF FPC}
  Root: TOSWParserStruct;
  {$ENDIF}{$ENDIF}
begin
  try
    {$IFDEF CPUX86_64}{$IFDEF FPC}
    Root := DMScript.GetParserStructByHandle(parser);
    if Root = nil then Exit;
    {$ENDIF}{$ENDIF}
    Snapshot := CreateToolhelp32Snapshot(TH32CS_SNAPPROCESS, 0);
    if Snapshot = 0 then Exit;
    try
      Entry.dwSize := SizeOf(Entry);
      if not Process32First(Snapshot, Entry) then Exit;
      repeat
        {$IFDEF CPUX86_64}{$IFDEF FPC}
        Node := Root.AddChild('*');
        {$ELSE}
        Node := TOSWParserStruct(PtrInt(parser)).AddChild('*');
        {$ENDIF}{$ELSE}
        Node := TOSWParserStruct(PtrInt(parser)).AddChild('*');
        {$ENDIF}
        Node.Value := Format('%s %d', [PChar(@Entry.szExeFile), Entry.cntUsage]);
      until not Process32Next(Snapshot, Entry);
    finally
      CloseHandle(Snapshot);
    end;
  except
  end;
{$ENDIF}
end;
{ @end $611554 }

{ @routine $6116C0 DScriptGetProcessMemoryInfo }
function DScriptGetProcessMemoryInfo: Integer; stdcall;
begin
  {$IFNDEF LINUX}
  Result := Integer(MemoryUsed div 1024);
  {$ENDIF}
end;
{ @end $6116C0 }

{ @routine $6116D4 DScriptCanSupportPerMonitorDpi }
function DScriptCanSupportPerMonitorDpi(autoenable: Boolean): Boolean; stdcall;
begin
  Result := {$IFDEF LINUX}False{$ELSE}IsPerMonitorDpiAware(autoenable){$ENDIF};
end;
{ @end $6116D4 }

{ @routine $6116E4 DScriptCanSupportOldDpiAwareness }
function DScriptCanSupportOldDpiAwareness(autoenable: Boolean): Boolean; stdcall;
begin
  Result := {$IFDEF LINUX}False{$ELSE}IsSystemDpiAware(autoenable){$ENDIF};
end;
{ @end $6116E4 }

{ @routine $6116F4 DScriptIsWindows81OrLater }
function DScriptIsWindows81OrLater: Boolean; stdcall;
begin
  Result := {$IFDEF LINUX}False{$ELSE}IsWindows81OrLater{$ENDIF};
end;
{ @end $6116F4 }

{ @routine $6116FC DScriptGetPrimaryMonitorDPI }
function DScriptGetPrimaryMonitorDPI: Integer; stdcall;
begin
  Result := {$IFDEF LINUX}0{$ELSE}PrimaryMonitorDpi{$ENDIF};
end;
{ @end $6116FC }

{ @routine $611704 DScriptGetWindowMonitorDPI }
function DScriptGetWindowMonitorDPI: Integer; stdcall;
begin
  Result := {$IFDEF LINUX}0{$ELSE}WindowMonitorDpi(DMScript.FProject.FViewer.GetHandle){$ENDIF};
end;
{ @end $611704 }

{ @routine $61171C DScriptGetMonitorDPIFromPoint }
function DScriptGetMonitorDPIFromPoint(screenx, screeny: Integer): Integer; stdcall;
var
  Point: TPoint;
begin
  {$IFDEF LINUX}
  Result := 0;
  {$ELSE}
  Point.X := screenx;
  Point.Y := screeny;
  Result := MonitorDpiAtPoint(Point);
  {$ENDIF}
end;
{ @end $61171C }

{ @routine $61173C DScriptGetLastOSError }
function DScriptGetLastOSError: Integer; stdcall;
begin
  Result := {$IFDEF LINUX}SysUtils.GetLastOSError{$ELSE}GetLastError{$ENDIF};
end;
{ @end $61173C }

{ @routine $611744 DScriptGetOSErrorMessage }
function DScriptGetOSErrorMessage(code: Integer): AnsiString; stdcall;
begin
  Result := SysErrorMessage(code);
end;
{ @end $611744 }

{ @routine $611758 DScriptLoadLibrary }
function DScriptLoadLibrary(const libname: AnsiString): Integer; stdcall;
begin
  try
    {$IFDEF CPUX86_64}{$IFDEF FPC}
    Result := ScriptPtrToHandle(Pointer({$IFDEF LINUX}DynLibs{$ELSE}Windows{$ENDIF}.LoadLibrary(PChar(libname))));
    {$ELSE}
    Result := PtrInt({$IFDEF LINUX}DynLibs{$ELSE}Windows{$ENDIF}.LoadLibrary(PChar(libname)));
    {$ENDIF}{$ELSE}
    Result := PtrInt({$IFDEF LINUX}DynLibs{$ELSE}Windows{$ENDIF}.LoadLibrary(PChar(libname)));
    {$ENDIF}
  except
    Result := 0;
  end;
end;
{ @end $611758 }

{ @routine $61179C DScriptFreeLibrary }
function DScriptFreeLibrary(handle: Integer): Boolean; stdcall;
{$IFDEF CPUX86_64}{$IFDEF FPC}
var
  LibPtr: Pointer;
{$ENDIF}{$ENDIF}
begin
  try
    {$IFDEF CPUX86_64}{$IFDEF FPC}
    LibPtr := ScriptHandleToPtr(handle);
    if LibPtr <> nil then
    begin
      ScriptUnregisterHandle(handle);
      {$IFDEF LINUX}DynLibs{$ELSE}Windows{$ENDIF}.FreeLibrary(THandle(PtrUInt(LibPtr)));
    end;
    {$ELSE}
    if handle <> 0 then {$IFDEF LINUX}DynLibs{$ELSE}Windows{$ENDIF}.FreeLibrary(THandle(PtrUInt(handle)));
    {$ENDIF}{$ELSE}
    if handle <> 0 then {$IFDEF LINUX}DynLibs{$ELSE}Windows{$ENDIF}.FreeLibrary(THandle(PtrUInt(handle)));
    {$ENDIF}
    Result := True;
  except
    Result := False;
  end;
end;
{ @end $61179C }

{ @routine $6117E0 DScriptGetProcAddress }
function DScriptGetProcAddress(handle: Integer; const funcname: AnsiString; var addr: Pointer): Boolean; stdcall;
{$IFDEF CPUX86_64}{$IFDEF FPC}
var
  LibPtr: Pointer;
{$ENDIF}{$ENDIF}
begin
  try
    {$IFDEF CPUX86_64}{$IFDEF FPC}
    LibPtr := ScriptHandleToPtr(handle);
    if LibPtr <> nil then
    begin
      addr := {$IFDEF LINUX}DynLibs{$ELSE}Windows{$ENDIF}.GetProcAddress(THandle(PtrUInt(LibPtr)), PChar(funcname));
      Result := True;
    end
    {$ELSE}
    if handle <> 0 then
    begin
      addr := {$IFDEF LINUX}DynLibs{$ELSE}Windows{$ENDIF}.GetProcAddress(THandle(PtrUInt(handle)), PChar(funcname));
      Result := True;
    end
    {$ENDIF}{$ELSE}
    if handle <> 0 then
    begin
      addr := {$IFDEF LINUX}DynLibs{$ELSE}Windows{$ENDIF}.GetProcAddress(THandle(PtrUInt(handle)), PChar(funcname));
      Result := True;
    end
    {$ENDIF}
    else
    begin
      addr := nil;
      Result := False;
    end;
  except
    addr := nil;
    Result := False;
  end;
end;
{ @end $6117E0 }

{ @routine $611844 DScriptAddProcAddress }
function DScriptAddProcAddress(handle: Integer; const funcname, funcargsdesc: AnsiString): Boolean; stdcall;
var
  Address: Pointer;
  {$IFDEF CPUX86_64}{$IFDEF FPC}
  LibPtr: Pointer;
  {$ENDIF}{$ENDIF}
begin
  try
    {$IFDEF CPUX86_64}{$IFDEF FPC}
    LibPtr := ScriptHandleToPtr(handle);
    if LibPtr <> nil then
    begin
      Address := {$IFDEF LINUX}DynLibs{$ELSE}Windows{$ENDIF}.GetProcAddress(THandle(PtrUInt(LibPtr)), PChar(funcname));
    {$ELSE}
    if handle <> 0 then
    begin
      Address := {$IFDEF LINUX}DynLibs{$ELSE}Windows{$ENDIF}.GetProcAddress(THandle(PtrUInt(handle)), PChar(funcname));
    {$ENDIF}{$ELSE}
    if handle <> 0 then
    begin
      Address := {$IFDEF LINUX}DynLibs{$ELSE}Windows{$ENDIF}.GetProcAddress(THandle(PtrUInt(handle)), PChar(funcname));
    {$ENDIF}
      if Assigned(Address) then
      begin
        if not DScriptIsFunctionExists(funcargsdesc) then
          Result := DMScript.CreateFunction(funcargsdesc, Address) <> nil
        else
          Result := True;
      end
      else
        Result := False;
    end
    else
      Result := False;
  except
    Result := False;
  end;
end;
{ @end $611844 }

{ @routine $6118C4 DScriptCreateFunction }
function DScriptCreateFunction(const funcargsdesc: AnsiString; const addr: Pointer): Boolean; stdcall;
begin
  try
    if not DScriptIsFunctionExists(funcargsdesc) then
      Result := DMScript.CreateFunction(funcargsdesc, addr) <> nil
    else
      Result := True;
  except
    Result := False;
  end;
end;
{ @end $6118C4 }

{ @routine $611920 DScriptIsFunctionExists }
function DScriptIsFunctionExists(const funcargsdesc: AnsiString): Boolean; stdcall;
var
  Tokenizer: TDSPasTokenizer;
  Name: AnsiString;
begin
  Tokenizer := TDSPasTokenizer.Create;
  Tokenizer.Start(funcargsdesc);
  Tokenizer.Execute;
  if (Tokenizer.TestExecute(tkwFunction) or Tokenizer.TestExecute(tkwProcedure)) and Tokenizer.TestExecute(ttName) then
    Name := Tokenizer.PasPrevious.Text
  else
    Name := '';
  Result := (Name <> '') and Assigned(DMScript.GetFunction(Name));
  Tokenizer.Free;
end;
{ @end $611920 }

{ @routine $6119E0 DScriptRemoveFunction }
function DScriptRemoveFunction(const funcargsdesc: AnsiString): Boolean; stdcall;
var
  Name: AnsiString;
  Entry: TDSFunction;
  Tokenizer: TDSPasTokenizer;
begin
  try
    Tokenizer := TDSPasTokenizer.Create;
    Tokenizer.Start(funcargsdesc);
    Tokenizer.Execute;
    if (Tokenizer.TestExecute(tkwFunction) or Tokenizer.TestExecute(tkwProcedure)) and Tokenizer.TestExecute(ttName) then
      Name := Tokenizer.PasPrevious.Text
    else
      Name := '';
    Entry := DMScript.GetFunction(Name);
    if Assigned(Entry) then
      Result := DMScript.RemoveFunction(Entry) >= 0
    else
      Result := False;
    Tokenizer.Free;
  except
    Result := False;
  end;
end;
{ @end $6119E0 }

procedure InitMiscFastTables;
var
  I: Integer;
  {$IFDEF MISC_WIN64_FAST}
  CPInfo: TCPInfo;
  {$ENDIF}
begin
  for I := 0 to 255 do
  begin
    gSmallIntStr[I] := IntToStr(I);
    {$IFDEF FPC}
    gByteToUnitSingle[I] := I / 255;
    {$ENDIF}
    {$IFDEF MISC_WIN64_FAST}
    if (I >= Ord('A')) and (I <= Ord('Z')) then
      gAsciiLowerLUT[I] := Byte(I + 32)
    else
      gAsciiLowerLUT[I] := Byte(I);
    if (I >= Ord('a')) and (I <= Ord('z')) then
      gAsciiUpperLUT[I] := Byte(I - 32)
    else
      gAsciiUpperLUT[I] := Byte(I);
    {$ENDIF}
  end;
  {$IFDEF MISC_WIN64_FAST}
  for I := -16 to 4095 do
    gIntStrCache[I] := IntToStr(I);
  gBoolStrTrue := BoolToStr(True, True);
  gBoolStrFalse := BoolToStr(False, True);
  FillChar(CPInfo, SizeOf(CPInfo), 0);
  gIsSingleByteCodePage := GetCPInfo(CP_ACP, CPInfo) and (CPInfo.MaxCharSize = 1);
  {$ENDIF}
  {$IFDEF FPC}
  MiscBmpCacheClear;
  {$ENDIF}
end;

// @unit-initialization $611B68
// @unit-finalization $611AD0
initialization
  RandomExtKey := $AB2A51;
  InitMiscFastTables;
finalization
  {$IFDEF MISC_WIN64_FAST}
  MiscFreeSpatialScratch;
  {$ENDIF}
  {$IFDEF FPC}
  MiscBmpCacheClear;
  {$ENDIF}
end.
