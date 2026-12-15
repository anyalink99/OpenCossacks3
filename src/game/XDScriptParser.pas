unit XDScriptParser;

// Registration strings preserve the spelling and parameter names exposed to game scripts.
interface

uses dsUnit, OSWSerializer, XDMScript, XMap, XProject, XRecordManager, XUserProfile, XGameObject, XGroup, XPlayer, XStateMachine, OSWGeometry, SysUtils, XDScriptMisc;

function RegisterUnit(ScriptUnit: TDSUnit): Boolean; // @addr $6E7CEC

function DScriptParserCreate(const aparser: AnsiString): Integer; stdcall; // @addr $6E9C60
procedure DScriptParserClearByHandle(const aparser: Integer); stdcall; // @addr $6E9CAC
procedure DScriptParserFree(const aparser: AnsiString); stdcall; // @addr $6E9CD0
procedure DScriptParserFreeByHandle(const aparser: Integer); stdcall; // @addr $6E9D0C
procedure DScriptParserFreeAll; stdcall; // @addr $6E9D4C
function DScriptParserSelectMap: Integer; stdcall; // @addr $6E9D64
function DScriptParserSelectUser: Integer; stdcall; // @addr $6E9D88
function DScriptParserSelectRecordManager: Integer; stdcall; // @addr $6E9DAC
function DScriptParserSelectCurrentStateMachine: Integer; stdcall; // @addr $6E9DD0
function DScriptParserSelectGameObject(const gohandle: Integer): Integer; stdcall; // @addr $6E9DF4
function DScriptParserSelectGroup(const grhandle: Integer): Integer; stdcall; // @addr $6E9E3C
function DScriptParserSelectPlayer(const plhandle: Integer): Integer; stdcall; // @addr $6E9E80
function DScriptParserCreateCurrentStateMachine: Integer; stdcall; // @addr $6E9EC4
function DScriptParserCreateGameObject(const gohandle: Integer): Integer; stdcall; // @addr $6E9EEC
function DScriptParserCreateGroup(const grhandle: Integer): Integer; stdcall; // @addr $6E9F38
function DScriptParserCreatePlayer(const plhandle: Integer): Integer; stdcall; // @addr $6E9F8C
procedure DScriptParserFreeCurrentStateMachine; stdcall; // @addr $6E9FD4
procedure DScriptParserFreeGameObject(const gohandle: Integer); stdcall; // @addr $6E9FE8
procedure DScriptParserFreeGroup(const grhandle: Integer); stdcall; // @addr $6EA014
procedure DScriptParserFreePlayer(const plhandle: Integer); stdcall; // @addr $6EA038
function DScriptParserSelectStateMachineByHandle(const handle: Integer): Integer; stdcall; // @addr $6EA05C
function DScriptParserCreateStateMachineByHandle(const handle: Integer): Integer; stdcall; // @addr $6EA080
procedure DScriptParserFreeStateMachineByHandle(const handle: Integer); stdcall; // @addr $6EA0A8
function DScriptParserSelectByKey(const aparser: AnsiString): Integer; stdcall; // @addr $6EA0BC
function DScriptParserSelectByHandle(const aparser: Integer): Integer; stdcall; // @addr $6EA0E8
function DScriptParserSelectByHandleByKey(const aparser: Integer; const akey: AnsiString): Integer; stdcall; // @addr $6EA120
function DScriptParserSelectByHandleByIndex(const aparser: Integer; index: Integer): Integer; stdcall; // @addr $6EA174
function DScriptParserCopyFromByKey(const aparser: AnsiString): Boolean; stdcall; // @addr $6EA1FC
function DScriptParserCopyToByKey(const aparser: AnsiString): Boolean; stdcall; // @addr $6EA24C
function DScriptParserCopyFromByHandle(const aparser: Integer): Boolean; stdcall; // @addr $6EA298
function DScriptParserCopyToByHandle(const aparser: Integer): Boolean; stdcall; // @addr $6EA2E8
function DScriptParserSaveToFile(const afilename: AnsiString): Boolean; stdcall; // @addr $6EA334
function DScriptParserLoadFromFile(const afilename: AnsiString): Boolean; stdcall; // @addr $6EA3BC
function DScriptParserSaveToFileByHandle(const parser: Integer; const filename: AnsiString): Boolean; stdcall; // @addr $6EA460
function DScriptParserLoadFromFileByHandle(const parser: Integer; const filename: AnsiString): Boolean; stdcall; // @addr $6EA4EC
function DScriptParserGetFilesInRoot(const aroot: AnsiString): Boolean; stdcall; // @addr $6EA590
procedure DScriptParserSetValueByKey(const akey: AnsiString; const avalue: AnsiString); stdcall; // @addr $6EA660
procedure DScriptParserSetWideValueByKey(const akey: AnsiString; avaluearg: Integer); stdcall; // @addr $6EA688
procedure DScriptParserSetIntValueByKey(const akey: AnsiString; const avalue: Integer); stdcall; // @addr $6EA6C8
procedure DScriptParserSetFloatValueByKey(const akey: AnsiString; const avalue: Single); stdcall; // @addr $6EA6F0
procedure DScriptParserSetBoolValueByKey(const akey: AnsiString; const avalue: Boolean); stdcall; // @addr $6EA718
procedure DScriptParserSetValueByIndex(index: Integer; const avalue: AnsiString); stdcall; // @addr $6EA740
procedure DScriptParserSetWideValueByIndex(index: Integer; avaluearg: Integer); stdcall; // @addr $6EA788
procedure DScriptParserSetIntValueByIndex(index: Integer; const avalue: Integer); stdcall; // @addr $6EA7E8
procedure DScriptParserSetFloatValueByIndex(index: Integer; const avalue: Single); stdcall; // @addr $6EA82C
procedure DScriptParserSetBoolValueByIndex(index: Integer; const avalue: Boolean); stdcall; // @addr $6EA870
procedure DScriptParserSetValueByKeyByHandle(aparser: Integer; const akey: AnsiString; const avalue: AnsiString); stdcall; // @addr $6EA8B4
procedure DScriptParserSetWideValueByKeyByHandle(aparser: Integer; const akey: AnsiString; avaluearg: Integer); stdcall; // @addr $6EA8E0
procedure DScriptParserSetIntValueByKeyByHandle(aparser: Integer; const akey: AnsiString; const avalue: Integer); stdcall; // @addr $6EA924
procedure DScriptParserSetFloatValueByKeyByHandle(aparser: Integer; const akey: AnsiString; const avalue: Single); stdcall; // @addr $6EA950
procedure DScriptParserSetBoolValueByKeyByHandle(aparser: Integer; const akey: AnsiString; const avalue: Boolean); stdcall; // @addr $6EA97C
function DScriptParserGetValueByKey(const akey: AnsiString): AnsiString; stdcall; // @addr $6EA9A8 @ida "void __stdcall $name(char **a_Result, char * a_akey);"
procedure DScriptParserGetWideValueByKey(const akey: AnsiString; avaluearg: Integer); stdcall; // @addr $6EA9E4
function DScriptParserGetIntValueByKey(const akey: AnsiString): Integer; stdcall; // @addr $6EAA78
function DScriptParserGetFloatValueByKey(const akey: AnsiString): Single; stdcall; // @addr $6EAAA0
function DScriptParserGetBoolValueByKey(const akey: AnsiString): Boolean; stdcall; // @addr $6EAAD4
function DScriptParserGetValueByKeyByHandle(aparser: Integer; const akey: AnsiString): AnsiString; stdcall; // @addr $6EAAFC @ida "void __stdcall $name(char **a_Result, int a_aparser, char * a_akey);"
procedure DScriptParserGetWideValueByKeyByHandle(aparser: Integer; const akey: AnsiString; avaluearg: Integer); stdcall; // @addr $6EAB3C
function DScriptParserGetIntValueByKeyByHandle(aparser: Integer; const akey: AnsiString): Integer; stdcall; // @addr $6EABD4
function DScriptParserGetFloatValueByKeyByHandle(aparser: Integer; const akey: AnsiString): Single; stdcall; // @addr $6EAC00
function DScriptParserGetBoolValueByKeyByHandle(aparser: Integer; const akey: AnsiString): Boolean; stdcall; // @addr $6EAC38
function DScriptParserGetValueByIndex(index: Integer): AnsiString; stdcall; // @addr $6EAC64 @ida "void __stdcall $name(char **a_Result, int a_index);"
procedure DScriptParserGetWideValueByIndex(index: Integer; avaluearg: Integer); stdcall; // @addr $6EACC0
function DScriptParserGetIntValueByIndex(index: Integer): Integer; stdcall; // @addr $6EAD70
function DScriptParserGetFloatValueByIndex(index: Integer): Single; stdcall; // @addr $6EADB4
function DScriptParserGetBoolValueByIndex(index: Integer): Boolean; stdcall; // @addr $6EAE04
function DScriptParserGetValueByIndexByHandle(parser, index: Integer): AnsiString; stdcall; // @addr $6EAE48 @ida "void __stdcall $name(char **a_Result, int a_parser, int a_index);"
procedure DScriptParserGetWideValueByIndexByHandle(parser, index: Integer; ValueArg: Integer); stdcall; // @addr $6EAEA4
function DScriptParserGetIntValueByIndexByHandle(parser, index: Integer): Integer; stdcall; // @addr $6EAF50
function DScriptParserGetFloatValueByIndexByHandle(parser, index: Integer): Single; stdcall; // @addr $6EAF94
function DScriptParserGetBoolValueByIndexByHandle(parser, index: Integer): Boolean; stdcall; // @addr $6EAFE4
function DScriptParserGetCountByHandle(handle: Integer): Integer; stdcall; // @addr $6EB028
function DScriptParserGetCountByKey(const akey: AnsiString): Integer; stdcall; // @addr $6EB050
function DScriptParserGetCountByIndex(index: Integer): Integer; stdcall; // @addr $6EB084
function DScriptParserGetKeyName(aparser: Integer): AnsiString; stdcall; // @addr $6EB0D0 @ida "void __stdcall $name(char **a_Result, int a_aparser);"
function DScriptParserGetKeyIndex(aparser: Integer; aIndex: Integer): AnsiString; stdcall; // @addr $6EB104 @ida "void __stdcall $name(char **a_Result, int a_aparser, int a_aIndex);"
function DScriptParserGetFullKeyName(aparser: Integer): AnsiString; stdcall; // @addr $6EB168 @ida "void __stdcall $name(char **a_Result, int a_aparser);"
function DScriptParserGetActiveParserHandle: Integer; stdcall; // @addr $6EB19C
function DScriptParserGetMaxIntNameOfKey(aparser: Integer): Integer; stdcall; // @addr $6EB1A8
function DScriptParserFindChildIndexByEqualChildKey(const akey: AnsiString; const avalue: AnsiString): Integer; stdcall; // @addr $6EB204
function DScriptParserFindChildIndexByNotEqualChildKey(const akey: AnsiString; const avalue: AnsiString): Integer; stdcall; // @addr $6EB29C
function DScriptParserAddChildByIndex(aparser: Integer; const achild: AnsiString): Integer; stdcall; // @addr $6EB388
function DScriptParserGetIndexOf(aparser: Integer): Integer; stdcall; // @addr $6EB3CC
function DScriptParserGetParent(aparser: Integer): Integer; stdcall; // @addr $6EB400
function DScriptParserIsValueExistsByKeyByHandle(aparser: Integer; const akey: AnsiString): Boolean; stdcall; // @addr $6EB424

