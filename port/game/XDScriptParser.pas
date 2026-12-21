unit XDScriptParser;
{$I oc3.inc}

{ Script API of the parser structures (TOSWParserStruct trees): the native unit XDScriptParser (code
  0x006E7CEC..0x006EB487). RegisterUnit (0x006E7CEC) registers 85 native functions with the script unit through
  TDSUnit slot $30 (Sub_0051A78C) with the original declaration strings in the original order; the script engine
  calls each DScript* function (stdcall). The active parser is TXDMScript.F74, the script root parser F70.
  Translated from this repository's decomp/ recovery and the disassembly of the game binary.
  PORT: script handles are object references kept in a script Integer, exactly as in the 32-bit original. }

interface

uses Classes, SysUtils, dsUnit;

function RegisterUnit(AUnit: TDSUnit): Boolean;
function Sub_006E7CEC(AUnit: TDSUnit): Boolean; inline;
{ f5: called directly by frmConfig (as in the game) }
function DScriptParserCreate(const aparser: AnsiString): Integer; stdcall;
procedure DScriptParserFreeByHandle(const aparser: Integer); stdcall;
function DScriptParserGetCountByHandle(handle: Integer): Integer; stdcall;
function DScriptParserGetIntValueByKey(const akey: AnsiString): Integer; stdcall;
function DScriptParserGetValueByKey(const akey: AnsiString): AnsiString; stdcall;
function DScriptParserSelectByHandle(const aparser: Integer): Integer; stdcall;
function DScriptParserSelectByHandleByIndex(const aparser: Integer; index: Integer): Integer; stdcall;

implementation

uses
  D7StrFloat, Math, OSWGeometry, OSWPersistentClasses, OSWSerializer, OSWApplicationFileIO, XDMScript, XProject, XMap,
  XRecordManager, XUserProfile, XStateMachine, XGameObject, XGroup, XPlayer, XDScriptMisc;

function Script: TXDMScript; inline;
begin
  Result := XDMScript.Sub_00705944;
end;

function HandleOf(Obj: TObject): Integer; inline;
begin
  Result := Integer(PtrInt(Obj));
end;

function Obj(H: Integer): TObject; inline;
begin
  Result := TObject(PtrInt(H));
end;

function PS(H: Integer): TOSWParserStruct; inline;
begin
  Result := TOSWParserStruct(PtrInt(H));
end;

{ handle validated as a parser structure (TXDMScript.Sub_0070643C) }
function Valid(H: Integer): Boolean; inline;
begin
  Result := Script.Sub_0070643C(Obj(H)) <> nil;
end;

function Active: TOSWParserStruct; inline;
begin
  Result := Script.F74;
end;

{ index check of the by-index getters/setters: index >= 0 and index < Count of the active parser }
function ActiveIndexOk(Index: Integer): Boolean; inline;
begin
  Result := (Script.F74 <> nil) and (Index >= 0) and (Index < Script.F74.Sub_008959B0);
end;

{ the wide string register index (clamped 0..255 by Sub_004A6E54) }
function WArg(Arg: Integer): Integer; inline;
begin
  Result := OSWGeometry.Sub_004A6E54(Arg, 0, 255);
end;

{ 0x006E9C60 }
function DScriptParserCreate(const aparser: AnsiString): Integer; stdcall;
begin
  if aparser <> '' then
  begin
    Script.F74 := Script.F70.Sub_00895430(aparser);
    Script.F74.Sub_00895878;
  end
  else
    Script.F74 := nil;
  Result := HandleOf(Script.F74);
end;

{ 0x006E9CAC }
procedure DScriptParserClearByHandle(const aparser: Integer); stdcall;
begin
  if Valid(aparser) then
    PS(aparser).Sub_00895878;
end;

{ 0x006E9CD0 }
procedure DScriptParserFree(const aparser: AnsiString); stdcall;
var
  P: TOSWParserStruct;
begin
  P := Script.F70.Sub_008959F8(aparser);
  if P <> nil then
  begin
    if P = Script.F74 then
      Script.F74 := nil;
    P.Free;
  end;
end;

{ 0x006E9D0C }
procedure DScriptParserFreeByHandle(const aparser: Integer); stdcall;
begin
  if Valid(aparser) then
  begin
    if Script.F74 = PS(aparser) then
      Script.F74 := nil;
    PS(aparser).Free;
  end;
end;

{ 0x006E9D4C }
procedure DScriptParserFreeAll; stdcall;
begin
  Script.F70.Sub_00895878;
  Script.F74 := nil;
end;

{ 0x006E9D64 }
function DScriptParserSelectMap: Integer; stdcall;
begin
  Script.F74 := TOSWParserStruct(Script.F4C.FMap.FParserSelectMap);
  Result := HandleOf(Script.F74);
end;

{ 0x006E9D88 }
function DScriptParserSelectUser: Integer; stdcall;
begin
  Script.F74 := Script.F4C.FUserProfile.FUserStruct;
  Result := HandleOf(Script.F74);
end;

{ 0x006E9DAC }
function DScriptParserSelectRecordManager: Integer; stdcall;
begin
  Script.F74 := TOSWParserStruct(Script.F4C.FRecordManager.FParserSelectRecordManager);
  Result := HandleOf(Script.F74);
end;

{ 0x006E9DD0 }
function DScriptParserSelectCurrentStateMachine: Integer; stdcall;
begin
  Script.F74 := Script.F50.FStack.FParserStruct;
  Result := HandleOf(Script.F74);
end;

{ 0x006E9DF4 }
function DScriptParserSelectGameObject(const gohandle: Integer): Integer; stdcall;
var
  GO: TXGameObject;