implementation

uses Classes, Math{$IFDEF CPUX86_64}{$IFDEF FPC}, XScriptHandleTable{$ENDIF}{$ENDIF};

function ParserObjToScriptHandle(Obj: TObject): Integer; {$IFDEF FPC}inline;{$ENDIF}
begin
  {$IFDEF CPUX86_64}{$IFDEF FPC}
  Result := ScriptObjToHandle(Obj);
  {$ELSE}
  Result := Integer(PtrInt(Obj));
  {$ENDIF}{$ELSE}
  Result := PtrInt(Obj);
  {$ENDIF}
end;

{$IFDEF CPUX86_64}
{$IFDEF FPC}
procedure UnregisterParserChildren(Node: TOSWParserStruct); forward;

procedure UnregisterParserTree(Node: TOSWParserStruct);
begin
  if Node = nil then Exit;
  UnregisterParserChildren(Node);
  ScriptUnregisterObj(Node);
end;

procedure UnregisterParserChildren(Node: TOSWParserStruct);
var
  I: Integer;
begin
  if Node = nil then Exit;
  for I := Node.GetCount - 1 downto 0 do
    UnregisterParserTree(Node.GetChildByIndex(I));
end;
{$ENDIF}
{$ENDIF}

{ @routine $6E7CEC RegisterUnit }
function RegisterUnit(ScriptUnit: TDSUnit): Boolean;
begin
  Result := False;
  ScriptUnit.CreateFunction(' function ParserCreate(const aparser: String):Integer', @DScriptParserCreate);
  ScriptUnit.CreateFunction('procedure ParserClearByHandle(const aparser: Integer)', @DScriptParserClearByHandle);
  ScriptUnit.CreateFunction('procedure ParserFree(const aparser: String)', @DScriptParserFree);
  ScriptUnit.CreateFunction('procedure ParserFreeByHandle(const aparser: Integer)', @DScriptParserFreeByHandle);
  ScriptUnit.CreateFunction('procedure ParserFreeAll', @DScriptParserFreeAll);
  ScriptUnit.CreateFunction(' function ParserSelectMap: Integer', @DScriptParserSelectMap);
  ScriptUnit.CreateFunction(' function ParserSelectUser: Integer', @DScriptParserSelectUser);
  ScriptUnit.CreateFunction(' function ParserSelectRecordManager: Integer', @DScriptParserSelectRecordManager);
  ScriptUnit.CreateFunction(' function ParserSelectCurrentStateMachine: Integer', @DScriptParserSelectCurrentStateMachine);
  ScriptUnit.CreateFunction(' function ParserSelectGameObject(const gohandle: Integer): Integer', @DScriptParserSelectGameObject);
  ScriptUnit.CreateFunction(' function ParserSelectGroup(const grhandle: Integer): Integer', @DScriptParserSelectGroup);
  ScriptUnit.CreateFunction(' function ParserSelectPlayer(const plhandle: Integer): Integer', @DScriptParserSelectPlayer);
  ScriptUnit.CreateFunction(' function ParserCreateCurrentStateMachine: Integer', @DScriptParserCreateCurrentStateMachine);
  ScriptUnit.CreateFunction(' function ParserCreateGameObject(const gohandle: Integer): Integer', @DScriptParserCreateGameObject);
  ScriptUnit.CreateFunction(' function ParserCreateGroup(const grhandle: Integer): Integer', @DScriptParserCreateGroup);
  ScriptUnit.CreateFunction(' function ParserCreatePlayer(const plhandle: Integer): Integer', @DScriptParserCreatePlayer);
  ScriptUnit.CreateFunction('procedure ParserFreeCurrentStateMachine', @DScriptParserFreeCurrentStateMachine);
  ScriptUnit.CreateFunction('procedure ParserFreeGameObject(const gohandle: Integer)', @DScriptParserFreeGameObject);
  ScriptUnit.CreateFunction('procedure ParserFreeGroup(const grhandle: Integer)', @DScriptParserFreeGroup);
  ScriptUnit.CreateFunction('procedure ParserFreePlayer(const plhandle: Integer)', @DScriptParserFreePlayer);
  ScriptUnit.CreateFunction(' function ParserSelectStateMachineByHandle(const handle: Integer): Integer', @DScriptParserSelectStateMachineByHandle);
  ScriptUnit.CreateFunction(' function ParserCreateStateMachineByHandle(const handle: Integer): Integer', @DScriptParserCreateStateMachineByHandle);
  ScriptUnit.CreateFunction('procedure ParserFreeStateMachineByHandle(const handle: Integer)', @DScriptParserFreeStateMachineByHandle);
  ScriptUnit.CreateFunction(' function ParserSelectByKey(const aparser: String):Integer', @DScriptParserSelectByKey);
  ScriptUnit.CreateFunction(' function ParserSelectByHandle(const aparser: Integer):Integer', @DScriptParserSelectByHandle);
  ScriptUnit.CreateFunction(' function ParserSelectByHandleByKey(const aparser: Integer; const akey: String):Integer', @DScriptParserSelectByHandleByKey);
  ScriptUnit.CreateFunction(' function ParserSelectByHandleByIndex(const aparser: Integer; index: Integer):Integer', @DScriptParserSelectByHandleByIndex);
  ScriptUnit.CreateFunction(' function ParserCopyFromByKey(const aparser: String):Boolean', @DScriptParserCopyFromByKey);
  ScriptUnit.CreateFunction(' function ParserCopyToByKey(const aparser: String):Boolean', @DScriptParserCopyToByKey);
  ScriptUnit.CreateFunction(' function ParserCopyFromByHandle(const aparser: Integer):Boolean', @DScriptParserCopyFromByHandle);
  ScriptUnit.CreateFunction(' function ParserCopyToByHandle(const aparser: Integer):Boolean', @DScriptParserCopyToByHandle);
  ScriptUnit.CreateFunction(' function ParserSaveToFile(const afilename: String): Boolean', @DScriptParserSaveToFile);
  ScriptUnit.CreateFunction(' function ParserLoadFromFile(const afilename: String): Boolean', @DScriptParserLoadFromFile);
  ScriptUnit.CreateFunction(' function ParserSaveToFileByHandle(const parser: Integer; const filename: String): Boolean', @DScriptParserSaveToFileByHandle);
  ScriptUnit.CreateFunction(' function ParserLoadFromFileByHandle(const parser: Integer; const filename: String): Boolean', @DScriptParserLoadFromFileByHandle);
  ScriptUnit.CreateFunction(' function ParserGetFilesInRoot(const aroot: String): Boolean', @DScriptParserGetFilesInRoot);
  ScriptUnit.CreateFunction('procedure ParserSetValueByKey(const akey: String; const avalue: String)', @DScriptParserSetValueByKey);
  ScriptUnit.CreateFunction('procedure ParserSetWideValueByKey(const akey: String; avaluearg: Integer)', @DScriptParserSetWideValueByKey);
  ScriptUnit.CreateFunction('procedure ParserSetIntValueByKey(const akey: String; const avalue: Integer)', @DScriptParserSetIntValueByKey);
  ScriptUnit.CreateFunction('procedure ParserSetFloatValueByKey(const akey: String; const avalue: Float)', @DScriptParserSetFloatValueByKey);
  ScriptUnit.CreateFunction('procedure ParserSetBoolValueByKey(const akey: String; const avalue: Boolean)', @DScriptParserSetBoolValueByKey);
  ScriptUnit.CreateFunction('procedure ParserSetValueByIndex(index: Integer; const avalue: String)', @DScriptParserSetValueByIndex);
  ScriptUnit.CreateFunction('procedure ParserSetWideValueByIndex(index: Integer; avaluearg: Integer)', @DScriptParserSetWideValueByIndex);
  ScriptUnit.CreateFunction('procedure ParserSetIntValueByIndex(index: Integer; const avalue: Integer)', @DScriptParserSetIntValueByIndex);
  ScriptUnit.CreateFunction('procedure ParserSetFloatValueByIndex(index: Integer; const avalue: Float)', @DScriptParserSetFloatValueByIndex);
  ScriptUnit.CreateFunction('procedure ParserSetBoolValueByIndex(index: Integer; const avalue: Boolean)', @DScriptParserSetBoolValueByIndex);
  ScriptUnit.CreateFunction('procedure ParserSetValueByKeyByHandle(aparser: Integer; const akey: String; const avalue: String)', @DScriptParserSetValueByKeyByHandle);
  ScriptUnit.CreateFunction('procedure ParserSetWideValueByKeyByHandle(aparser: Integer; const akey: String; avaluearg: Integer)', @DScriptParserSetWideValueByKeyByHandle);
  ScriptUnit.CreateFunction('procedure ParserSetIntValueByKeyByHandle(aparser: Integer; const akey: String; const avalue: Integer)', @DScriptParserSetIntValueByKeyByHandle);
  ScriptUnit.CreateFunction('procedure ParserSetFloatValueByKeyByHandle(aparser: Integer; const akey: String; const avalue: Float)', @DScriptParserSetFloatValueByKeyByHandle);
  ScriptUnit.CreateFunction('procedure ParserSetBoolValueByKeyByHandle(aparser: Integer; const akey: String; const avalue: Boolean)', @DScriptParserSetBoolValueByKeyByHandle);
  ScriptUnit.CreateFunction(' function ParserGetValueByKey(const akey: String): String', @DScriptParserGetValueByKey);
  ScriptUnit.CreateFunction('procedure ParserGetWideValueByKey(const akey: String; avaluearg: Integer)', @DScriptParserGetWideValueByKey);
  ScriptUnit.CreateFunction(' function ParserGetIntValueByKey(const akey: String): Integer', @DScriptParserGetIntValueByKey);
  ScriptUnit.CreateFunction(' function ParserGetFloatValueByKey(const akey: String): Float', @DScriptParserGetFloatValueByKey);
  ScriptUnit.CreateFunction(' function ParserGetBoolValueByKey(const akey: String): Boolean', @DScriptParserGetBoolValueByKey);
  ScriptUnit.CreateFunction(' function ParserGetValueByKeyByHandle(aparser: Integer; const akey: String): String', @DScriptParserGetValueByKeyByHandle);
  ScriptUnit.CreateFunction('procedure ParserGetWideValueByKeyByHandle(aparser: Integer; const akey: String; avaluearg: Integer)', @DScriptParserGetWideValueByKeyByHandle);
  ScriptUnit.CreateFunction(' function ParserGetIntValueByKeyByHandle(aparser: Integer; const akey: String): Integer', @DScriptParserGetIntValueByKeyByHandle);
  ScriptUnit.CreateFunction(' function ParserGetFloatValueByKeyByHandle(aparser: Integer; const akey: String): Float', @DScriptParserGetFloatValueByKeyByHandle);
  ScriptUnit.CreateFunction(' function ParserGetBoolValueByKeyByHandle(aparser: Integer; const akey: String): Boolean', @DScriptParserGetBoolValueByKeyByHandle);
  ScriptUnit.CreateFunction(' function ParserGetValueByIndex(index: Integer): String', @DScriptParserGetValueByIndex);
  ScriptUnit.CreateFunction('procedure ParserGetWideValueByIndex(index: Integer; avaluearg: Integer)', @DScriptParserGetWideValueByIndex);
  ScriptUnit.CreateFunction(' function ParserGetIntValueByIndex(index: Integer): Integer', @DScriptParserGetIntValueByIndex);
  ScriptUnit.CreateFunction(' function ParserGetFloatValueByIndex(index: Integer): Float', @DScriptParserGetFloatValueByIndex);
  ScriptUnit.CreateFunction(' function ParserGetBoolValueByIndex(index: Integer): Boolean', @DScriptParserGetBoolValueByIndex);
  ScriptUnit.CreateFunction(' function ParserGetValueByIndexByHandle(parser, index: Integer): String', @DScriptParserGetValueByIndexByHandle);
  ScriptUnit.CreateFunction('procedure ParserGetWideValueByIndexByHandle(parser, index: Integer; ValueArg: Integer)', @DScriptParserGetWideValueByIndexByHandle);
  ScriptUnit.CreateFunction(' function ParserGetIntValueByIndexByHandle(parser, index: Integer): Integer', @DScriptParserGetIntValueByIndexByHandle);
  ScriptUnit.CreateFunction(' function ParserGetFloatValueByIndexByHandle(parser, index: Integer): Float', @DScriptParserGetFloatValueByIndexByHandle);
  ScriptUnit.CreateFunction(' function ParserGetBoolValueByIndexByHandle(parser, index: Integer): Boolean', @DScriptParserGetBoolValueByIndexByHandle);
  ScriptUnit.CreateFunction(' function ParserGetCountByHandle(handle: Integer): Integer', @DScriptParserGetCountByHandle);
  ScriptUnit.CreateFunction(' function ParserGetCountByKey(const akey: String): Integer', @DScriptParserGetCountByKey);
  ScriptUnit.CreateFunction(' function ParserGetCountByIndex(index: Integer): Integer', @DScriptParserGetCountByIndex);
  ScriptUnit.CreateFunction(' function ParserGetKeyName(aparser: Integer): String', @DScriptParserGetKeyName);
  ScriptUnit.CreateFunction(' function ParserGetKeyIndex(aparser: Integer; aIndex: Integer): String', @DScriptParserGetKeyIndex);
  ScriptUnit.CreateFunction(' function ParserGetFullKeyName(aparser: Integer): String', @DScriptParserGetFullKeyName);
  ScriptUnit.CreateFunction(' function ParserGetActiveParserHandle: Integer', @DScriptParserGetActiveParserHandle);
  ScriptUnit.CreateFunction(' function ParserGetMaxIntNameOfKey(aparser: Integer): Integer', @DScriptParserGetMaxIntNameOfKey);
  ScriptUnit.CreateFunction(' function ParserFindChildIndexByEqualChildKey(const akey: String; const avalue: String):Integer', @DScriptParserFindChildIndexByEqualChildKey);
  ScriptUnit.CreateFunction(' function ParserFindChildIndexByNotEqualChildKey(const akey: String; const avalue: String):Integer', @DScriptParserFindChildIndexByNotEqualChildKey);
  ScriptUnit.CreateFunction(' function ParserAddChildByIndex(aparser: Integer; const achild: String): Integer', @DScriptParserAddChildByIndex);
  ScriptUnit.CreateFunction(' function ParserGetIndexOf(aparser: Integer): Integer', @DScriptParserGetIndexOf);
  ScriptUnit.CreateFunction(' function ParserGetParent(aparser: Integer): Integer', @DScriptParserGetParent);
  ScriptUnit.CreateFunction('function ParserIsValueExistsByKeyByHandle(aparser: Integer; const akey: String): Boolean', @DScriptParserIsValueExistsByKeyByHandle);
  Result := True;
end;
{ @end $6E7CEC }

{ @routine $6E9C60 DScriptParserCreate }
function DScriptParserCreate(const aparser: AnsiString): Integer; stdcall;
begin
  if aparser <> '' then
  begin
    DMScript.FActiveParser := DMScript.FParserRoot.AddChild(aparser);
    {$IFDEF CPUX86_64}{$IFDEF FPC}
    UnregisterParserChildren(DMScript.FActiveParser);
    {$ENDIF}{$ENDIF}
    DMScript.FActiveParser.Clear;
  end
  else
    DMScript.FActiveParser := nil;
  Result := ParserObjToScriptHandle(DMScript.FActiveParser);
end;
{ @end $6E9C60 }

{ @routine $6E9CAC DScriptParserClearByHandle }
procedure DScriptParserClearByHandle(const aparser: Integer); stdcall;
var
  Parser: TOSWParserStruct;
begin
  Parser := DMScript.GetParserStructByHandle(aparser);
  if Parser <> nil then
  begin
    {$IFDEF CPUX86_64}{$IFDEF FPC}
    UnregisterParserChildren(Parser);
    {$ENDIF}{$ENDIF}
    Parser.Clear;
  end;
end;
{ @end $6E9CAC }

{ @routine $6E9CD0 DScriptParserFree }
procedure DScriptParserFree(const aparser: AnsiString); stdcall;
var
  Parser: TOSWParserStruct;