begin
  GO := TXGameObject(Script.Sub_00706090(Obj(gohandle)));
  if GO <> nil then
    Script.F74 := GO.Sub_007C32EC.FStack.FParserStruct
  else
    Script.F74 := nil;
  Result := HandleOf(Script.F74);
end;

{ 0x006E9E3C }
function DScriptParserSelectGroup(const grhandle: Integer): Integer; stdcall;
var
  G: TXGroup;
begin
  G := TXGroup(Script.Sub_007060D8(grhandle));
  if G <> nil then
    Script.F74 := G.FStateMachine.FStack.FParserStruct
  else
    Script.F74 := nil;
  Result := HandleOf(Script.F74);
end;

{ 0x006E9E80 }
function DScriptParserSelectPlayer(const plhandle: Integer): Integer; stdcall;
var
  P: TXPlayer;
begin
  P := TXPlayer(Script.Sub_00706180(Obj(plhandle)));
  if P <> nil then
    Script.F74 := P.FStateMachine.FStack.FParserStruct
  else
    Script.F74 := nil;
  Result := HandleOf(Script.F74);
end;

{ 0x006E9EC4 }
function DScriptParserCreateCurrentStateMachine: Integer; stdcall;
begin
  Script.F74 := Script.F50.FStack.Sub_00866120;
  Result := HandleOf(Script.F74);
end;

{ 0x006E9EEC }
function DScriptParserCreateGameObject(const gohandle: Integer): Integer; stdcall;
var
  GO: TXGameObject;
begin
  GO := TXGameObject(Script.Sub_00706090(Obj(gohandle)));
  if GO <> nil then
    Script.F74 := GO.Sub_007C32EC.FStack.Sub_00866120
  else
    Script.F74 := nil;
  Result := HandleOf(Script.F74);
end;

{ 0x006E9F38 }
function DScriptParserCreateGroup(const grhandle: Integer): Integer; stdcall;
var
  G: TXGroup;
begin
  G := TXGroup(Script.Sub_007060D8(grhandle));
  if G <> nil then
  begin
    Script.F74 := G.FStateMachine.FStack.Sub_00866120;
    Script.F74.Sub_00895878;  { only the group variant clears the created structure }
  end
  else
    Script.F74 := nil;
  Result := HandleOf(Script.F74);
end;

{ 0x006E9F8C }
function DScriptParserCreatePlayer(const plhandle: Integer): Integer; stdcall;
var
  P: TXPlayer;
begin
  P := TXPlayer(Script.Sub_00706180(Obj(plhandle)));
  if P <> nil then
    Script.F74 := P.FStateMachine.FStack.Sub_00866120
  else
    Script.F74 := nil;
  Result := HandleOf(Script.F74);
end;

{ 0x006E9FD4 }
procedure DScriptParserFreeCurrentStateMachine; stdcall;
begin
  Script.F50.FStack.Sub_00866140;
end;

{ 0x006E9FE8 }
procedure DScriptParserFreeGameObject(const gohandle: Integer); stdcall;
var
  GO: TXGameObject;
begin
  GO := TXGameObject(Script.Sub_00706090(Obj(gohandle)));
  if GO <> nil then
    GO.Sub_007C32EC.FStack.Sub_00866140;
end;

{ 0x006EA014 }
procedure DScriptParserFreeGroup(const grhandle: Integer); stdcall;
var
  G: TXGroup;
begin
  G := TXGroup(Script.Sub_007060D8(grhandle));
  if G <> nil then
    G.FStateMachine.FStack.Sub_00866140;
end;

{ 0x006EA038 }
procedure DScriptParserFreePlayer(const plhandle: Integer); stdcall;
var
  P: TXPlayer;
begin
  P := TXPlayer(Script.Sub_00706180(Obj(plhandle)));
  if P <> nil then
    P.FStateMachine.FStack.Sub_00866140;
end;

{ 0x006EA05C }
function DScriptParserSelectStateMachineByHandle(const handle: Integer): Integer; stdcall;
begin
  { the handle is not validated in the original }
  Script.F74 := TXStateMachine(Obj(handle)).FStack.FParserStruct;
  Result := HandleOf(Script.F74);
end;

{ 0x006EA080 }
function DScriptParserCreateStateMachineByHandle(const handle: Integer): Integer; stdcall;
begin
  Script.F74 := TXStateMachine(Obj(handle)).FStack.Sub_00866120;
  Result := HandleOf(Script.F74);
end;

{ 0x006EA0A8 }
procedure DScriptParserFreeStateMachineByHandle(const handle: Integer); stdcall;
begin
  TXStateMachine(Obj(handle)).FStack.Sub_00866140;
end;

{ 0x006EA0BC }
function DScriptParserSelectByKey(const aparser: AnsiString): Integer; stdcall;
begin
  Script.F74 := Script.F70.Sub_008959F8(aparser);
  Result := HandleOf(Script.F74);
end;

{ 0x006EA0E8 }
function DScriptParserSelectByHandle(const aparser: Integer): Integer; stdcall;
begin
  if Valid(aparser) then
    Script.F74 := PS(aparser)
  else
    Script.F74 := nil;
  Result := HandleOf(Script.F74);
end;

{ 0x006EA120 }
function DScriptParserSelectByHandleByKey(const aparser: Integer; const akey: AnsiString): Integer; stdcall;
begin
  if Valid(aparser) then
  begin
    Script.F74 := PS(aparser);
    Script.F74 := Script.F74.Sub_008959F8(akey);
  end
  else
    Script.F74 := nil;
  Result := HandleOf(Script.F74);
end;

{ 0x006EA174 }
function DScriptParserSelectByHandleByIndex(const aparser: Integer; index: Integer): Integer; stdcall;
begin
  if Valid(aparser) then
  begin
    Script.F74 := PS(aparser);
    { the original compares the index zero-extended against the signed count (64-bit compare) }
    if Int64(Cardinal(index)) < Int64(Script.F74.Sub_008959B0) then
      Script.F74 := Script.F74.Sub_00895D5C(index)
    else
      Script.F74 := nil;
  end
  else
    Script.F74 := nil;
  Result := HandleOf(Script.F74);