begin
  Parser := DMScript.FParserRoot.GetChild(aparser);
  if Parser <> nil then
  begin
    if DMScript.FActiveParser = Parser then
      DMScript.FActiveParser := nil;
    {$IFDEF CPUX86_64}{$IFDEF FPC}
    UnregisterParserTree(Parser);
    {$ENDIF}{$ENDIF}
    Parser.Free;
  end;
end;
{ @end $6E9CD0 }

{ @routine $6E9D0C DScriptParserFreeByHandle }
procedure DScriptParserFreeByHandle(const aparser: Integer); stdcall;
var
  Parser: TOSWParserStruct;
begin
  Parser := DMScript.GetParserStructByHandle(aparser);
  if Parser <> nil then
  begin
    if DMScript.FActiveParser = Parser then DMScript.FActiveParser := nil;
    {$IFDEF CPUX86_64}{$IFDEF FPC}
    UnregisterParserTree(Parser);
    {$ENDIF}{$ENDIF}
    Parser.Free;
  end;
end;
{ @end $6E9D0C }

{ @routine $6E9D4C DScriptParserFreeAll }
procedure DScriptParserFreeAll; stdcall;
begin
  {$IFDEF CPUX86_64}{$IFDEF FPC}
  UnregisterParserChildren(DMScript.FParserRoot);
  {$ENDIF}{$ENDIF}
  DMScript.FParserRoot.Clear;
  DMScript.FActiveParser := nil;
end;
{ @end $6E9D4C }

{ @routine $6E9D64 DScriptParserSelectMap }
function DScriptParserSelectMap: Integer; stdcall;
begin
  DMScript.FActiveParser := DMScript.FProject.FMap.FParserSelectMap;
  Result := ParserObjToScriptHandle(DMScript.FActiveParser);
end;
{ @end $6E9D64 }

{ @routine $6E9D88 DScriptParserSelectUser }
function DScriptParserSelectUser: Integer; stdcall;
begin
  DMScript.FActiveParser := DMScript.FProject.FUserProfile.FParserSelectUser;
  Result := ParserObjToScriptHandle(DMScript.FActiveParser);
end;
{ @end $6E9D88 }

{ @routine $6E9DAC DScriptParserSelectRecordManager }
function DScriptParserSelectRecordManager: Integer; stdcall;
begin
  DMScript.FActiveParser := DMScript.FProject.FRecordManager.FParserSelectRecordManager;
  Result := ParserObjToScriptHandle(DMScript.FActiveParser);
end;
{ @end $6E9DAC }

{ @routine $6E9DD0 DScriptParserSelectCurrentStateMachine }
function DScriptParserSelectCurrentStateMachine: Integer; stdcall;
begin
  DMScript.FActiveParser := DMScript.FCurrentStateMachine.FStack.FData;
  Result := ParserObjToScriptHandle(DMScript.FActiveParser);
end;
{ @end $6E9DD0 }

{ @routine $6E9DF4 DScriptParserSelectGameObject }
function DScriptParserSelectGameObject(const gohandle: Integer): Integer; stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
    DMScript.FActiveParser := GameObject.GetStateMachine.FStack.FData
  else
    DMScript.FActiveParser := nil;
  Result := ParserObjToScriptHandle(DMScript.FActiveParser);
end;
{ @end $6E9DF4 }

{ @routine $6E9E3C DScriptParserSelectGroup }
function DScriptParserSelectGroup(const grhandle: Integer): Integer; stdcall;
var
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
    DMScript.FActiveParser := Group.FStateMachine.FStack.FData
  else
    DMScript.FActiveParser := nil;
  Result := ParserObjToScriptHandle(DMScript.FActiveParser);
end;
{ @end $6E9E3C }

{ @routine $6E9E80 DScriptParserSelectPlayer }
function DScriptParserSelectPlayer(const plhandle: Integer): Integer; stdcall;
var
  Player: TXPlayer;
begin
  Player := DMScript.GetPlayerByHandle(plhandle);
  if Player <> nil then
    DMScript.FActiveParser := Player.FStateMachine.FStack.FData
  else
    DMScript.FActiveParser := nil;
  Result := ParserObjToScriptHandle(DMScript.FActiveParser);
end;
{ @end $6E9E80 }

{ @routine $6E9EC4 DScriptParserCreateCurrentStateMachine }
function DScriptParserCreateCurrentStateMachine: Integer; stdcall;
begin
  DMScript.FActiveParser := DMScript.FCurrentStateMachine.FStack.GetOrCreateStack;
  Result := ParserObjToScriptHandle(DMScript.FActiveParser);
end;
{ @end $6E9EC4 }

{ @routine $6E9EEC DScriptParserCreateGameObject }
function DScriptParserCreateGameObject(const gohandle: Integer): Integer; stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
    DMScript.FActiveParser := GameObject.GetStateMachine.FStack.GetOrCreateStack
  else
    DMScript.FActiveParser := nil;
  Result := ParserObjToScriptHandle(DMScript.FActiveParser);
end;
{ @end $6E9EEC }

{ @routine $6E9F38 DScriptParserCreateGroup }
function DScriptParserCreateGroup(const grhandle: Integer): Integer; stdcall;
var
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
  begin
    DMScript.FActiveParser := Group.FStateMachine.FStack.GetOrCreateStack;
    {$IFDEF CPUX86_64}{$IFDEF FPC}
    UnregisterParserChildren(DMScript.FActiveParser);
    {$ENDIF}{$ENDIF}
    DMScript.FActiveParser.Clear;
  end
  else
    DMScript.FActiveParser := nil;
  Result := ParserObjToScriptHandle(DMScript.FActiveParser);
end;
{ @end $6E9F38 }

{ @routine $6E9F8C DScriptParserCreatePlayer }
function DScriptParserCreatePlayer(const plhandle: Integer): Integer; stdcall;
var
  Player: TXPlayer;
begin
  Player := DMScript.GetPlayerByHandle(plhandle);
  if Player <> nil then
  begin
    DMScript.FActiveParser := Player.FStateMachine.FStack.GetOrCreateStack;
  end
  else
    DMScript.FActiveParser := nil;
  Result := ParserObjToScriptHandle(DMScript.FActiveParser);
end;
{ @end $6E9F8C }

{ @routine $6E9FD4 DScriptParserFreeCurrentStateMachine }
procedure DScriptParserFreeCurrentStateMachine; stdcall;
begin
  {$IFDEF CPUX86_64}{$IFDEF FPC}
  UnregisterParserTree(DMScript.FCurrentStateMachine.FStack.FData);
  {$ENDIF}{$ENDIF}
  DMScript.FCurrentStateMachine.FStack.FreeStack;
end;
{ @end $6E9FD4 }

{ @routine $6E9FE8 DScriptParserFreeGameObject }
procedure DScriptParserFreeGameObject(const gohandle: Integer); stdcall;
var
  GameObject: TXGameObject;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if GameObject <> nil then
  begin
    {$IFDEF CPUX86_64}{$IFDEF FPC}
    UnregisterParserTree(GameObject.GetStateMachine.FStack.FData);
    {$ENDIF}{$ENDIF}
    GameObject.GetStateMachine.FStack.FreeStack;
  end;
end;
{ @end $6E9FE8 }

{ @routine $6EA014 DScriptParserFreeGroup }
procedure DScriptParserFreeGroup(const grhandle: Integer); stdcall;
var
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
  begin
    {$IFDEF CPUX86_64}{$IFDEF FPC}
    UnregisterParserTree(Group.FStateMachine.FStack.FData);
    {$ENDIF}{$ENDIF}
    Group.FStateMachine.FStack.FreeStack;
  end;
end;
{ @end $6EA014 }

{ @routine $6EA038 DScriptParserFreePlayer }
procedure DScriptParserFreePlayer(const plhandle: Integer); stdcall;
var
  Player: TXPlayer;