end;

{ 0x006EA1FC }
function DScriptParserCopyFromByKey(const aparser: AnsiString): Boolean; stdcall;
var
  S: TOSWParserStruct;
begin
  Result := False;
  if Script.F74 = nil then Exit;
  S := Script.F70.Sub_008959F8(aparser);
  if S = nil then Exit;
  Script.F74.Sub_00895878;
  Script.F74.Sub_00898270(S, True);
  Result := True;
end;

{ 0x006EA24C }
function DScriptParserCopyToByKey(const aparser: AnsiString): Boolean; stdcall;
var
  S: TOSWParserStruct;
begin
  Result := False;
  if Script.F74 = nil then Exit;
  S := Script.F70.Sub_008959F8(aparser);
  if S = nil then Exit;
  S.Sub_00895878;
  S.Sub_00898270(Script.F74, True);
  Result := True;
end;

{ 0x006EA298 }
function DScriptParserCopyFromByHandle(const aparser: Integer): Boolean; stdcall;
begin
  Result := False;
  if Script.F74 = nil then Exit;
  if not Valid(aparser) then Exit;
  Script.F74.Sub_00895878;
  Script.F74.Sub_00898270(PS(aparser), True);
  Result := True;
end;

{ 0x006EA2E8 }
function DScriptParserCopyToByHandle(const aparser: Integer): Boolean; stdcall;
begin
  Result := False;
  if Script.F74 = nil then Exit;
  if not Valid(aparser) then Exit;
  PS(aparser).Sub_00895878;
  PS(aparser).Sub_00898270(Script.F74, True);
  Result := True;
end;

{ 0x006EA334 }
function DScriptParserSaveToFile(const afilename: AnsiString): Boolean; stdcall;
var
  PX: TOSWParserEx;
begin
  Result := False;
  if Script.F74 = nil then Exit;
  PX := TOSWParserEx.Create;
  try
    PX.Sub_00899DBC(nil, '', '', '').Sub_00898270(Script.F74, True);
    PX.Sub_0089940C(afilename);
    Result := True;
  finally
    PX.Free;
  end;
end;

{ 0x006EA3BC }
function DScriptParserLoadFromFile(const afilename: AnsiString): Boolean; stdcall;
var
  PX: TOSWParserEx;
begin
  Result := False;
  if Script.F74 = nil then Exit;
  PX := TOSWParserEx.Create;
  try
    Script.F74.Sub_00895878;
    if PX.Sub_008990CC(afilename) then
    begin
      if PX.Sub_0089909C > 0 then
        Script.F74.Sub_00898270(PX.Sub_008990A4(0), True);
      Result := True;
    end;
  finally
    PX.Free;
  end;
end;

{ 0x006EA460 }
function DScriptParserSaveToFileByHandle(const parser: Integer; const filename: AnsiString): Boolean; stdcall;
var
  PX: TOSWParserEx;
begin
  Result := False;
  if not Valid(parser) then Exit;
  PX := TOSWParserEx.Create;
  try
    PX.Sub_00899DBC(nil, '', '', '').Sub_00898270(PS(parser), True);
    PX.Sub_0089940C(filename);
    Result := True;
  finally
    PX.Free;
  end;
end;

{ 0x006EA4EC }
function DScriptParserLoadFromFileByHandle(const parser: Integer; const filename: AnsiString): Boolean; stdcall;
var
  PX: TOSWParserEx;
begin
  Result := False;
  if not Valid(parser) then Exit;
  PX := TOSWParserEx.Create;
  try
    PS(parser).Sub_00895878;
    if PX.Sub_008990CC(filename) then
    begin
      if PX.Sub_0089909C > 0 then
        PS(parser).Sub_00898270(PX.Sub_008990A4(0), True);
      Result := True;
    end;
  finally
    PX.Free;
  end;
end;

{ 0x006EA590 }
function DScriptParserGetFilesInRoot(const aroot: AnsiString): Boolean; stdcall;
var
  List: TStringList;
  I, N: Integer;
  V: AnsiString;
begin
  Result := False;
  if Script.F74 = nil then Exit;
  Script.F74.Sub_00895878;
  List := TStringList.Create;
  { TXDMScript.Sub_0070ADAC: the file list of disk and archives (OSWApplicationFileIO.Sub_004C36D8) }
  OSWApplicationFileIO.Sub_004C36D8(aroot, List);
  N := List.Count;
  for I := 0 to N - 1 do
  begin
    V := List[I];
    Script.F74.Sub_008971C4(IntToStr(I), V);
  end;
  List.Free;
  Result := True;
end;

{ 0x006EA660 }
procedure DScriptParserSetValueByKey(const akey: AnsiString; const avalue: AnsiString); stdcall;
begin
  if Script.F74 <> nil then
    Script.F74.Sub_008971C4(akey, avalue);
end;

{ 0x006EA688 }
procedure DScriptParserSetWideValueByKey(const akey: AnsiString; avaluearg: Integer); stdcall;
var
  W: Integer;
begin
  W := WArg(avaluearg);
  if Script.F74 <> nil then
    Script.F74.Sub_00897250(akey, Var_009044D0[W]);
end;

{ 0x006EA6C8 }
procedure DScriptParserSetIntValueByKey(const akey: AnsiString; const avalue: Integer); stdcall;
begin
  if Script.F74 <> nil then
    Script.F74.Sub_008970B0(akey, avalue);
end;

{ 0x006EA6F0 }
procedure DScriptParserSetFloatValueByKey(const akey: AnsiString; const avalue: Single); stdcall;
begin
  if Script.F74 <> nil then
    Script.F74.Sub_0089713C(akey, avalue);