begin
  Player := DMScript.GetPlayerByHandle(plhandle);
  if Player <> nil then
  begin
    {$IFDEF CPUX86_64}{$IFDEF FPC}
    UnregisterParserTree(Player.FStateMachine.FStack.FData);
    {$ENDIF}{$ENDIF}
    Player.FStateMachine.FStack.FreeStack;
  end;
end;
{ @end $6EA038 }

{ @routine $6EA05C DScriptParserSelectStateMachineByHandle }
function DScriptParserSelectStateMachineByHandle(const handle: Integer): Integer; stdcall;
var
  Machine: TXStateMachine;
begin
  {$IFDEF CPUX86_64}{$IFDEF FPC}
  Machine := DMScript.GetStateMachineByHandle(handle);
  if Machine <> nil then
    DMScript.FActiveParser := Machine.FStack.FData
  else
    DMScript.FActiveParser := nil;
  {$ELSE}
  Machine := TXStateMachine(PtrInt(handle));
  DMScript.FActiveParser := Machine.FStack.FData;
  {$ENDIF}{$ELSE}
  Machine := TXStateMachine(PtrInt(handle));
  DMScript.FActiveParser := Machine.FStack.FData;
  {$ENDIF}
  Result := ParserObjToScriptHandle(DMScript.FActiveParser);
end;
{ @end $6EA05C }

{ @routine $6EA080 DScriptParserCreateStateMachineByHandle }
function DScriptParserCreateStateMachineByHandle(const handle: Integer): Integer; stdcall;
var
  Machine: TXStateMachine;
begin
  {$IFDEF CPUX86_64}{$IFDEF FPC}
  Machine := DMScript.GetStateMachineByHandle(handle);
  if Machine <> nil then
    DMScript.FActiveParser := Machine.FStack.GetOrCreateStack
  else
    DMScript.FActiveParser := nil;
  {$ELSE}
  Machine := TXStateMachine(PtrInt(handle));
  DMScript.FActiveParser := Machine.FStack.GetOrCreateStack;
  {$ENDIF}{$ELSE}
  Machine := TXStateMachine(PtrInt(handle));
  DMScript.FActiveParser := Machine.FStack.GetOrCreateStack;
  {$ENDIF}
  Result := ParserObjToScriptHandle(DMScript.FActiveParser);
end;
{ @end $6EA080 }

{ @routine $6EA0A8 DScriptParserFreeStateMachineByHandle }
procedure DScriptParserFreeStateMachineByHandle(const handle: Integer); stdcall;
{$IFDEF CPUX86_64}{$IFDEF FPC}
var
  Machine: TXStateMachine;
{$ENDIF}{$ENDIF}
begin
  {$IFDEF CPUX86_64}{$IFDEF FPC}
  Machine := DMScript.GetStateMachineByHandle(handle);
  if Machine <> nil then
  begin
    UnregisterParserTree(Machine.FStack.FData);
    Machine.FStack.FreeStack;
  end;
  {$ELSE}
  TXStateMachine(PtrInt(handle)).FStack.FreeStack;
  {$ENDIF}{$ELSE}
  TXStateMachine(PtrInt(handle)).FStack.FreeStack;
  {$ENDIF}
end;
{ @end $6EA0A8 }

{ @routine $6EA0BC DScriptParserSelectByKey }
function DScriptParserSelectByKey(const aparser: AnsiString): Integer; stdcall;
begin
  DMScript.FActiveParser := DMScript.FParserRoot.GetChild(aparser);
  Result := ParserObjToScriptHandle(DMScript.FActiveParser);
end;
{ @end $6EA0BC }

{ @routine $6EA0E8 DScriptParserSelectByHandle }
function DScriptParserSelectByHandle(const aparser: Integer): Integer; stdcall;
var
  Parser: TOSWParserStruct;
begin
  Parser := DMScript.GetParserStructByHandle(aparser);
  DMScript.FActiveParser := Parser;
  Result := ParserObjToScriptHandle(DMScript.FActiveParser);
end;
{ @end $6EA0E8 }

{ @routine $6EA120 DScriptParserSelectByHandleByKey }
function DScriptParserSelectByHandleByKey(const aparser: Integer; const akey: AnsiString): Integer; stdcall;
var
  Parser: TOSWParserStruct;
begin
  Parser := DMScript.GetParserStructByHandle(aparser);
  if Parser <> nil then
  begin
    DMScript.FActiveParser := Parser;
    DMScript.FActiveParser := DMScript.FActiveParser.GetChild(akey);
  end
  else
    DMScript.FActiveParser := nil;
  Result := ParserObjToScriptHandle(DMScript.FActiveParser);
end;
{ @end $6EA120 }

{ @routine $6EA174 DScriptParserSelectByHandleByIndex }
function DScriptParserSelectByHandleByIndex(const aparser: Integer; index: Integer): Integer; stdcall;
var
  Parser: TOSWParserStruct;
begin
  Parser := DMScript.GetParserStructByHandle(aparser);
  if Parser <> nil then
  begin
    DMScript.FActiveParser := Parser;
    if Cardinal(index) < DMScript.FActiveParser.GetCount then
      DMScript.FActiveParser := DMScript.FActiveParser.GetChildByIndex(index)
    else DMScript.FActiveParser := nil;
  end
  else DMScript.FActiveParser := nil;
  Result := ParserObjToScriptHandle(DMScript.FActiveParser);
end;
{ @end $6EA174 }

{ @routine $6EA1FC DScriptParserCopyFromByKey }
function DScriptParserCopyFromByKey(const aparser: AnsiString): Boolean; stdcall;
var
  Parser: TOSWParserStruct;
begin
  Result := False;
  if DMScript.FActiveParser <> nil then
  begin
    Parser := DMScript.FParserRoot.GetChild(aparser);
    if Parser <> nil then
    begin
      {$IFDEF CPUX86_64}{$IFDEF FPC}
      UnregisterParserChildren(DMScript.FActiveParser);
      {$ENDIF}{$ENDIF}
      DMScript.FActiveParser.Clear;
      DMScript.FActiveParser.Assign(Parser, True);
      Result := True;
    end;
  end;
end;
{ @end $6EA1FC }

{ @routine $6EA24C DScriptParserCopyToByKey }
function DScriptParserCopyToByKey(const aparser: AnsiString): Boolean; stdcall;
var
  Parser: TOSWParserStruct;
begin
  Result := False;
  if DMScript.FActiveParser <> nil then
  begin
    Parser := DMScript.FParserRoot.GetChild(aparser);
    if Parser <> nil then
    begin
      {$IFDEF CPUX86_64}{$IFDEF FPC}
      UnregisterParserChildren(Parser);
      {$ENDIF}{$ENDIF}
      Parser.Clear;
      Parser.Assign(DMScript.FActiveParser, True);
      Result := True;
    end;
  end;
end;
{ @end $6EA24C }

{ @routine $6EA298 DScriptParserCopyFromByHandle }
function DScriptParserCopyFromByHandle(const aparser: Integer): Boolean; stdcall;
var
  Parser: TOSWParserStruct;
begin
  Result := False;
  Parser := DMScript.GetParserStructByHandle(aparser);
  if (DMScript.FActiveParser <> nil) and (Parser <> nil) then
  begin
    {$IFDEF CPUX86_64}{$IFDEF FPC}
    UnregisterParserChildren(DMScript.FActiveParser);
    {$ENDIF}{$ENDIF}
    DMScript.FActiveParser.Clear;
    DMScript.FActiveParser.Assign(Parser, True);
    Result := True;
  end;
end;
{ @end $6EA298 }

{ @routine $6EA2E8 DScriptParserCopyToByHandle }
function DScriptParserCopyToByHandle(const aparser: Integer): Boolean; stdcall;
var
  Parser: TOSWParserStruct;
begin
  Result := False;
  Parser := DMScript.GetParserStructByHandle(aparser);
  if (DMScript.FActiveParser <> nil) and (Parser <> nil) then
  begin
    {$IFDEF CPUX86_64}{$IFDEF FPC}
    UnregisterParserChildren(Parser);
    {$ENDIF}{$ENDIF}
    Parser.Clear;
    Parser.Assign(DMScript.FActiveParser, True);
    Result := True;
  end;
end;
{ @end $6EA2E8 }

{ @routine $6EA334 DScriptParserSaveToFile }
function DScriptParserSaveToFile(const afilename: AnsiString): Boolean; stdcall;
var
  Document: TOSWParserEx;
begin
  Result := False;
  if DMScript.FActiveParser <> nil then
  begin
    Document := TOSWParserEx.Create;
    try
      Document.AddSection(nil, '', '', '').Assign(DMScript.FActiveParser, True);
      Document.SaveToFile(afilename);
      Result := True;
    finally
      Document.Free;
    end;
  end;
end;
{ @end $6EA334 }

{ @routine $6EA3BC DScriptParserLoadFromFile }
function DScriptParserLoadFromFile(const afilename: AnsiString): Boolean; stdcall;
var
  Document: TOSWParserEx;