end;

{ 0x006EA718 }
procedure DScriptParserSetBoolValueByKey(const akey: AnsiString; const avalue: Boolean); stdcall;
begin
  if Script.F74 <> nil then
    Script.F74.Sub_00896E90(akey, avalue);
end;

{ 0x006EA740 }
procedure DScriptParserSetValueByIndex(index: Integer; const avalue: AnsiString); stdcall;
begin
  if ActiveIndexOk(index) then
    Script.F74.Sub_00895D5C(index).FValue := avalue;
end;

{ 0x006EA788 }
procedure DScriptParserSetWideValueByIndex(index: Integer; avaluearg: Integer); stdcall;
var
  W: Integer;
begin
  W := WArg(avaluearg);
  if ActiveIndexOk(index) then
    Script.F74.Sub_00895D5C(index).Sub_008956F0(Var_009044D0[W]);
end;

{ 0x006EA7E8 }
procedure DScriptParserSetIntValueByIndex(index: Integer; const avalue: Integer); stdcall;
begin
  if ActiveIndexOk(index) then
    Script.F74.Sub_00895D5C(index).Sub_008957BC(avalue);
end;

{ 0x006EA82C }
procedure DScriptParserSetFloatValueByIndex(index: Integer; const avalue: Single); stdcall;
begin
  if ActiveIndexOk(index) then
    Script.F74.Sub_00895D5C(index).Sub_0089580C(avalue);
end;

{ 0x006EA870 }
procedure DScriptParserSetBoolValueByIndex(index: Integer; const avalue: Boolean); stdcall;
begin
  if ActiveIndexOk(index) then
    Script.F74.Sub_00895D5C(index).Sub_00895774(avalue);
end;

{ 0x006EA8B4 }
procedure DScriptParserSetValueByKeyByHandle(aparser: Integer; const akey: AnsiString; const avalue: AnsiString); stdcall;
begin
  if Valid(aparser) then
    PS(aparser).Sub_008971C4(akey, avalue);
end;

{ 0x006EA8E0 }
procedure DScriptParserSetWideValueByKeyByHandle(aparser: Integer; const akey: AnsiString; avaluearg: Integer); stdcall;
var
  W: Integer;
begin
  W := WArg(avaluearg);
  if Valid(aparser) then
    PS(aparser).Sub_00897250(akey, Var_009044D0[W]);
end;

{ 0x006EA924 }
procedure DScriptParserSetIntValueByKeyByHandle(aparser: Integer; const akey: AnsiString; const avalue: Integer); stdcall;
begin
  if Valid(aparser) then
    PS(aparser).Sub_008970B0(akey, avalue);
end;

{ 0x006EA950 }
procedure DScriptParserSetFloatValueByKeyByHandle(aparser: Integer; const akey: AnsiString; const avalue: Single); stdcall;
begin
  if Valid(aparser) then
    PS(aparser).Sub_0089713C(akey, avalue);
end;

{ 0x006EA97C }
procedure DScriptParserSetBoolValueByKeyByHandle(aparser: Integer; const akey: AnsiString; const avalue: Boolean); stdcall;
begin
  if Valid(aparser) then
    PS(aparser).Sub_00896E90(akey, avalue);
end;

{ 0x006EA9A8 }
function DScriptParserGetValueByKey(const akey: AnsiString): AnsiString; stdcall;
begin
  if Script.F74 <> nil then
    Result := Script.F74.Sub_00896BAC(akey, '')
  else
    Result := EmptyStr;
end;

{ 0x006EA9E4 }
procedure DScriptParserGetWideValueByKey(const akey: AnsiString; avaluearg: Integer); stdcall;
var
  W: Integer;
begin
  W := WArg(avaluearg);
  if Script.F74 <> nil then
    Var_009044D0[W] := Script.F74.Sub_00896C48(akey, '')
  else
    Var_009044D0[W] := EmptyWideStr;
end;

{ 0x006EAA78 }
function DScriptParserGetIntValueByKey(const akey: AnsiString): Integer; stdcall;
begin
  if Script.F74 <> nil then
    Result := Script.F74.Sub_00896A8C(akey, 0)
  else
    Result := 0;
end;

{ 0x006EAAA0 }
function DScriptParserGetFloatValueByKey(const akey: AnsiString): Single; stdcall;
begin
  if Script.F74 <> nil then
    Result := Script.F74.Sub_00896B1C(akey, 0)
  else
    Result := 0;
end;

{ 0x006EAAD4 }
function DScriptParserGetBoolValueByKey(const akey: AnsiString): Boolean; stdcall;
begin
  if Script.F74 <> nil then
    Result := Script.F74.Sub_008967B4(akey, False)
  else
    Result := False;
end;

{ 0x006EAAFC }
function DScriptParserGetValueByKeyByHandle(aparser: Integer; const akey: AnsiString): AnsiString; stdcall;
begin
  if Valid(aparser) then
    Result := PS(aparser).Sub_00896BAC(akey, '')
  else
    Result := EmptyStr;
end;

{ 0x006EAB3C }
procedure DScriptParserGetWideValueByKeyByHandle(aparser: Integer; const akey: AnsiString; avaluearg: Integer); stdcall;
var
  W: Integer;
begin
  W := WArg(avaluearg);
  if Valid(aparser) then
    Var_009044D0[W] := PS(aparser).Sub_00896C48(akey, '')
  else
    Var_009044D0[W] := EmptyWideStr;
end;

{ 0x006EABD4 }
function DScriptParserGetIntValueByKeyByHandle(aparser: Integer; const akey: AnsiString): Integer; stdcall;
begin
  if Valid(aparser) then
    Result := PS(aparser).Sub_00896A8C(akey, 0)
  else
    Result := 0;
end;

{ 0x006EAC00 }
function DScriptParserGetFloatValueByKeyByHandle(aparser: Integer; const akey: AnsiString): Single; stdcall;
begin
  if Valid(aparser) then
    Result := PS(aparser).Sub_00896B1C(akey, 0)
  else
    Result := 0;
end;

{ 0x006EAC38 }
function DScriptParserGetBoolValueByKeyByHandle(aparser: Integer; const akey: AnsiString): Boolean; stdcall;
begin
  if Valid(aparser) then
    Result := PS(aparser).Sub_008967B4(akey, False)
  else
    Result := False;
end;

{ 0x006EAC64 }
function DScriptParserGetValueByIndex(index: Integer): AnsiString; stdcall;
begin
  if ActiveIndexOk(index) then
    Result := Script.F74.Sub_00895D5C(index).FValue
  else
    Result := EmptyStr;
end;

{ 0x006EACC0 }
procedure DScriptParserGetWideValueByIndex(index: Integer; avaluearg: Integer); stdcall;
var
  W: Integer;
begin
  W := WArg(avaluearg);
  if ActiveIndexOk(index) then
    Var_009044D0[W] := Script.F74.Sub_00895D5C(index).Sub_008955EC
  else
    Var_009044D0[W] := EmptyWideStr;
end;

{ 0x006EAD70 }
function DScriptParserGetIntValueByIndex(index: Integer): Integer; stdcall;
begin
  if ActiveIndexOk(index) then
    Result := Script.F74.Sub_00895D5C(index).Sub_00895594
  else
    Result := 0;
end;

{ 0x006EADB4 }
function DScriptParserGetFloatValueByIndex(index: Integer): Single; stdcall;
begin
  if ActiveIndexOk(index) then
    Result := Script.F74.Sub_00895D5C(index).Sub_008955A0
  else
    Result := 0;
end;

{ 0x006EAE04 }
function DScriptParserGetBoolValueByIndex(index: Integer): Boolean; stdcall;
begin
  if ActiveIndexOk(index) then
    Result := Script.F74.Sub_00895D5C(index).Sub_0089554C
  else
    Result := False;
end;

{ 0x006EAE48 }
function DScriptParserGetValueByIndexByHandle(parser, index: Integer): AnsiString; stdcall;
begin
  if Valid(parser) and (index >= 0) and (index < PS(parser).Sub_008959B0) then
    Result := PS(parser).Sub_00895D5C(index).FValue
  else
    Result := EmptyStr;
end;

{ 0x006EAEA4 }
procedure DScriptParserGetWideValueByIndexByHandle(parser, index: Integer; ValueArg: Integer); stdcall;
var
  W: Integer;
begin
  W := WArg(ValueArg);
  if Valid(parser) and (index >= 0) and (index < PS(parser).Sub_008959B0) then
    Var_009044D0[W] := PS(parser).Sub_00895D5C(index).Sub_008955EC
  else
    Var_009044D0[W] := EmptyWideStr;
end;

{ 0x006EAF50 }
function DScriptParserGetIntValueByIndexByHandle(parser, index: Integer): Integer; stdcall;
begin
  if Valid(parser) and (index >= 0) and (index < PS(parser).Sub_008959B0) then
    Result := PS(parser).Sub_00895D5C(index).Sub_00895594
  else
    Result := 0;
end;

{ 0x006EAF94 }
function DScriptParserGetFloatValueByIndexByHandle(parser, index: Integer): Single; stdcall;
begin
  if Valid(parser) and (index >= 0) and (index < PS(parser).Sub_008959B0) then
    Result := PS(parser).Sub_00895D5C(index).Sub_008955A0
  else
    Result := 0;
end;

{ 0x006EAFE4 }
function DScriptParserGetBoolValueByIndexByHandle(parser, index: Integer): Boolean; stdcall;
begin
  if Valid(parser) and (index >= 0) and (index < PS(parser).Sub_008959B0) then
    Result := PS(parser).Sub_00895D5C(index).Sub_0089554C
  else
    Result := False;
end;

{ 0x006EB028 }
function DScriptParserGetCountByHandle(handle: Integer): Integer; stdcall;
begin
  if Valid(handle) then
    Result := PS(handle).Sub_008959B0
  else
    Result := 0;
end;

{ 0x006EB050 }
function DScriptParserGetCountByKey(const akey: AnsiString): Integer; stdcall;
var
  N: TOSWParserStruct;
begin
  Result := 0;
  if Script.F74 = nil then Exit;
  N := Script.F74.Sub_008959F8(akey);
  if N <> nil then
    Result := N.Sub_008959B0;
end;

{ 0x006EB084 }
function DScriptParserGetCountByIndex(index: Integer): Integer; stdcall;
var
  N: TOSWParserStruct;
begin
  Result := 0;
  if not ActiveIndexOk(index) then Exit;
  N := Script.F74.Sub_00895D5C(index);
  if N <> nil then
    Result := N.Sub_008959B0;
end;

{ 0x006EB0D0 }
function DScriptParserGetKeyName(aparser: Integer): AnsiString; stdcall;
begin
  if Valid(aparser) then
    Result := PS(aparser).FName
  else
    Result := '';
end;

{ 0x006EB104 }
function DScriptParserGetKeyIndex(aparser: Integer; aIndex: Integer): AnsiString; stdcall;
begin
  { the original compares the index zero-extended against the signed count (64-bit compare) }
  if Valid(aparser) and (Int64(Cardinal(aIndex)) < Int64(PS(aparser).Sub_008959B0)) then
    Result := PS(aparser).Sub_00895D5C(aIndex).FName
  else
    Result := '';
end;