begin
  Result := False;
  if DMScript.FActiveParser <> nil then
  begin
    Document := TOSWParserEx.Create;
    try
      {$IFDEF CPUX86_64}{$IFDEF FPC}
      UnregisterParserChildren(DMScript.FActiveParser);
      {$ENDIF}{$ENDIF}
      DMScript.FActiveParser.Clear;
      if Document.LoadFromFile(afilename) then
      begin
        if Document.GetCount > 0 then DMScript.FActiveParser.Assign(Document.GetSection(0), True);
        Result := True;
      end;
    finally
      Document.Free;
    end;
  end;
end;
{ @end $6EA3BC }

{ @routine $6EA460 DScriptParserSaveToFileByHandle }
function DScriptParserSaveToFileByHandle(const parser: Integer; const filename: AnsiString): Boolean; stdcall;
var
  Document: TOSWParserEx;
  ParserObj: TOSWParserStruct;
begin
  Result := False;
  ParserObj := DMScript.GetParserStructByHandle(parser);
  if ParserObj <> nil then
  begin
    Document := TOSWParserEx.Create;
    try
      Document.AddSection(nil, '', '', '').Assign(ParserObj, True);
      Document.SaveToFile(filename);
      Result := True;
    finally
      Document.Free;
    end;
  end;
end;
{ @end $6EA460 }

{ @routine $6EA4EC DScriptParserLoadFromFileByHandle }
function DScriptParserLoadFromFileByHandle(const parser: Integer; const filename: AnsiString): Boolean; stdcall;
var
  Document: TOSWParserEx;
  ParserObj: TOSWParserStruct;
begin
  Result := False;
  ParserObj := DMScript.GetParserStructByHandle(parser);
  if ParserObj <> nil then
  begin
    Document := TOSWParserEx.Create;
    try
      {$IFDEF CPUX86_64}{$IFDEF FPC}
      UnregisterParserChildren(ParserObj);
      {$ENDIF}{$ENDIF}
      ParserObj.Clear;
      if Document.LoadFromFile(filename) then
      begin
        if Document.GetCount > 0 then ParserObj.Assign(Document.GetSection(0), True);
        Result := True;
      end;
    finally
      Document.Free;
    end;
  end;
end;
{ @end $6EA4EC }

{ @routine $6EA590 DScriptParserGetFilesInRoot }
function DScriptParserGetFilesInRoot(const aroot: AnsiString): Boolean; stdcall;
var
  Files: TStringList;
  I: Integer;
begin
  Result := False;
  if DMScript.FActiveParser <> nil then
  begin
    {$IFDEF CPUX86_64}{$IFDEF FPC}
    UnregisterParserChildren(DMScript.FActiveParser);
    {$ENDIF}{$ENDIF}
    DMScript.FActiveParser.Clear;
    Files := TStringList.Create;
    DMScript.RefreshFileList(aroot, Files);
    for I := 0 to Files.Count - 1 do
      DMScript.FActiveParser.WriteAsString(IntToStr(I), Files[I]);
    Files.Free;
    Result := True;
  end;
end;
{ @end $6EA590 }

{ @routine $6EA660 DScriptParserSetValueByKey }
procedure DScriptParserSetValueByKey(const akey: AnsiString; const avalue: AnsiString); stdcall;
begin
  if DMScript.FActiveParser <> nil then
    DMScript.FActiveParser.WriteAsString(akey, avalue);
end;
{ @end $6EA660 }

{ @routine $6EA688 DScriptParserSetWideValueByKey }
procedure DScriptParserSetWideValueByKey(const akey: AnsiString; avaluearg: Integer); stdcall;
begin
  avaluearg := ClampValue(avaluearg, 0, 255);
  if DMScript.FActiveParser <> nil then
    DMScript.FActiveParser.WriteAsWideString(akey, gWideStrings[avaluearg]);
end;
{ @end $6EA688 }

{ @routine $6EA6C8 DScriptParserSetIntValueByKey }
procedure DScriptParserSetIntValueByKey(const akey: AnsiString; const avalue: Integer); stdcall;
begin
  if DMScript.FActiveParser <> nil then
    DMScript.FActiveParser.WriteAsInteger(akey, avalue);
end;
{ @end $6EA6C8 }

{ @routine $6EA6F0 DScriptParserSetFloatValueByKey }
procedure DScriptParserSetFloatValueByKey(const akey: AnsiString; const avalue: Single); stdcall;
begin
  if DMScript.FActiveParser <> nil then
    DMScript.FActiveParser.WriteAsSingle(akey, avalue);
end;
{ @end $6EA6F0 }

{ @routine $6EA718 DScriptParserSetBoolValueByKey }
procedure DScriptParserSetBoolValueByKey(const akey: AnsiString; const avalue: Boolean); stdcall;
begin
  if DMScript.FActiveParser <> nil then
    DMScript.FActiveParser.WriteAsBoolean(akey, avalue);
end;
{ @end $6EA718 }

{ @routine $6EA740 DScriptParserSetValueByIndex }
procedure DScriptParserSetValueByIndex(index: Integer; const avalue: AnsiString); stdcall;
begin
  if (DMScript.FActiveParser <> nil) and (index >= 0) and (index < DMScript.FActiveParser.GetCount) then
    DMScript.FActiveParser.GetChildByIndex(index).Value := avalue;
end;
{ @end $6EA740 }

{ @routine $6EA788 DScriptParserSetWideValueByIndex }
procedure DScriptParserSetWideValueByIndex(index: Integer; avaluearg: Integer); stdcall;
begin
  avaluearg := ClampValue(avaluearg, 0, 255);
  if (DMScript.FActiveParser <> nil) and (index >= 0) and (index < DMScript.FActiveParser.GetCount) then
    DMScript.FActiveParser.GetChildByIndex(index).SetAsWideString(gWideStrings[avaluearg]);
end;
{ @end $6EA788 }

{ @routine $6EA7E8 DScriptParserSetIntValueByIndex }
procedure DScriptParserSetIntValueByIndex(index: Integer; const avalue: Integer); stdcall;
begin
  if ((DMScript.FActiveParser <> nil) and (index >= 0)) and (index < DMScript.FActiveParser.GetCount) then
    DMScript.FActiveParser.GetChildByIndex(index).SetAsInteger(avalue);
end;
{ @end $6EA7E8 }

{ @routine $6EA82C DScriptParserSetFloatValueByIndex }
procedure DScriptParserSetFloatValueByIndex(index: Integer; const avalue: Single); stdcall;
begin
  if ((DMScript.FActiveParser <> nil) and (index >= 0)) and (index < DMScript.FActiveParser.GetCount) then
    DMScript.FActiveParser.GetChildByIndex(index).SetAsSingle(avalue);
end;
{ @end $6EA82C }

{ @routine $6EA870 DScriptParserSetBoolValueByIndex }
procedure DScriptParserSetBoolValueByIndex(index: Integer; const avalue: Boolean); stdcall;
begin
  if (DMScript.FActiveParser <> nil) and (index >= 0) and (index < DMScript.FActiveParser.GetCount) then
    DMScript.FActiveParser.GetChildByIndex(index).SetAsBoolean(avalue);
end;
{ @end $6EA870 }

{ @routine $6EA8B4 DScriptParserSetValueByKeyByHandle }
procedure DScriptParserSetValueByKeyByHandle(aparser: Integer; const akey: AnsiString; const avalue: AnsiString); stdcall;
var
  Parser: TOSWParserStruct;
begin
  Parser := DMScript.GetParserStructByHandle(aparser);
  if Parser <> nil then
    Parser.WriteAsString(akey, avalue);
end;
{ @end $6EA8B4 }

{ @routine $6EA8E0 DScriptParserSetWideValueByKeyByHandle }
procedure DScriptParserSetWideValueByKeyByHandle(aparser: Integer; const akey: AnsiString; avaluearg: Integer); stdcall;
var
  Parser: TOSWParserStruct;
begin
  avaluearg := ClampValue(avaluearg, 0, 255);
  Parser := DMScript.GetParserStructByHandle(aparser);
  if Parser <> nil then
    Parser.WriteAsWideString(akey, gWideStrings[avaluearg]);
end;
{ @end $6EA8E0 }

{ @routine $6EA924 DScriptParserSetIntValueByKeyByHandle }
procedure DScriptParserSetIntValueByKeyByHandle(aparser: Integer; const akey: AnsiString; const avalue: Integer); stdcall;
var
  Parser: TOSWParserStruct;
begin
  Parser := DMScript.GetParserStructByHandle(aparser);
  if Parser <> nil then
    Parser.WriteAsInteger(akey, avalue);
end;
{ @end $6EA924 }

{ @routine $6EA950 DScriptParserSetFloatValueByKeyByHandle }
procedure DScriptParserSetFloatValueByKeyByHandle(aparser: Integer; const akey: AnsiString; const avalue: Single); stdcall;
var
  Parser: TOSWParserStruct;
begin
  Parser := DMScript.GetParserStructByHandle(aparser);
  if Parser <> nil then
    Parser.WriteAsSingle(akey, avalue);
end;
{ @end $6EA950 }

{ @routine $6EA97C DScriptParserSetBoolValueByKeyByHandle }
procedure DScriptParserSetBoolValueByKeyByHandle(aparser: Integer; const akey: AnsiString; const avalue: Boolean); stdcall;
var
  Parser: TOSWParserStruct;
begin
  Parser := DMScript.GetParserStructByHandle(aparser);
  if Parser <> nil then
    Parser.WriteAsBoolean(akey, avalue);
end;
{ @end $6EA97C }

{ @routine $6EA9A8 DScriptParserGetValueByKey }
function DScriptParserGetValueByKey(const akey: AnsiString): AnsiString; stdcall;
begin
  if DMScript.FActiveParser <> nil then
    Result := DMScript.FActiveParser.ReadAsString(akey, '')
  else
    Result := EmptyStr;
end;
{ @end $6EA9A8 }

{ @routine $6EA9E4 DScriptParserGetWideValueByKey }
procedure DScriptParserGetWideValueByKey(const akey: AnsiString; avaluearg: Integer); stdcall;
begin
  avaluearg := ClampValue(avaluearg, 0, 255);
  if DMScript.FActiveParser <> nil then
    gWideStrings[avaluearg] := DMScript.FActiveParser.ReadAsWideString(akey, '')
  else
    gWideStrings[avaluearg] := EmptyWideStr;
end;
{ @end $6EA9E4 }

{ @routine $6EAA78 DScriptParserGetIntValueByKey }
function DScriptParserGetIntValueByKey(const akey: AnsiString): Integer; stdcall;
begin
  if DMScript.FActiveParser <> nil then
    Result := DMScript.FActiveParser.ReadAsInteger(akey, 0)
  else
    Result := 0;
end;
{ @end $6EAA78 }

{ @routine $6EAAA0 DScriptParserGetFloatValueByKey }
function DScriptParserGetFloatValueByKey(const akey: AnsiString): Single; stdcall;
begin
  if DMScript.FActiveParser <> nil then
    Result := DMScript.FActiveParser.ReadAsSingle(akey, 0.0)
  else
    Result := 0.0;
end;
{ @end $6EAAA0 }

{ @routine $6EAAD4 DScriptParserGetBoolValueByKey }
function DScriptParserGetBoolValueByKey(const akey: AnsiString): Boolean; stdcall;
begin
  if DMScript.FActiveParser <> nil then
    Result := DMScript.FActiveParser.ReadAsBoolean(akey, False)
  else
    Result := False;
end;
{ @end $6EAAD4 }

{ @routine $6EAAFC DScriptParserGetValueByKeyByHandle }
function DScriptParserGetValueByKeyByHandle(aparser: Integer; const akey: AnsiString): AnsiString; stdcall;
var
  Parser: TOSWParserStruct;
begin
  Parser := DMScript.GetParserStructByHandle(aparser);
  if Parser <> nil then
    Result := Parser.ReadAsString(akey, '')
  else
    Result := EmptyStr;
end;
{ @end $6EAAFC }

{ @routine $6EAB3C DScriptParserGetWideValueByKeyByHandle }
procedure DScriptParserGetWideValueByKeyByHandle(aparser: Integer; const akey: AnsiString; avaluearg: Integer); stdcall;
var
  Parser: TOSWParserStruct;
begin
  avaluearg := ClampValue(avaluearg, 0, 255);
  Parser := DMScript.GetParserStructByHandle(aparser);
  if Parser <> nil then
    gWideStrings[avaluearg] := Parser.ReadAsWideString(akey, '')
  else
    gWideStrings[avaluearg] := EmptyWideStr;
end;
{ @end $6EAB3C }

{ @routine $6EABD4 DScriptParserGetIntValueByKeyByHandle }
function DScriptParserGetIntValueByKeyByHandle(aparser: Integer; const akey: AnsiString): Integer; stdcall;
var
  Parser: TOSWParserStruct;
begin
  Parser := DMScript.GetParserStructByHandle(aparser);
  if Parser <> nil then
    Result := Parser.ReadAsInteger(akey, 0)
  else
    Result := 0;
end;
{ @end $6EABD4 }

{ @routine $6EAC00 DScriptParserGetFloatValueByKeyByHandle }
function DScriptParserGetFloatValueByKeyByHandle(aparser: Integer; const akey: AnsiString): Single; stdcall;
var
  Parser: TOSWParserStruct;
begin
  Parser := DMScript.GetParserStructByHandle(aparser);
  if Parser <> nil then Result := Parser.ReadAsSingle(akey, 0)
  else Result := 0;
end;
{ @end $6EAC00 }

{ @routine $6EAC38 DScriptParserGetBoolValueByKeyByHandle }
function DScriptParserGetBoolValueByKeyByHandle(aparser: Integer; const akey: AnsiString): Boolean; stdcall;
var
  Parser: TOSWParserStruct;
begin
  Parser := DMScript.GetParserStructByHandle(aparser);
  if Parser <> nil then
    Result := Parser.ReadAsBoolean(akey, False)
  else
    Result := False;
end;
{ @end $6EAC38 }

{ @routine $6EAC64 DScriptParserGetValueByIndex }
function DScriptParserGetValueByIndex(index: Integer): AnsiString; stdcall;
begin
  if (DMScript.FActiveParser <> nil) and (index >= 0) and (index < DMScript.FActiveParser.GetCount) then
    Result := DMScript.FActiveParser.GetChildByIndex(index).Value
  else
    Result := EmptyStr;
end;
{ @end $6EAC64 }

{ @routine $6EACC0 DScriptParserGetWideValueByIndex }
procedure DScriptParserGetWideValueByIndex(index: Integer; avaluearg: Integer); stdcall;
begin
  avaluearg := ClampValue(avaluearg, 0, 255);
  if (DMScript.FActiveParser <> nil) and (index >= 0) and (index < DMScript.FActiveParser.GetCount) then
    gWideStrings[avaluearg] := DMScript.FActiveParser.GetChildByIndex(index).GetAsWideString
  else
    gWideStrings[avaluearg] := EmptyWideStr;
end;
{ @end $6EACC0 }

{ @routine $6EAD70 DScriptParserGetIntValueByIndex }
function DScriptParserGetIntValueByIndex(index: Integer): Integer; stdcall;
begin
  if ((DMScript.FActiveParser <> nil) and (index >= 0)) and (index < DMScript.FActiveParser.GetCount) then
    Result := DMScript.FActiveParser.GetChildByIndex(index).GetAsInteger
  else
    Result := 0;
end;
{ @end $6EAD70 }

{ @routine $6EADB4 DScriptParserGetFloatValueByIndex }
function DScriptParserGetFloatValueByIndex(index: Integer): Single; stdcall;
var
  ChildIndex: Integer;
  Script: TXDMScript;
begin
  ChildIndex := index;
  Script := DMScript;
  if Script.FActiveParser <> nil then
  begin
    if (ChildIndex >= 0) then
    begin
      if (ChildIndex < DMScript.FActiveParser.GetCount) then
      begin
        Result := DMScript.FActiveParser.GetChildByIndex(ChildIndex).GetAsSingle;
        Exit;
      end;
    end;
  end;
  Result := 0.0;
end;
{ @end $6EADB4 }

{ @routine $6EAE04 DScriptParserGetBoolValueByIndex }
function DScriptParserGetBoolValueByIndex(index: Integer): Boolean; stdcall;
begin
  if (DMScript.FActiveParser <> nil) and (index >= 0) and (index < DMScript.FActiveParser.GetCount) then
    Result := DMScript.FActiveParser.GetChildByIndex(index).GetAsBoolean
  else
    Result := False;
end;
{ @end $6EAE04 }

{ @routine $6EAE48 DScriptParserGetValueByIndexByHandle }
function DScriptParserGetValueByIndexByHandle(parser, index: Integer): AnsiString; stdcall;
var
  ParserObj: TOSWParserStruct;
begin
  ParserObj := DMScript.GetParserStructByHandle(parser);
  if (ParserObj <> nil) and (index >= 0) and (index < ParserObj.GetCount) then
    Result := ParserObj.GetChildByIndex(index).Value
  else
    Result := EmptyStr;
end;
{ @end $6EAE48 }

{ @routine $6EAEA4 DScriptParserGetWideValueByIndexByHandle }
procedure DScriptParserGetWideValueByIndexByHandle(parser, index: Integer; ValueArg: Integer); stdcall;
var
  ParserObj: TOSWParserStruct;
begin
  ValueArg := ClampValue(ValueArg, 0, 255);
  ParserObj := DMScript.GetParserStructByHandle(parser);
  if (ParserObj <> nil) and (index >= 0) and (index < ParserObj.GetCount) then
    gWideStrings[ValueArg] := ParserObj.GetChildByIndex(index).GetAsWideString
  else
    gWideStrings[ValueArg] := EmptyWideStr;