{ 0x006EB168 }
function DScriptParserGetFullKeyName(aparser: Integer): AnsiString; stdcall;
begin
  if Valid(aparser) then
    Result := PS(aparser).Sub_00895D70
  else
    Result := '';
end;

{ 0x006EB19C }
function DScriptParserGetActiveParserHandle: Integer; stdcall;
begin
  Result := HandleOf(Script.F74);
end;

{ 0x006EB1A8 }
function DScriptParserGetMaxIntNameOfKey(aparser: Integer): Integer; stdcall;
var
  I: Integer;
begin
  Result := -1;
  if not Valid(aparser) then Exit;
  for I := PS(aparser).Sub_008959B0 - 1 downto 0 do
    Result := Math.Max(Result, D7StrToIntDef(PS(aparser).Sub_00895D5C(I).FName, -1));
end;

{ 0x006EB204 }
function DScriptParserFindChildIndexByEqualChildKey(const akey: AnsiString; const avalue: AnsiString): Integer; stdcall;
var
  I: Integer;
begin
  Result := -1;
  if Script.F74 = nil then Exit;
  for I := Script.F74.Sub_008959B0 - 1 downto 0 do
    if SameText(Script.F74.Sub_00895D5C(I).Sub_00896BAC(akey, ''), avalue) then
    begin
      Result := I;
      Exit;
    end;
end;

{ 0x006EB29C }
function DScriptParserFindChildIndexByNotEqualChildKey(const akey: AnsiString; const avalue: AnsiString): Integer; stdcall;
var
  I: Integer;
  S: AnsiString;
begin
  Result := -1;
  if Script.F74 = nil then Exit;
  if avalue = '' then
  begin
    for I := Script.F74.Sub_008959B0 - 1 downto 0 do
      if Script.F74.Sub_00895D5C(I).Sub_00896BAC(akey, '') <> '' then
      begin
        Result := I;
        Exit;
      end;
  end
  else
    for I := Script.F74.Sub_008959B0 - 1 downto 0 do
    begin
      S := Script.F74.Sub_00895D5C(I).Sub_00896BAC(akey, '');
      if (S <> '') and not SameText(S, avalue) then
      begin
        Result := I;
        Exit;
      end;
    end;
end;

{ 0x006EB388 }
function DScriptParserAddChildByIndex(aparser: Integer; const achild: AnsiString): Integer; stdcall;
begin
  if Valid(aparser) then
    Script.F74 := PS(aparser).Sub_00895430(achild)
  else
    Script.F74 := nil;
  Result := HandleOf(Script.F74);
end;

{ 0x006EB3CC }
function DScriptParserGetIndexOf(aparser: Integer): Integer; stdcall;
begin
  { TOSWParserStruct.Sub_00898470 (0x898470) is FChildren.IndexOf(Child) on the parent in the game }
  if Valid(aparser) and (PS(aparser).FParent <> nil) then
    Result := PS(aparser).FParent.FChildren.Sub_0089DF38(PS(aparser))
  else
    Result := -1;
end;

{ 0x006EB400 }
function DScriptParserGetParent(aparser: Integer): Integer; stdcall;
begin
  if Valid(aparser) then
    Result := HandleOf(PS(aparser).FParent)
  else
    Result := 0;
end;

{ 0x006EB424 }
function DScriptParserIsValueExistsByKeyByHandle(aparser: Integer; const akey: AnsiString): Boolean; stdcall;
begin
  if Valid(aparser) then
    Result := PS(aparser).Sub_0089847C(akey)
  else
    Result := False;
end;


{ 0x006E7CEC }
function RegisterUnit(AUnit: TDSUnit): Boolean;
begin
  AUnit.Sub_0051A78C(' function ParserCreate(const aparser: String):Integer', @DScriptParserCreate);
  AUnit.Sub_0051A78C('procedure ParserClearByHandle(const aparser: Integer)', @DScriptParserClearByHandle);
  AUnit.Sub_0051A78C('procedure ParserFree(const aparser: String)', @DScriptParserFree);
  AUnit.Sub_0051A78C('procedure ParserFreeByHandle(const aparser: Integer)', @DScriptParserFreeByHandle);
  AUnit.Sub_0051A78C('procedure ParserFreeAll', @DScriptParserFreeAll);
  AUnit.Sub_0051A78C(' function ParserSelectMap: Integer', @DScriptParserSelectMap);
  AUnit.Sub_0051A78C(' function ParserSelectUser: Integer', @DScriptParserSelectUser);
  AUnit.Sub_0051A78C(' function ParserSelectRecordManager: Integer', @DScriptParserSelectRecordManager);
  AUnit.Sub_0051A78C(' function ParserSelectCurrentStateMachine: Integer', @DScriptParserSelectCurrentStateMachine);
  AUnit.Sub_0051A78C(' function ParserSelectGameObject(const gohandle: Integer): Integer', @DScriptParserSelectGameObject);
  AUnit.Sub_0051A78C(' function ParserSelectGroup(const grhandle: Integer): Integer', @DScriptParserSelectGroup);
  AUnit.Sub_0051A78C(' function ParserSelectPlayer(const plhandle: Integer): Integer', @DScriptParserSelectPlayer);
  AUnit.Sub_0051A78C(' function ParserCreateCurrentStateMachine: Integer', @DScriptParserCreateCurrentStateMachine);
  AUnit.Sub_0051A78C(' function ParserCreateGameObject(const gohandle: Integer): Integer', @DScriptParserCreateGameObject);
  AUnit.Sub_0051A78C(' function ParserCreateGroup(const grhandle: Integer): Integer', @DScriptParserCreateGroup);
  AUnit.Sub_0051A78C(' function ParserCreatePlayer(const plhandle: Integer): Integer', @DScriptParserCreatePlayer);
  AUnit.Sub_0051A78C('procedure ParserFreeCurrentStateMachine', @DScriptParserFreeCurrentStateMachine);
  AUnit.Sub_0051A78C('procedure ParserFreeGameObject(const gohandle: Integer)', @DScriptParserFreeGameObject);
  AUnit.Sub_0051A78C('procedure ParserFreeGroup(const grhandle: Integer)', @DScriptParserFreeGroup);
  AUnit.Sub_0051A78C('procedure ParserFreePlayer(const plhandle: Integer)', @DScriptParserFreePlayer);
  AUnit.Sub_0051A78C(' function ParserSelectStateMachineByHandle(const handle: Integer): Integer', @DScriptParserSelectStateMachineByHandle);
  AUnit.Sub_0051A78C(' function ParserCreateStateMachineByHandle(const handle: Integer): Integer', @DScriptParserCreateStateMachineByHandle);
  AUnit.Sub_0051A78C('procedure ParserFreeStateMachineByHandle(const handle: Integer)', @DScriptParserFreeStateMachineByHandle);
  AUnit.Sub_0051A78C(' function ParserSelectByKey(const aparser: String):Integer', @DScriptParserSelectByKey);
  AUnit.Sub_0051A78C(' function ParserSelectByHandle(const aparser: Integer):Integer', @DScriptParserSelectByHandle);
  AUnit.Sub_0051A78C(' function ParserSelectByHandleByKey(const aparser: Integer; const akey: String):Integer', @DScriptParserSelectByHandleByKey);
  AUnit.Sub_0051A78C(' function ParserSelectByHandleByIndex(const aparser: Integer; index: Integer):Integer', @DScriptParserSelectByHandleByIndex);
  AUnit.Sub_0051A78C(' function ParserCopyFromByKey(const aparser: String):Boolean', @DScriptParserCopyFromByKey);
  AUnit.Sub_0051A78C(' function ParserCopyToByKey(const aparser: String):Boolean', @DScriptParserCopyToByKey);
  AUnit.Sub_0051A78C(' function ParserCopyFromByHandle(const aparser: Integer):Boolean', @DScriptParserCopyFromByHandle);
  AUnit.Sub_0051A78C(' function ParserCopyToByHandle(const aparser: Integer):Boolean', @DScriptParserCopyToByHandle);
  AUnit.Sub_0051A78C(' function ParserSaveToFile(const afilename: String): Boolean', @DScriptParserSaveToFile);
  AUnit.Sub_0051A78C(' function ParserLoadFromFile(const afilename: String): Boolean', @DScriptParserLoadFromFile);
  AUnit.Sub_0051A78C(' function ParserSaveToFileByHandle(const parser: Integer; const filename: String): Boolean', @DScriptParserSaveToFileByHandle);
  AUnit.Sub_0051A78C(' function ParserLoadFromFileByHandle(const parser: Integer; const filename: String): Boolean', @DScriptParserLoadFromFileByHandle);
  AUnit.Sub_0051A78C(' function ParserGetFilesInRoot(const aroot: String): Boolean', @DScriptParserGetFilesInRoot);
  AUnit.Sub_0051A78C('procedure ParserSetValueByKey(const akey: String; const avalue: String)', @DScriptParserSetValueByKey);
  AUnit.Sub_0051A78C('procedure ParserSetWideValueByKey(const akey: String; avaluearg: Integer)', @DScriptParserSetWideValueByKey);
  AUnit.Sub_0051A78C('procedure ParserSetIntValueByKey(const akey: String; const avalue: Integer)', @DScriptParserSetIntValueByKey);
  AUnit.Sub_0051A78C('procedure ParserSetFloatValueByKey(const akey: String; const avalue: Float)', @DScriptParserSetFloatValueByKey);
  AUnit.Sub_0051A78C('procedure ParserSetBoolValueByKey(const akey: String; const avalue: Boolean)', @DScriptParserSetBoolValueByKey);
  AUnit.Sub_0051A78C('procedure ParserSetValueByIndex(index: Integer; const avalue: String)', @DScriptParserSetValueByIndex);
  AUnit.Sub_0051A78C('procedure ParserSetWideValueByIndex(index: Integer; avaluearg: Integer)', @DScriptParserSetWideValueByIndex);
  AUnit.Sub_0051A78C('procedure ParserSetIntValueByIndex(index: Integer; const avalue: Integer)', @DScriptParserSetIntValueByIndex);
  AUnit.Sub_0051A78C('procedure ParserSetFloatValueByIndex(index: Integer; const avalue: Float)', @DScriptParserSetFloatValueByIndex);
  AUnit.Sub_0051A78C('procedure ParserSetBoolValueByIndex(index: Integer; const avalue: Boolean)', @DScriptParserSetBoolValueByIndex);
  AUnit.Sub_0051A78C('procedure ParserSetValueByKeyByHandle(aparser: Integer; const akey: String; const avalue: String)', @DScriptParserSetValueByKeyByHandle);
  AUnit.Sub_0051A78C('procedure ParserSetWideValueByKeyByHandle(aparser: Integer; const akey: String; avaluearg: Integer)', @DScriptParserSetWideValueByKeyByHandle);
  AUnit.Sub_0051A78C('procedure ParserSetIntValueByKeyByHandle(aparser: Integer; const akey: String; const avalue: Integer)', @DScriptParserSetIntValueByKeyByHandle);
  AUnit.Sub_0051A78C('procedure ParserSetFloatValueByKeyByHandle(aparser: Integer; const akey: String; const avalue: Float)', @DScriptParserSetFloatValueByKeyByHandle);
  AUnit.Sub_0051A78C('procedure ParserSetBoolValueByKeyByHandle(aparser: Integer; const akey: String; const avalue: Boolean)', @DScriptParserSetBoolValueByKeyByHandle);
  AUnit.Sub_0051A78C(' function ParserGetValueByKey(const akey: String): String', @DScriptParserGetValueByKey);
  AUnit.Sub_0051A78C('procedure ParserGetWideValueByKey(const akey: String; avaluearg: Integer)', @DScriptParserGetWideValueByKey);
  AUnit.Sub_0051A78C(' function ParserGetIntValueByKey(const akey: String): Integer', @DScriptParserGetIntValueByKey);
  AUnit.Sub_0051A78C(' function ParserGetFloatValueByKey(const akey: String): Float', @DScriptParserGetFloatValueByKey);
  AUnit.Sub_0051A78C(' function ParserGetBoolValueByKey(const akey: String): Boolean', @DScriptParserGetBoolValueByKey);
  AUnit.Sub_0051A78C(' function ParserGetValueByKeyByHandle(aparser: Integer; const akey: String): String', @DScriptParserGetValueByKeyByHandle);
  AUnit.Sub_0051A78C('procedure ParserGetWideValueByKeyByHandle(aparser: Integer; const akey: String; avaluearg: Integer)', @DScriptParserGetWideValueByKeyByHandle);
  AUnit.Sub_0051A78C(' function ParserGetIntValueByKeyByHandle(aparser: Integer; const akey: String): Integer', @DScriptParserGetIntValueByKeyByHandle);
  AUnit.Sub_0051A78C(' function ParserGetFloatValueByKeyByHandle(aparser: Integer; const akey: String): Float', @DScriptParserGetFloatValueByKeyByHandle);
  AUnit.Sub_0051A78C(' function ParserGetBoolValueByKeyByHandle(aparser: Integer; const akey: String): Boolean', @DScriptParserGetBoolValueByKeyByHandle);
  AUnit.Sub_0051A78C(' function ParserGetValueByIndex(index: Integer): String', @DScriptParserGetValueByIndex);
  AUnit.Sub_0051A78C('procedure ParserGetWideValueByIndex(index: Integer; avaluearg: Integer)', @DScriptParserGetWideValueByIndex);
  AUnit.Sub_0051A78C(' function ParserGetIntValueByIndex(index: Integer): Integer', @DScriptParserGetIntValueByIndex);
  AUnit.Sub_0051A78C(' function ParserGetFloatValueByIndex(index: Integer): Float', @DScriptParserGetFloatValueByIndex);
  AUnit.Sub_0051A78C(' function ParserGetBoolValueByIndex(index: Integer): Boolean', @DScriptParserGetBoolValueByIndex);
  AUnit.Sub_0051A78C(' function ParserGetValueByIndexByHandle(parser, index: Integer): String', @DScriptParserGetValueByIndexByHandle);
  AUnit.Sub_0051A78C('procedure ParserGetWideValueByIndexByHandle(parser, index: Integer; ValueArg: Integer)', @DScriptParserGetWideValueByIndexByHandle);
  AUnit.Sub_0051A78C(' function ParserGetIntValueByIndexByHandle(parser, index: Integer): Integer', @DScriptParserGetIntValueByIndexByHandle);
  AUnit.Sub_0051A78C(' function ParserGetFloatValueByIndexByHandle(parser, index: Integer): Float', @DScriptParserGetFloatValueByIndexByHandle);
  AUnit.Sub_0051A78C(' function ParserGetBoolValueByIndexByHandle(parser, index: Integer): Boolean', @DScriptParserGetBoolValueByIndexByHandle);
  AUnit.Sub_0051A78C(' function ParserGetCountByHandle(handle: Integer): Integer', @DScriptParserGetCountByHandle);
  AUnit.Sub_0051A78C(' function ParserGetCountByKey(const akey: String): Integer', @DScriptParserGetCountByKey);
  AUnit.Sub_0051A78C(' function ParserGetCountByIndex(index: Integer): Integer', @DScriptParserGetCountByIndex);
  AUnit.Sub_0051A78C(' function ParserGetKeyName(aparser: Integer): String', @DScriptParserGetKeyName);
  AUnit.Sub_0051A78C(' function ParserGetKeyIndex(aparser: Integer; aIndex: Integer): String', @DScriptParserGetKeyIndex);
  AUnit.Sub_0051A78C(' function ParserGetFullKeyName(aparser: Integer): String', @DScriptParserGetFullKeyName);
  AUnit.Sub_0051A78C(' function ParserGetActiveParserHandle: Integer', @DScriptParserGetActiveParserHandle);
  AUnit.Sub_0051A78C(' function ParserGetMaxIntNameOfKey(aparser: Integer): Integer', @DScriptParserGetMaxIntNameOfKey);
  AUnit.Sub_0051A78C(' function ParserFindChildIndexByEqualChildKey(const akey: String; const avalue: String):Integer', @DScriptParserFindChildIndexByEqualChildKey);
  AUnit.Sub_0051A78C(' function ParserFindChildIndexByNotEqualChildKey(const akey: String; const avalue: String):Integer', @DScriptParserFindChildIndexByNotEqualChildKey);
  AUnit.Sub_0051A78C(' function ParserAddChildByIndex(aparser: Integer; const achild: String): Integer', @DScriptParserAddChildByIndex);
  AUnit.Sub_0051A78C(' function ParserGetIndexOf(aparser: Integer): Integer', @DScriptParserGetIndexOf);
  AUnit.Sub_0051A78C(' function ParserGetParent(aparser: Integer): Integer', @DScriptParserGetParent);
  AUnit.Sub_0051A78C('function ParserIsValueExistsByKeyByHandle(aparser: Integer; const akey: String): Boolean', @DScriptParserIsValueExistsByKeyByHandle);
  Result := True;
end;

function Sub_006E7CEC(AUnit: TDSUnit): Boolean;
begin
  Result := RegisterUnit(AUnit);
end;

end.