end;
{ @end $6EAEA4 }

{ @routine $6EAF50 DScriptParserGetIntValueByIndexByHandle }
function DScriptParserGetIntValueByIndexByHandle(parser, index: Integer): Integer; stdcall;
var
  ParserObj: TOSWParserStruct;
begin
  ParserObj := DMScript.GetParserStructByHandle(parser);
  if (ParserObj <> nil) and (index >= 0) and (index < ParserObj.GetCount) then
    Result := ParserObj.GetChildByIndex(index).GetAsInteger
  else
    Result := 0;
end;
{ @end $6EAF50 }

{ @routine $6EAF94 DScriptParserGetFloatValueByIndexByHandle }
function DScriptParserGetFloatValueByIndexByHandle(parser: Integer; index: Integer): Single; stdcall;
var
  ParserObj: TOSWParserStruct;
begin
  ParserObj := DMScript.GetParserStructByHandle(parser);
  if (ParserObj <> nil) and (index >= 0) and (index < ParserObj.GetCount) then
    Result := ParserObj.GetChildByIndex(index).GetAsSingle
  else
    Result := 0;
end;
{ @end $6EAF94 }

{ @routine $6EAFE4 DScriptParserGetBoolValueByIndexByHandle }
function DScriptParserGetBoolValueByIndexByHandle(parser, index: Integer): Boolean; stdcall;
var
  ParserObj: TOSWParserStruct;
begin
  ParserObj := DMScript.GetParserStructByHandle(parser);
  if (ParserObj <> nil) and (index >= 0) and (index < ParserObj.GetCount) then
    Result := ParserObj.GetChildByIndex(index).GetAsBoolean
  else
    Result := False;
end;
{ @end $6EAFE4 }

{ @routine $6EB028 DScriptParserGetCountByHandle }
function DScriptParserGetCountByHandle(handle: Integer): Integer; stdcall;
var
  Parser: TOSWParserStruct;
begin
  Parser := DMScript.GetParserStructByHandle(handle);
  if Parser <> nil then
    Result := Parser.GetCount
  else
    Result := 0;
end;
{ @end $6EB028 }

{ @routine $6EB050 DScriptParserGetCountByKey }
function DScriptParserGetCountByKey(const akey: AnsiString): Integer; stdcall;
var
  Node: TOSWParserStruct;
begin
  if DMScript.FActiveParser <> nil then
  begin
    Node := DMScript.FActiveParser.GetChild(akey);
    if Node = nil then Result := 0
    else Result := Node.GetCount;
  end
  else
    Result := 0;
end;
{ @end $6EB050 }

{ @routine $6EB084 DScriptParserGetCountByIndex }
function DScriptParserGetCountByIndex(index: Integer): Integer; stdcall;
var
  ChildIndex: Integer;
  Script: TXDMScript;
  Node: TOSWParserStruct;
begin
  ChildIndex := index;
  Script := DMScript;
  if Script.FActiveParser <> nil then
  begin
    if (ChildIndex >= 0) then
    begin
      if (ChildIndex < DMScript.FActiveParser.GetCount) then
      begin
        Node := DMScript.FActiveParser.GetChildByIndex(ChildIndex);
        if (Node = nil) then
        begin
          Result := 0;
          Exit;
        end
        else
        begin
          Result := Node.GetCount;
          Exit;
        end;
      end;
    end;
  end;
  Result := 0;
end;
{ @end $6EB084 }

{ @routine $6EB0D0 DScriptParserGetKeyName }
function DScriptParserGetKeyName(aparser: Integer): AnsiString; stdcall;
var
  Parser: TOSWParserStruct;
begin
  Parser := DMScript.GetParserStructByHandle(aparser);
  if Parser <> nil then
    Result := Parser.Name
  else
    Result := '';
end;
{ @end $6EB0D0 }

{ @routine $6EB104 DScriptParserGetKeyIndex }
function DScriptParserGetKeyIndex(aparser: Integer; aIndex: Integer): AnsiString; stdcall;
var
  Parser: TOSWParserStruct;
begin
  Parser := DMScript.GetParserStructByHandle(aparser);
  if (Parser <> nil) and
    (Cardinal(aIndex) < Parser.GetCount) then
    Result := Parser.GetChildByIndex(aIndex).Name
  else Result := '';
end;
{ @end $6EB104 }

{ @routine $6EB168 DScriptParserGetFullKeyName }
function DScriptParserGetFullKeyName(aparser: Integer): AnsiString; stdcall;
var
  Parser: TOSWParserStruct;
begin
  Parser := DMScript.GetParserStructByHandle(aparser);
  if Parser <> nil then
    Result := Parser.GetFullKey
  else
    Result := '';
end;
{ @end $6EB168 }

{ @routine $6EB19C DScriptParserGetActiveParserHandle }
function DScriptParserGetActiveParserHandle: Integer; stdcall;
begin
  Result := ParserObjToScriptHandle(DMScript.FActiveParser);
end;
{ @end $6EB19C }

{ @routine $6EB1A8 DScriptParserGetMaxIntNameOfKey }
function DScriptParserGetMaxIntNameOfKey(aparser: Integer): Integer; stdcall;
var
  I: Integer;
  Parser: TOSWParserStruct;
begin
  Result := -1;
  Parser := DMScript.GetParserStructByHandle(aparser);
  if Parser <> nil then
    for I := Parser.GetCount - 1 downto 0 do
      Result := Math.Max(Result, StrToIntDef(Parser.GetChildByIndex(I).Name, -1));
end;
{ @end $6EB1A8 }

{ @routine $6EB204 DScriptParserFindChildIndexByEqualChildKey }
function DScriptParserFindChildIndexByEqualChildKey(const akey: AnsiString; const avalue: AnsiString): Integer; stdcall;
begin
  if DMScript.FActiveParser <> nil then
    for Result := DMScript.FActiveParser.GetCount - 1 downto 0 do
      if SameText(DMScript.FActiveParser.GetChildByIndex(Result).ReadAsString(akey, ''), avalue) then
        Exit;
  Result := -1;
end;
{ @end $6EB204 }

{ @routine $6EB29C DScriptParserFindChildIndexByNotEqualChildKey }
function DScriptParserFindChildIndexByNotEqualChildKey(const akey: AnsiString; const avalue: AnsiString): Integer; stdcall;
var
  Value: AnsiString;
begin
  if DMScript.FActiveParser <> nil then
    if avalue = '' then
    begin
      for Result := DMScript.FActiveParser.GetCount - 1 downto 0 do
        if DMScript.FActiveParser.GetChildByIndex(Result).ReadAsString(akey, '') <> '' then
          Exit;
    end
    else
      for Result := DMScript.FActiveParser.GetCount - 1 downto 0 do
      begin
        Value := DMScript.FActiveParser.GetChildByIndex(Result).ReadAsString(akey, '');
        if (Value <> '') and not SameText(Value, avalue) then
          Exit;
      end;
  Result := -1;
end;
{ @end $6EB29C }

{ @routine $6EB388 DScriptParserAddChildByIndex }
function DScriptParserAddChildByIndex(aparser: Integer; const achild: AnsiString): Integer; stdcall;
var
  Parser: TOSWParserStruct;
begin
  Parser := DMScript.GetParserStructByHandle(aparser);
  if Parser <> nil then
  begin
    DMScript.FActiveParser := Parser.AddChild(achild);
  end
  else
    DMScript.FActiveParser := nil;
  Result := ParserObjToScriptHandle(DMScript.FActiveParser);
end;
{ @end $6EB388 }

{ @routine $6EB3CC DScriptParserGetIndexOf }
function DScriptParserGetIndexOf(aparser: Integer): Integer; stdcall;
var
  Parser: TOSWParserStruct;
begin
  Parser := DMScript.GetParserStructByHandle(aparser);
  if (Parser <> nil) and (Parser.FParent <> nil) then
    Result := Parser.FParent.IndexOf(Parser)
  else
    Result := -1;
end;
{ @end $6EB3CC }

{ @routine $6EB400 DScriptParserGetParent }
function DScriptParserGetParent(aparser: Integer): Integer; stdcall;
var
  Parser: TOSWParserStruct;
begin
  Parser := DMScript.GetParserStructByHandle(aparser);
  if Parser <> nil then
    Result := ParserObjToScriptHandle(Parser.FParent)
  else
    Result := 0;
end;
{ @end $6EB400 }

{ @routine $6EB424 DScriptParserIsValueExistsByKeyByHandle }
function DScriptParserIsValueExistsByKeyByHandle(aparser: Integer; const akey: AnsiString): Boolean; stdcall;
var
  Parser: TOSWParserStruct;
begin
  Parser := DMScript.GetParserStructByHandle(aparser);
  if Parser <> nil then
    Result := Parser.IsExists(akey)
  else
    Result := False;
end;
{ @end $6EB424 }

// @unit-initialization $6EB480
// @unit-finalization $6EB450
initialization
finalization
end.
