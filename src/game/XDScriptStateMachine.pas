unit XDScriptStateMachine;

// Registration strings preserve the spelling and parameter names exposed to game scripts.
interface

uses dsUnit, XDMScript, XGroup, XGui, XMap, XPlayer, XStateMachine, OSWGeometry, OSWVectorLists, XGameObject, XProject, XRace, XStateMachineLibrary, XObjectCollection, dsBase;

function RegisterUnit(ScriptUnit: TDSUnit): Boolean; // @addr $6BE510

function DScriptCurrentStateOwner: Integer; stdcall; // @addr $6C3100
function DScriptCurrentState: AnsiString; stdcall; // @addr $6C3124 @ida "void __stdcall $name(char **a_Result);"
procedure DScriptSwitchTo(const state: AnsiString); stdcall; // @addr $6C315C
procedure DScriptExecuteState(const state: AnsiString); stdcall; // @addr $6C3174
function DScriptGetValueByName(const name: AnsiString): AnsiString; stdcall; // @addr $6C318C @ida "void __stdcall $name(char **a_Result, char * a_name);"
procedure DScriptSetValueByName(const name: AnsiString; const value: AnsiString); stdcall; // @addr $6C31A8
function DScriptGetFloatValueByName(const name: AnsiString): Single; stdcall; // @addr $6C31C4
procedure DScriptSetFloatValueByName(const name: AnsiString; value: Single); stdcall; // @addr $6C31E4
function DScriptGetIntValueByName(const name: AnsiString): Integer; stdcall; // @addr $6C3200
procedure DScriptSetIntValueByName(const name: AnsiString; value: Integer); stdcall; // @addr $6C3218
function DScriptGetValidGameObjectHandle(gohandle: Integer): Boolean; stdcall; // @addr $6C3234
function DScriptGetBoolValueByName(const name: AnsiString): Boolean; stdcall; // @addr $6C3254
procedure DScriptSetBoolValueByName(const name: AnsiString; value: Boolean); stdcall; // @addr $6C326C
function DScriptGetValueByIndex(index: Integer): AnsiString; stdcall; // @addr $6C3288 @ida "void __stdcall $name(char **a_Result, int a_index);"
procedure DScriptSetValueByIndex(index: Integer; const value: AnsiString); stdcall; // @addr $6C32A4
function DScriptGetFloatValueByIndex(index: Integer): Single; stdcall; // @addr $6C32C0
procedure DScriptSetFloatValueByIndex(index: Integer; value: Single); stdcall; // @addr $6C32E0
function DScriptGetIntValueByIndex(index: Integer): Integer; stdcall; // @addr $6C32FC
procedure DScriptSetIntValueByIndex(index: Integer; value: Integer); stdcall; // @addr $6C3314
function DScriptGetBoolValueByIndex(index: Integer): Boolean; stdcall; // @addr $6C3330
procedure DScriptSetBoolValueByIndex(index: Integer; value: Boolean); stdcall; // @addr $6C3348
procedure DScriptDeleteVariableByIndex(index: Integer); stdcall; // @addr $6C3364
function DScriptGetIndexByName(const name: AnsiString): Integer; stdcall; // @addr $6C3380
function DScriptGetNameByIndex(index: Integer): AnsiString; stdcall; // @addr $6C339C @ida "void __stdcall $name(char **a_Result, int a_index);"
procedure DScriptSetNameByIndex(index: Integer; const name: AnsiString); stdcall; // @addr $6C33B8
procedure DScriptSetVarsCount(count: Integer); stdcall; // @addr $6C33D4
function DScriptGetVarsCount: Integer; stdcall; // @addr $6C33EC
procedure DScriptArrayAffineVectorPush(x, y, z: Single); stdcall; // @addr $6C33FC
procedure DScriptArrayAffineVectorPop(var x: Single; var y: Single; var z: Single); stdcall; // @addr $6C342C
procedure DScriptArrayAffineVectorSetValueByIndex(index: Integer; x, y, z: Single); stdcall; // @addr $6C3460
procedure DScriptArrayAffineVectorGetValueByIndex(index: Integer; var x: Single; var y: Single; var z: Single); stdcall; // @addr $6C34A8
procedure DScriptArrayAffineVectorSwap(index0, index1: Integer); stdcall; // @addr $6C34F4
procedure DScriptArrayAffineVectorSetCount(count: Integer); stdcall; // @addr $6C3538
function DScriptArrayAffineVectorGetCount: Integer; stdcall; // @addr $6C3550
procedure DScriptArrayAffineVectorClear; stdcall; // @addr $6C355C
procedure DScriptArrayAffineVectorDeleteByRange(index0, index1: Integer); stdcall; // @addr $6C356C
procedure DScriptArrayAffineVectorDeleteByIndex(index: Integer); stdcall; // @addr $6C35B4
procedure DScriptArrayPushValue(value: Integer); stdcall; // @addr $6C35E0
function DScriptArrayPopValue: Integer; stdcall; // @addr $6C35F8
procedure DScriptArraySetValueByIndex(index: Integer; value: Integer); stdcall; // @addr $6C3608
function DScriptArrayGetValueByIndex(index: Integer): Integer; stdcall; // @addr $6C3638
function DScriptArrayGetIndexByValue(value: Integer): Integer; stdcall; // @addr $6C3668
procedure DScriptArraySwapValues(index1: Integer; index2: Integer); stdcall; // @addr $6C3680
procedure DScriptArraySetDirectCount(count: Integer); stdcall; // @addr $6C36C4
procedure DScriptArraySetCount(count: Integer); stdcall; // @addr $6C36DC
function DScriptArrayGetCount: Integer; stdcall; // @addr $6C3730
procedure DScriptArrayClear; stdcall; // @addr $6C373C
procedure DScriptArrayDeleteItemsByRange(index1: Integer; index2: Integer); stdcall; // @addr $6C374C
procedure DScriptArrayDeleteItemByIndex(index: Integer); stdcall; // @addr $6C3798
procedure DScriptArrayFlip; stdcall; // @addr $6C37C4
procedure DScriptArraySort(grow: Boolean); stdcall; // @addr $6C3850
procedure DScriptClearVariables; stdcall; // @addr $6C39B8
function DScriptGetValueExistedByIndex(index: Integer): Boolean; stdcall; // @addr $6C39CC
function DScriptGetValueExistedByName(const name: AnsiString): Boolean; stdcall; // @addr $6C39E4
procedure DScriptStateMachineClearVariables(const handle: Integer); stdcall; // @addr $6C39FC
procedure DScriptStateMachineClear(const handle: Integer); stdcall; // @addr $6C3A18
procedure DScriptStateMachineClearStates(const handle: Integer); stdcall; // @addr $6C3A34
procedure DScriptStateMachineStateAdd(const handle: Integer; const state: AnsiString); stdcall; // @addr $6C3A50
procedure DScriptStateMachineStateAddCodeLine(const handle: Integer; const state, codeline: AnsiString); stdcall; // @addr $6C3A80
procedure DScriptStateMachineLoadFromFile(const handle: Integer; const filename: AnsiString); stdcall; // @addr $6C3AD0
function DScriptGetStateMachineFileName(const handle: Integer): AnsiString; stdcall; // @addr $6C3AF4 @ida "void __stdcall $name(char **a_Result, int a_handle);"
function DScriptStateMachineLibraryGet(const filename: AnsiString): Integer; stdcall; // @addr $6C3B1C
function DScriptStateMachineLibraryGetOrAdd(const filename: AnsiString): Integer; stdcall; // @addr $6C3B38
function DScriptStateMachineLibraryGetOrAddExt(const filename: AnsiString; const compile: Boolean; const compilestate: AnsiString): Integer; stdcall; // @addr $6C3B54
function DScriptStateMachineCurrentState(const handle: Integer): AnsiString; stdcall; // @addr $6C3BA8 @ida "void __stdcall $name(char **a_Result, int a_handle);"
procedure DScriptStateMachineSwitchTo(const handle: Integer; const state: AnsiString); stdcall; // @addr $6C3BE8
procedure DScriptStateMachineExecuteState(const handle: Integer; const state: AnsiString; const taghandle: Integer); stdcall; // @addr $6C3C08
function DScriptStateMachineGetValueByName(const handle: Integer; const name: AnsiString): AnsiString; stdcall; // @addr $6C3C3C @ida "void __stdcall $name(char **a_Result, int a_handle, char * a_name);"
procedure DScriptStateMachineSetValueByName(const handle: Integer; const name: AnsiString; const value: AnsiString); stdcall; // @addr $6C3C74
function DScriptStateMachineGetFloatValueByName(const handle: Integer; const name: AnsiString): Single; stdcall; // @addr $6C3C98
procedure DScriptStateMachineSetFloatValueByName(const handle: Integer; const name: AnsiString; value: Single); stdcall; // @addr $6C3CC8
function DScriptStateMachineGetIntValueByName(const handle: Integer; const name: AnsiString): Integer; stdcall; // @addr $6C3CEC
procedure DScriptStateMachineSetIntValueByName(const handle: Integer; const name: AnsiString; value: Integer); stdcall; // @addr $6C3D10
function DScriptStateMachineGetBoolValueByName(const handle: Integer; const name: AnsiString): Boolean; stdcall; // @addr $6C3D34
procedure DScriptStateMachineSetBoolValueByName(const handle: Integer; const name: AnsiString; value: Boolean); stdcall; // @addr $6C3D58
function DScriptStateMachineGetValueByIndex(const handle: Integer; const index: Integer): AnsiString; stdcall; // @addr $6C3D7C @ida "void __stdcall $name(char **a_Result, int a_handle, int a_index);"
procedure DScriptStateMachineSetValueByIndex(const handle: Integer; const index: Integer; const value: AnsiString); stdcall; // @addr $6C3DB4
function DScriptStateMachineGetFloatValueByIndex(const handle: Integer; const index: Integer): Single; stdcall; // @addr $6C3DD8
procedure DScriptStateMachineSetFloatValueByIndex(const handle: Integer; const index: Integer; value: Single); stdcall; // @addr $6C3E08
function DScriptStateMachineGetIntValueByIndex(const handle: Integer; const index: Integer): Integer; stdcall; // @addr $6C3E2C
procedure DScriptStateMachineSetIntValueByIndex(const handle: Integer; const index: Integer; value: Integer); stdcall; // @addr $6C3E50
function DScriptStateMachineGetBoolValueByIndex(const handle: Integer; const index: Integer): Boolean; stdcall; // @addr $6C3E74
procedure DScriptStateMachineSetBoolValueByIndex(const handle: Integer; const index: Integer; value: Boolean); stdcall; // @addr $6C3E98
procedure DScriptStateMachineDeleteVariableByIndex(const handle: Integer; const index: Integer); stdcall; // @addr $6C3EBC
function DScriptStateMachineGetIndexByName(const handle: Integer; const name: AnsiString): Integer; stdcall; // @addr $6C3EE0
function DScriptStateMachineGetNameByIndex(const handle: Integer; const index: Integer): AnsiString; stdcall; // @addr $6C3F0C @ida "void __stdcall $name(char **a_Result, int a_handle, int a_index);"
procedure DScriptStateMachineSetNameByIndex(const handle: Integer; const index: Integer; const name: AnsiString); stdcall; // @addr $6C3F38
procedure DScriptStateMachineSetVarsCount(const handle: Integer; const count: Integer); stdcall; // @addr $6C3F5C
function DScriptStateMachineGetVarsCount(const handle: Integer): Integer; stdcall; // @addr $6C3F7C
function DScriptStateMachineGetFileScript(const handle: Integer): AnsiString; stdcall; // @addr $6C3FA0 @ida "void __stdcall $name(char **a_Result, int a_handle);"
function DScriptGetCurrentStateMachineHandle: Integer; stdcall; // @addr $6C3FD4
function DScriptStateMachineLibraryInstrMD5Checksum: AnsiString; stdcall; // @addr $6C3FE0 @ida "void __stdcall $name(char **a_Result);"
function DScriptStateMachineLibraryCodeMD5Checksum: AnsiString; stdcall; // @addr $6C3FF8 @ida "void __stdcall $name(char **a_Result);"
function DScriptStateMachineLibraryInstrSize: Integer; stdcall; // @addr $6C4010
function DScriptStateMachineLibraryCodeSize: Integer; stdcall; // @addr $6C4020
function DScriptStateMachineGlobalInstrSize: Integer; stdcall; // @addr $6C4030
function DScriptStateMachineGlobalCodeSize: Integer; stdcall; // @addr $6C4040
procedure DScriptStateMachineLibraryCompile; stdcall; // @addr $6C4050
procedure DScriptStateMachineLibraryFlush; stdcall; // @addr $6C40E4
procedure DScriptStateMachineLoadGlobal; stdcall; // @addr $6C4178
procedure DScriptStateMachineReloadGlobal; stdcall; // @addr $6C422C
procedure DScriptStateMachineGlobalVariablesSaveToParser(const handle: Integer; const justkey: AnsiString; const excludeprivate, addchild: Boolean); stdcall; // @addr $6C42E0
procedure DScriptStateMachineGlobalVariablesLoadFromParser(const handle: Integer; const justkey: AnsiString; const excludeprivate, findkey: Boolean); stdcall; // @addr $6C4318
procedure DScriptStateMachineGlobalVariablesLoadFromStack(const statemachinehandle: Integer; const keyclass, keyvar: AnsiString); stdcall; // @addr $6C434C
procedure DScriptStateMachineGlobalVariablesSaveToStack(const statemachinehandle: Integer; const keyclass, keyvar: AnsiString); stdcall; // @addr $6C437C
function DScriptGetAddrFunction(const func: AnsiString): Integer; stdcall; // @addr $6C43AC
function DScriptGetAddrGlobal(const keyclass, keyvar: AnsiString): Integer; stdcall; // @addr $6C43D8
function DScriptGetAddrInteger(var v: Integer): Integer; stdcall; // @addr $6C43F0
function DScriptGetAddrFloat(var v: Single): Integer; stdcall; // @addr $6C43FC
function DScriptGetAddrString(var v: AnsiString): Integer; stdcall; // @addr $6C4408
function DScriptGetAddrBoolean(var v: Boolean): Integer; stdcall; // @addr $6C4414
function DScriptGetAddrPointer(var v: Pointer): Integer; stdcall; // @addr $6C4420
function DScriptGetAddrByte(var v: Byte): Integer; stdcall; // @addr $6C442C
function DScriptGetAddrChar(var v: Char): Integer; stdcall; // @addr $6C4438
function DScriptGetAddrWord(var v: Word): Integer; stdcall; // @addr $6C4444
function DScriptGetPtrFunction(const func: AnsiString): Pointer; stdcall; // @addr $6C4450
function DScriptGetPtrGlobal(const keyclass, keyvar: AnsiString): Pointer; stdcall; // @addr $6C447C
function DScriptGetPtrInteger(var v: Integer): Pointer; stdcall; // @addr $6C4494
function DScriptGetPtrFloat(var v: Single): Pointer; stdcall; // @addr $6C44A0
function DScriptGetPtrString(var v: AnsiString): Pointer; stdcall; // @addr $6C44AC
function DScriptGetPtrBoolean(var v: Boolean): Pointer; stdcall; // @addr $6C44B8
function DScriptGetPtrPointer(var v: Pointer): Pointer; stdcall; // @addr $6C44C4
function DScriptGetPtrByte(var v: Byte): Pointer; stdcall; // @addr $6C44D0
function DScriptGetPtrChar(var v: Char): Pointer; stdcall; // @addr $6C44DC
function DScriptGetPtrWord(var v: Word): Pointer; stdcall; // @addr $6C44E8
function DScriptAddrToPointer(const addr: Integer): Pointer; stdcall; // @addr $6C44F4
function DScriptPointerToAddr(const p: Pointer): Integer; stdcall; // @addr $6C4500
procedure DScriptGetMem(var p: Pointer; size: Integer); stdcall; // @addr $6C450C
procedure DScriptReallocMem(var p: Pointer; size: Integer); stdcall; // @addr $6C4548
procedure DScriptFreeMem(const p: Pointer); stdcall; // @addr $6C4584
procedure DScriptMoveMem(const source: Pointer; var dest: Pointer; count: Integer); stdcall; // @addr $6C45C0
procedure DScriptFillMem(var p: Pointer; size, val: Integer); stdcall; // @addr $6C460C
function DScriptAssigned(const p: Pointer): Boolean; stdcall; // @addr $6C4650
procedure DScriptStateMachineRegisterUnitsToLog(funcs, consts, vars, types: Boolean); stdcall; // @addr $6C4660
procedure DScriptStateMachineReloadScript(const filescript: AnsiString); stdcall; // @addr $6C48CC
procedure DScriptStateMachineReloadLibrary; stdcall; // @addr $6C48E8
procedure DScriptStateMachineReloadGUI; stdcall; // @addr $6C48FC
procedure DScriptEvaluateCode(const code: AnsiString); stdcall; // @addr $6C4A0C
function DScriptEvaluateFile(const filename: AnsiString): Boolean; stdcall; // @addr $6C4A20
function DScriptEvaluateCodeThread(const code: AnsiString): Boolean; stdcall; // @addr $6C4A34
function DScriptEvaluateFileThread(const filename: AnsiString): Boolean; stdcall; // @addr $6C4A48
procedure DScriptLockThreadAcquire; stdcall; // @addr $6C4A5C
procedure DScriptLockThreadRelease; stdcall; // @addr $6C4A7C
function DScriptRefreshFileList(const path: AnsiString): Integer; stdcall; // @addr $6C4A9C
function DScriptGetFileListNameByIndex(const index: Integer): AnsiString; stdcall; // @addr $6C4AB0 @ida "void __stdcall $name(char **a_Result, int a_index);"
function DScriptStateMachineGetMapSMHandle: Integer; stdcall; // @addr $6C4AF0
function DScriptStateMachineGetGUISMHandle: Integer; stdcall; // @addr $6C4B00
function DScriptStateMachineGetGrpSMHandle(const racename: AnsiString): Integer; stdcall; // @addr $6C4B14
function DScriptStateMachineGetPlrSMHandle(const racename: AnsiString): Integer; stdcall; // @addr $6C4B3C
function DScriptStateMachineGetObjSMHandle(const racename, basename: AnsiString): Integer; stdcall; // @addr $6C4B64
function DScriptStateMachineGetGrpSMHandleByRaceInd(const raceind: Integer): Integer; stdcall; // @addr $6C4BB4
function DScriptStateMachineGetPlrSMHandleByRaceInd(const raceind: Integer): Integer; stdcall; // @addr $6C4BDC
function DScriptStateMachineGetObjSMHandleByRaceInd(const raceind: Integer; const basename: AnsiString): Integer; stdcall; // @addr $6C4C04
function DScriptStateMachineGetOwnerHndByHandle(const smhnd: Integer): Integer; stdcall; // @addr $6C4C64
function DScriptStateMachineGetStateNameByInd(const smhnd, stateind: Integer): AnsiString; stdcall; // @addr $6C4C84 @ida "void __stdcall $name(char **a_Result, int a_smhnd, int a_stateind);"
function DScriptStateMachineGetStateIndByName(const smhnd: Integer; const statename: AnsiString): Integer; stdcall; // @addr $6C4CBC
function DScriptStateMachineGetStateHndByInd(const smhnd, stateind: Integer): Integer; stdcall; // @addr $6C4CE4
function DScriptStateMachineGetStateHndByName(const smhnd: Integer; const statename: AnsiString): Integer; stdcall; // @addr $6C4D10
procedure DScriptStateMachineExecuteByInd(const smhnd, stateind: Integer); stdcall; // @addr $6C4D3C
procedure DScriptStateExecuteByHnd(const smhnd, statehnd: Integer); stdcall; // @addr $6C4D5C
procedure DScriptStateExecuteTagByHnd(const smhnd, statehnd, taghandle: Integer); stdcall; // @addr $6C4D94
procedure DScriptStateDirectExecuteByHnd(const smhnd, statehnd: Integer); stdcall; // @addr $6C4DD0
procedure DScriptStateDirectExecuteTagByHnd(const smhnd, statehnd, taghandle: Integer); stdcall; // @addr $6C4E08
function DScriptStateMachineGetArgsCount(const smhnd: Integer): Integer; stdcall; // @addr $6C4E44
function DScriptStateMachineGetArgIndByKey(const smhnd: Integer; const key: AnsiString; const size: Integer): Integer; stdcall; // @addr $6C4E70
function DScriptStateMachineGetArgKeyByInd(const smhnd, argind: Integer): AnsiString; stdcall; // @addr $6C4EA4 @ida "void __stdcall $name(char **a_Result, int a_smhnd, int a_argind);"
procedure DScriptStateMachineGetArgInfoByInd(const smhnd, argind: Integer; var key: AnsiString; var size: Integer; var typ: AnsiString; var enbl: Boolean); stdcall; // @addr $6C4EF8
function DScriptStateMachineGetArgDataByInd(const smhnd, argind: Integer): Pointer; stdcall; // @addr $6C4F8C
procedure DScriptStateMachineSetArgDataByInd(const smhnd, argind: Integer; data: Pointer); stdcall; // @addr $6C4FBC
function DScriptStateGetArgsCount(const statehnd: Integer): Integer; stdcall; // @addr $6C500C
function DScriptStateGetArgIndByKey(const statehnd: Integer; const key: AnsiString; const size: Integer): Integer; stdcall; // @addr $6C5030
function DScriptStateGetArgKeyByInd(const statehnd, argind: Integer): AnsiString; stdcall; // @addr $6C5058 @ida "void __stdcall $name(char **a_Result, int a_statehnd, int a_argind);"
procedure DScriptStateGetArgInfoByInd(const statehnd, argind: Integer; var key: AnsiString; var size: Integer; var typ: AnsiString; var enbl: Boolean); stdcall; // @addr $6C50E8
function DScriptStateGetArgDataByInd(const smhnd, statehnd, argind: Integer): Pointer; stdcall; // @addr $6C51C4
procedure DScriptStateSetArgDataByInd(const smhnd, statehnd, argind: Integer; data: Pointer); stdcall; // @addr $6C5230
function DScriptGetStateOwnerStateMachineHandle(const statehnd: Integer): Integer; stdcall; // @addr $6C52B4
function DScriptGetGameObjectStateMachineHandle(const gohnd: Integer): Integer; stdcall; // @addr $6C52DC
function DScriptGetGroupStateMachineHandle(const grhnd: Integer): Integer; stdcall; // @addr $6C5304
function DScriptGetPlayerStateMachineHandle(const plhnd: Integer): Integer; stdcall; // @addr $6C5324
function DScriptGetCurrentStateHandle: Integer; stdcall; // @addr $6C5344
function DScriptGetCurrentStateName: AnsiString; stdcall; // @addr $6C5350 @ida "void __stdcall $name(char **a_Result);"
function DScriptGetCurrentStateIndex: Integer; stdcall; // @addr $6C5380
function DScriptGetCurrentStateFileName: AnsiString; stdcall; // @addr $6C538C @ida "void __stdcall $name(char **a_Result);"
function DScriptGetCurrentStateMachineFileName: AnsiString; stdcall; // @addr $6C53E4 @ida "void __stdcall $name(char **a_Result);"
function DScriptGetCurrentStateIsUsedFile: Boolean; stdcall; // @addr $6C5400
function DScriptGetCurrentStateUsedFileName: AnsiString; stdcall; // @addr $6C5424 @ida "void __stdcall $name(char **a_Result);"
function DScriptGetTagObjectByStateMachine(const smhnd: Integer): Integer; stdcall; // @addr $6C545C
function DScriptCreateTypeBase(const typ: Pointer): Pointer; stdcall; // @addr $6C547C
procedure DScriptDestroyTypeBase(const typ: Pointer; var addr: Pointer); stdcall; // @addr $6C549C
procedure DScriptConstructorTypeBase(const typ, addr: Pointer); stdcall; // @addr $6C54B8
procedure DScriptDestructorTypeBase(const typ, addr: Pointer); stdcall; // @addr $6C54D0
function DScriptGetTypeNameByTypeBase(const typ: Pointer): AnsiString; stdcall; // @addr $6C54E8 @ida "void __stdcall $name(char **a_Result, void * a_typ);"
function DScriptGetTypeBaseByTypeName(const typnam: AnsiString; const findinserialtypes: Boolean): Pointer; stdcall; // @addr $6C5510
function DScriptGetStreamSizeTypeBase(const typ, addr: Pointer; const nam: AnsiString; const sm: Integer; useproc: Boolean): Integer; stdcall; // @addr $6C5554
procedure DScriptSaveStreamTypeBase(const fs: Integer; const typ, addr: Pointer; const nam: AnsiString; const sm: Integer; useproc: Boolean); stdcall; // @addr $6C5578
procedure DScriptLoadStreamTypeBase(const fs: Integer; const typ, addr: Pointer; const nam: AnsiString; const sm: Integer; useproc: Boolean); stdcall; // @addr $6C55A0
procedure DScriptMergeStreamTypeBase(const fs: Integer; const typdst, addr: Pointer; const nam: AnsiString; const sm: Integer; useproc: Boolean; const typsrc: Pointer; const compared: Boolean); stdcall; // @addr $6C55C8
procedure DScriptSeekStreamTypeBase(const fs: Integer; const typ: Pointer; const nam: AnsiString; const sm: Integer; useproc: Boolean); stdcall; // @addr $6C55F8
function DScriptIsSameTypeBase(const typ1, typ2: Pointer; const compared: Boolean): Boolean; stdcall; // @addr $6C561C
procedure DScriptAssignDataTypeBase(const typsrc, typdst, addrsrc, addrdst: Pointer; const compared: Boolean); stdcall; // @addr $6C5638
procedure DScriptSaveClassToFile(const filename, classname: AnsiString); stdcall; // @addr $6C565C
procedure DScriptMachineLibrarySaveSerialsToFile(const filename: AnsiString); stdcall; // @addr $6C56C0
procedure DScriptMachineLibraryToSerialTypes(const clean: Boolean); stdcall; // @addr $6C56DC
procedure DScriptSerializedToSerialTypes(const clean: Boolean); stdcall; // @addr $6C56F0
procedure DScriptCleanSerialTypes; stdcall; // @addr $6C5704
procedure DScriptArgumentsToSerialTypes(const smhnd: Integer); stdcall; // @addr $6C5710
procedure DScriptSaveSerialToParser(const parserhnd: Integer; clean: Boolean); stdcall; // @addr $6C5738
procedure DScriptLoadSerialFromParser(const parserhnd: Integer; clean: Boolean); stdcall; // @addr $6C5764
function DScriptSizeOfSerialTypes: Integer; stdcall; // @addr $6C5790

implementation

uses Classes, debug, dsTypeClass, OSWSerializer, XProperty{$IFDEF CPUX86_64}{$IFDEF FPC}, XScriptHandleTable{$ENDIF}{$ENDIF};

function StateMachineObjToScriptHandle(Obj: TObject): Integer; {$IFDEF FPC}inline;{$ENDIF}
{$IFDEF CPUX86_64}{$IFDEF FPC}
var
  H: Integer;
{$ENDIF}{$ENDIF}
begin
  {$IFDEF CPUX86_64}{$IFDEF FPC}
  if Obj = nil then
  begin
    Result := 0;
    Exit;
  end;
  if PPointer(Obj)^ = Pointer(TXStateMachine) then
  begin
    H := TXStateMachine(Obj).FScriptHandleCache;
    if (H > 0) and (ScriptHandleToPtr(H) = Pointer(Obj)) then
    begin
      Result := H;
      Exit;
    end;
    Result := ScriptObjToHandle(Obj);
    TXStateMachine(Obj).FScriptHandleCache := Result;
    Exit;
  end;
  Result := ScriptObjToHandle(Obj);
  {$ELSE}
  Result := Integer(PtrInt(Obj));
  {$ENDIF}{$ELSE}
  Result := PtrInt(Obj);
  {$ENDIF}
end;

function StateMachinePtrToScriptAddr(Ptr: Pointer): Integer; {$IFDEF FPC}inline;{$ENDIF}
{$IFDEF CPUX86_64}{$IFDEF FPC}
var
  RawSigned: PtrInt;
{$ENDIF}{$ENDIF}
begin
  {$IFDEF CPUX86_64}{$IFDEF FPC}
  if Ptr = nil then
    Result := 0
  else
  begin
    RawSigned := PtrInt(Ptr);
    if (RawSigned >= -$10000) and (RawSigned < $10000) then
      Result := Integer(RawSigned)
    else
      Result := ScriptPtrToHandle(Ptr);
  end;
  {$ELSE}
  Result := Integer(PtrInt(Ptr));
  {$ENDIF}{$ELSE}
  Result := PtrInt(Ptr);
  {$ENDIF}
end;

function StateMachineAddrToScriptPtr(Addr: Integer): Pointer; {$IFDEF FPC}inline;{$ENDIF}
begin
  {$IFDEF CPUX86_64}{$IFDEF FPC}
  if Addr = 0 then
    Result := nil
  else
  begin
    Result := ScriptHandleToPtr(TScriptHandle(Addr));
    if (Result = nil) and (Addr >= -$10000) and (Addr < $10000) then
      Result := Pointer(PtrInt(Addr));
  end;
  {$ELSE}
  Result := Pointer(PtrInt(Addr));
  {$ENDIF}{$ELSE}
  Result := Pointer(PtrInt(Addr));
  {$ENDIF}
end;

function StateMachineRawTagToScriptHandle(RawTag: PtrInt): Integer;
begin
  {$IFDEF CPUX86_64}{$IFDEF FPC}
  if RawTag = 0 then
    Result := 0
  else if (RawTag < Low(Int32)) or (RawTag > High(Int32)) then
    Result := ScriptObjToHandle(TObject(RawTag))
  else if RawTag < 0 then
    Result := Integer(RawTag)
  else if GlobalScriptHandleTable.IsValidHandle(TScriptHandle(RawTag)) then
    Result := Integer(RawTag)
  else if (RawTag >= $10000) and (DMScript.GetDetectClassInstance(RawTag) <> nil) then
    Result := ScriptObjToHandle(TObject(RawTag))
  else
    Result := Integer(RawTag);
  {$ELSE}
  Result := Integer(RawTag);
  {$ENDIF}{$ELSE}
  Result := RawTag;
  {$ENDIF}
end;

function StateMachineTagHandleToObj(TagHandle: Integer): TObject;
begin
  {$IFDEF CPUX86_64}{$IFDEF FPC}
  if TagHandle = 0 then
    Result := nil
  else if TagHandle > 0 then
  begin
    Result := ScriptHandleToObj(TScriptHandle(TagHandle));
    if Result = nil then
      Result := TObject(PtrInt(TagHandle));
  end
  else
    Result := TObject(PtrInt(TagHandle));
  {$ELSE}
  Result := TObject(PtrInt(TagHandle));
  {$ENDIF}{$ELSE}
  Result := TObject(PtrInt(TagHandle));
  {$ENDIF}
end;

function ArraySlotToScriptInt(Slot: Pointer): Integer;
{$IFDEF CPUX86_64}{$IFDEF FPC}
var
  Raw: PtrInt;
{$ENDIF}{$ENDIF}
begin
  {$IFDEF CPUX86_64}{$IFDEF FPC}
  Raw := PtrInt(Slot);
  if (Raw < Low(Int32)) or (Raw > High(Int32)) then
    Result := ScriptObjToHandle(TObject(Slot))
  else
    Result := Integer(Raw);
  {$ELSE}
  Result := Integer(PtrInt(Slot));
  {$ENDIF}{$ELSE}
  Result := PtrInt(Slot);
  {$ENDIF}
end;

{$IFDEF CPUX86_64}
{$IFDEF FPC}
procedure UnregisterStateMachineStates(Machine: TXStateMachine);
var
  I: Integer;
begin
  if Machine = nil then Exit;
  for I := Machine.StateCount - 1 downto 0 do
    ScriptUnregisterObj(Machine.GetStates(I));
end;
{$ENDIF}
{$ENDIF}

{ @routine $6BE510 RegisterUnit }
function RegisterUnit(ScriptUnit: TDSUnit): Boolean;
begin
  Result := False;
  ScriptUnit.CreateFunction(' function CurrentStateOwner(): Integer', @DScriptCurrentStateOwner);
  ScriptUnit.CreateFunction(' function CurrentState(): String', @DScriptCurrentState);
  ScriptUnit.CreateFunction('procedure SwitchTo(const state: String)', @DScriptSwitchTo);
  ScriptUnit.CreateFunction('procedure ExecuteState(const state: String)', @DScriptExecuteState);
  ScriptUnit.CreateFunction(' function GetValueByName(const name: String): String', @DScriptGetValueByName);
  ScriptUnit.CreateFunction('procedure SetValueByName(const name: String; const value: String)', @DScriptSetValueByName);
  ScriptUnit.CreateFunction(' function GetFloatValueByName(const name: String): Float', @DScriptGetFloatValueByName);
  ScriptUnit.CreateFunction('procedure SetFloatValueByName(const name: String; value: Float)', @DScriptSetFloatValueByName);
  ScriptUnit.CreateFunction(' function GetIntValueByName(const name: String): Integer', @DScriptGetIntValueByName);
  ScriptUnit.CreateFunction('procedure SetIntValueByName(const name: String; value: Integer)', @DScriptSetIntValueByName);
  ScriptUnit.CreateFunction(' function GetValidGameObjectHandle(gohandle: Integer): Boolean', @DScriptGetValidGameObjectHandle);
  ScriptUnit.CreateFunction(' function GetBoolValueByName(const name: String): Boolean', @DScriptGetBoolValueByName);
  ScriptUnit.CreateFunction('procedure SetBoolValueByName(const name: String; value: Boolean)', @DScriptSetBoolValueByName);
  ScriptUnit.CreateFunction(' function GetValueByIndex(index: Integer): String', @DScriptGetValueByIndex);
  ScriptUnit.CreateFunction('procedure SetValueByIndex(index: Integer; const value: String)', @DScriptSetValueByIndex);
  ScriptUnit.CreateFunction(' function GetFloatValueByIndex(index: Integer): Float', @DScriptGetFloatValueByIndex);
  ScriptUnit.CreateFunction('procedure SetFloatValueByIndex(index: Integer; value: Float)', @DScriptSetFloatValueByIndex);
  ScriptUnit.CreateFunction(' function GetIntValueByIndex(index: Integer): Integer', @DScriptGetIntValueByIndex);
  ScriptUnit.CreateFunction('procedure SetIntValueByIndex(index: Integer; value: Integer)', @DScriptSetIntValueByIndex);
  ScriptUnit.CreateFunction(' function GetBoolValueByIndex(index: Integer): Boolean', @DScriptGetBoolValueByIndex);
  ScriptUnit.CreateFunction('procedure SetBoolValueByIndex(index: Integer; value: Boolean)', @DScriptSetBoolValueByIndex);
  ScriptUnit.CreateFunction('procedure DeleteVariableByIndex(index: Integer)', @DScriptDeleteVariableByIndex);
  ScriptUnit.CreateFunction(' function GetIndexByName(const name: String): Integer', @DScriptGetIndexByName);
  ScriptUnit.CreateFunction(' function GetNameByIndex(index: Integer): String', @DScriptGetNameByIndex);
  ScriptUnit.CreateFunction('procedure SetNameByIndex(index: Integer; const name: String)', @DScriptSetNameByIndex);
  ScriptUnit.CreateFunction('procedure SetVarsCount(count: Integer)', @DScriptSetVarsCount);
  ScriptUnit.CreateFunction(' function GetVarsCount(): Integer', @DScriptGetVarsCount);
  ScriptUnit.CreateFunction('procedure ArrayAffineVectorPush(x, y, z: Float)', @DScriptArrayAffineVectorPush);
  ScriptUnit.CreateFunction('procedure ArrayAffineVectorPop(var x: Float; var y: Float; var z: Float)', @DScriptArrayAffineVectorPop);
  ScriptUnit.CreateFunction('procedure ArrayAffineVectorSetValueByIndex(index: Integer; x, y, z: Float)', @DScriptArrayAffineVectorSetValueByIndex);
  ScriptUnit.CreateFunction('procedure ArrayAffineVectorGetValueByIndex(index: Integer; var x: Float; var y: Float; var z: Float)', @DScriptArrayAffineVectorGetValueByIndex);
  ScriptUnit.CreateFunction('procedure ArrayAffineVectorSwap(index0, index1: Integer)', @DScriptArrayAffineVectorSwap);
  ScriptUnit.CreateFunction('procedure ArrayAffineVectorSetCount(count: Integer)', @DScriptArrayAffineVectorSetCount);
  ScriptUnit.CreateFunction(' function ArrayAffineVectorGetCount(): Integer', @DScriptArrayAffineVectorGetCount);
  ScriptUnit.CreateFunction('procedure ArrayAffineVectorClear()', @DScriptArrayAffineVectorClear);
  ScriptUnit.CreateFunction('procedure ArrayAffineVectorDeleteByRange(index0, index1: Integer)', @DScriptArrayAffineVectorDeleteByRange);
  ScriptUnit.CreateFunction('procedure ArrayAffineVectorDeleteByIndex(index: Integer)', @DScriptArrayAffineVectorDeleteByIndex);
  ScriptUnit.CreateFunction('procedure ArrayPushValue(value: Integer)', @DScriptArrayPushValue);
  ScriptUnit.CreateFunction(' function ArrayPopValue(): Integer', @DScriptArrayPopValue);
  ScriptUnit.CreateFunction('procedure ArraySetValueByIndex(index: Integer; value: Integer)', @DScriptArraySetValueByIndex);
  ScriptUnit.CreateFunction(' function ArrayGetValueByIndex(index: Integer): Integer', @DScriptArrayGetValueByIndex);
  ScriptUnit.CreateFunction(' function ArrayGetIndexByValue(value: Integer): Integer', @DScriptArrayGetIndexByValue);
  ScriptUnit.CreateFunction('procedure ArraySwapValues(index1: Integer; index2: Integer)', @DScriptArraySwapValues);
  ScriptUnit.CreateFunction('procedure ArraySetDirectCount(count: Integer)', @DScriptArraySetDirectCount);
  ScriptUnit.CreateFunction('procedure ArraySetCount(count: Integer)', @DScriptArraySetCount);
  ScriptUnit.CreateFunction(' function ArrayGetCount(): Integer', @DScriptArrayGetCount);
  ScriptUnit.CreateFunction('procedure ArrayClear()', @DScriptArrayClear);
  ScriptUnit.CreateFunction('procedure ArrayDeleteItemsByRange(index1: Integer; index2: Integer)', @DScriptArrayDeleteItemsByRange);
  ScriptUnit.CreateFunction('procedure ArrayDeleteItemByIndex(index: Integer)', @DScriptArrayDeleteItemByIndex);
  ScriptUnit.CreateFunction('procedure ArrayFlip()', @DScriptArrayFlip);
  ScriptUnit.CreateFunction('procedure ArraySort(grow: Boolean)', @DScriptArraySort);
  ScriptUnit.CreateFunction('procedure ClearVariables()', @DScriptClearVariables);
  ScriptUnit.CreateFunction(' function GetValueExistedByIndex(index: Integer): Boolean', @DScriptGetValueExistedByIndex);
  ScriptUnit.CreateFunction(' function GetValueExistedByName(const name: String): Boolean', @DScriptGetValueExistedByName);
  ScriptUnit.CreateFunction('procedure StateMachineClearVariables(const handle: Integer)', @DScriptStateMachineClearVariables);
  ScriptUnit.CreateFunction('procedure StateMachineClear(const handle: Integer)', @DScriptStateMachineClear);
  ScriptUnit.CreateFunction('procedure StateMachineClearStates(const handle: Integer)', @DScriptStateMachineClearStates);
  ScriptUnit.CreateFunction('procedure StateMachineStateAdd(const handle: Integer; const state: String)', @DScriptStateMachineStateAdd);
  ScriptUnit.CreateFunction('procedure StateMachineStateAddCodeLine(const handle: Integer; const state, codeline: String)', @DScriptStateMachineStateAddCodeLine);
  ScriptUnit.CreateFunction('procedure StateMachineLoadFromFile(const handle: Integer; const filename: String)', @DScriptStateMachineLoadFromFile);
  ScriptUnit.CreateFunction(' function GetStateMachineFileName(const handle: Integer): String', @DScriptGetStateMachineFileName);
  ScriptUnit.CreateFunction(' function StateMachineLibraryGet(const filename: String): Integer', @DScriptStateMachineLibraryGet);
  ScriptUnit.CreateFunction(' function StateMachineLibraryGetOrAdd(const filename: String): Integer', @DScriptStateMachineLibraryGetOrAdd);
  ScriptUnit.CreateFunction(' function StateMachineLibraryGetOrAddExt(const filename: String; const compile: Boolean; const compilestate: String): Integer', @DScriptStateMachineLibraryGetOrAddExt);
  ScriptUnit.CreateFunction(' function StateMachineCurrentState(const handle: Integer): String', @DScriptStateMachineCurrentState);
  ScriptUnit.CreateFunction('procedure StateMachineSwitchTo(const handle: Integer; const state: String)', @DScriptStateMachineSwitchTo);
  ScriptUnit.CreateFunction('procedure StateMachineExecuteState(const handle: Integer; const state: String; const taghandle: Integer)', @DScriptStateMachineExecuteState);
  ScriptUnit.CreateFunction(' function StateMachineGetValueByName(const handle: Integer; const name: String): String', @DScriptStateMachineGetValueByName);
  ScriptUnit.CreateFunction('procedure StateMachineSetValueByName(const handle: Integer; const name: String; const value: String)', @DScriptStateMachineSetValueByName);
  ScriptUnit.CreateFunction(' function StateMachineGetFloatValueByName(const handle: Integer; const name: String): Float', @DScriptStateMachineGetFloatValueByName);
  ScriptUnit.CreateFunction('procedure StateMachineSetFloatValueByName(const handle: Integer; const name: String; value: Float)', @DScriptStateMachineSetFloatValueByName);
  ScriptUnit.CreateFunction(' function StateMachineGetIntValueByName(const handle: Integer; const name: String): Integer', @DScriptStateMachineGetIntValueByName);
  ScriptUnit.CreateFunction('procedure StateMachineSetIntValueByName(const handle: Integer; const name: String; value: Integer)', @DScriptStateMachineSetIntValueByName);
  ScriptUnit.CreateFunction(' function StateMachineGetBoolValueByName(const handle: Integer; const name: String): Boolean', @DScriptStateMachineGetBoolValueByName);
  ScriptUnit.CreateFunction('procedure StateMachineSetBoolValueByName(const handle: Integer; const name: String; value: Boolean)', @DScriptStateMachineSetBoolValueByName);
  ScriptUnit.CreateFunction(' function StateMachineGetValueByIndex(const handle: Integer; const index: Integer): String', @DScriptStateMachineGetValueByIndex);
  ScriptUnit.CreateFunction('procedure StateMachineSetValueByIndex(const handle: Integer; const index: Integer; const value: String)', @DScriptStateMachineSetValueByIndex);
  ScriptUnit.CreateFunction(' function StateMachineGetFloatValueByIndex(const handle: Integer; const index: Integer): Float', @DScriptStateMachineGetFloatValueByIndex);
  ScriptUnit.CreateFunction('procedure StateMachineSetFloatValueByIndex(const handle: Integer; const index: Integer; value: Float)', @DScriptStateMachineSetFloatValueByIndex);
  ScriptUnit.CreateFunction(' function StateMachineGetIntValueByIndex(const handle: Integer; const index: Integer): Integer', @DScriptStateMachineGetIntValueByIndex);
  ScriptUnit.CreateFunction('procedure StateMachineSetIntValueByIndex(const handle: Integer; const index: Integer; value: Integer)', @DScriptStateMachineSetIntValueByIndex);
  ScriptUnit.CreateFunction(' function StateMachineGetBoolValueByIndex(const handle: Integer; const index: Integer): Boolean', @DScriptStateMachineGetBoolValueByIndex);
  ScriptUnit.CreateFunction('procedure StateMachineSetBoolValueByIndex(const handle: Integer; const index: Integer; value: Boolean)', @DScriptStateMachineSetBoolValueByIndex);
  ScriptUnit.CreateFunction('procedure StateMachineDeleteVariableByIndex(const handle: Integer; const index: Integer)', @DScriptStateMachineDeleteVariableByIndex);
  ScriptUnit.CreateFunction(' function StateMachineGetIndexByName(const handle: Integer; const name: String): Integer', @DScriptStateMachineGetIndexByName);
  ScriptUnit.CreateFunction(' function StateMachineGetNameByIndex(const handle: Integer; const index: Integer): String', @DScriptStateMachineGetNameByIndex);
  ScriptUnit.CreateFunction('procedure StateMachineSetNameByIndex(const handle: Integer; const index: Integer; const name: String)', @DScriptStateMachineSetNameByIndex);
  ScriptUnit.CreateFunction('procedure StateMachineSetVarsCount(const handle: Integer; const count: Integer)', @DScriptStateMachineSetVarsCount);
  ScriptUnit.CreateFunction(' function StateMachineGetVarsCount(const handle: Integer): Integer', @DScriptStateMachineGetVarsCount);
  ScriptUnit.CreateFunction(' function StateMachineGetFileScript(const handle: Integer): String', @DScriptStateMachineGetFileScript);
  ScriptUnit.CreateFunction(' function GetCurrentStateMachineHandle(): Integer', @DScriptGetCurrentStateMachineHandle);
  ScriptUnit.CreateFunction(' function StateMachineLibraryInstrMD5Checksum(): string', @DScriptStateMachineLibraryInstrMD5Checksum);
  ScriptUnit.CreateFunction(' function StateMachineLibraryCodeMD5Checksum(): string', @DScriptStateMachineLibraryCodeMD5Checksum);
  ScriptUnit.CreateFunction(' function StateMachineLibraryInstrSize(): Integer', @DScriptStateMachineLibraryInstrSize);
  ScriptUnit.CreateFunction(' function StateMachineLibraryCodeSize(): Integer', @DScriptStateMachineLibraryCodeSize);
  ScriptUnit.CreateFunction(' function StateMachineGlobalInstrSize(): Integer', @DScriptStateMachineGlobalInstrSize);
  ScriptUnit.CreateFunction(' function StateMachineGlobalCodeSize(): Integer', @DScriptStateMachineGlobalCodeSize);
  ScriptUnit.CreateFunction('procedure StateMachineLibraryCompile()', @DScriptStateMachineLibraryCompile);
  ScriptUnit.CreateFunction('procedure StateMachineLibraryFlush()', @DScriptStateMachineLibraryFlush);
  ScriptUnit.CreateFunction('procedure StateMachineLoadGlobal()', @DScriptStateMachineLoadGlobal);
  ScriptUnit.CreateFunction('procedure StateMachineReloadGlobal()', @DScriptStateMachineReloadGlobal);
  ScriptUnit.CreateFunction('procedure StateMachineGlobalVariablesSaveToParser(const handle: Integer; const justkey: String; const excludeprivate, addchild: Boolean)', @DScriptStateMachineGlobalVariablesSaveToParser);
  ScriptUnit.CreateFunction('procedure StateMachineGlobalVariablesLoadFromParser(const handle: Integer; const justkey: String; const excludeprivate, findkey: Boolean)', @DScriptStateMachineGlobalVariablesLoadFromParser);
  ScriptUnit.CreateFunction('procedure StateMachineGlobalVariablesLoadFromStack(const statemachinehandle: Integer; const keyclass, keyvar: String)', @DScriptStateMachineGlobalVariablesLoadFromStack);
  ScriptUnit.CreateFunction('procedure StateMachineGlobalVariablesSaveToStack(const statemachinehandle: Integer; const keyclass, keyvar: String)', @DScriptStateMachineGlobalVariablesSaveToStack);
  ScriptUnit.CreateFunction(' function GetAddrFunction(const func: String): Integer', @DScriptGetAddrFunction);
  ScriptUnit.CreateFunction(' function GetAddrGlobal(const keyclass, keyvar: String): Integer', @DScriptGetAddrGlobal);
  ScriptUnit.CreateFunction(' function GetAddrInteger(var v: Integer): Integer', @DScriptGetAddrInteger);
  ScriptUnit.CreateFunction(' function GetAddrFloat(var v: Float): Integer', @DScriptGetAddrFloat);
  ScriptUnit.CreateFunction(' function GetAddrString(var v: String): Integer', @DScriptGetAddrString);
  ScriptUnit.CreateFunction(' function GetAddrBoolean(var v: Boolean): Integer', @DScriptGetAddrBoolean);
  ScriptUnit.CreateFunction(' function GetAddrPointer(var v: Pointer): Integer', @DScriptGetAddrPointer);
  ScriptUnit.CreateFunction(' function GetAddrByte(var v: Byte): Integer', @DScriptGetAddrByte);
  ScriptUnit.CreateFunction(' function GetAddrChar(var v: Char): Integer', @DScriptGetAddrChar);
  ScriptUnit.CreateFunction(' function GetAddrWord(var v: Word): Integer', @DScriptGetAddrWord);
  ScriptUnit.CreateFunction(' function GetPtrFunction(const func: String): Pointer', @DScriptGetPtrFunction);
  ScriptUnit.CreateFunction(' function GetPtrGlobal(const keyclass, keyvar: String): Pointer', @DScriptGetPtrGlobal);
  ScriptUnit.CreateFunction(' function GetPtrInteger(var v: Integer): Pointer', @DScriptGetPtrInteger);
  ScriptUnit.CreateFunction(' function GetPtrFloat(var v: Float): Pointer', @DScriptGetPtrFloat);
  ScriptUnit.CreateFunction(' function GetPtrString(var v: String): Pointer', @DScriptGetPtrString);
  ScriptUnit.CreateFunction(' function GetPtrBoolean(var v: Boolean): Pointer', @DScriptGetPtrBoolean);
  ScriptUnit.CreateFunction(' function GetPtrPointer(var v: Pointer): Pointer', @DScriptGetPtrPointer);
  ScriptUnit.CreateFunction(' function GetPtrByte(var v: Byte): Pointer', @DScriptGetPtrByte);
  ScriptUnit.CreateFunction(' function GetPtrChar(var v: Char): Pointer', @DScriptGetPtrChar);
  ScriptUnit.CreateFunction(' function GetPtrWord(var v: Word): Pointer', @DScriptGetPtrWord);
  ScriptUnit.CreateFunction(' function AddrToPointer(const addr: Integer): Pointer', @DScriptAddrToPointer);
  ScriptUnit.CreateFunction(' function PointerToAddr(const p: Pointer): Integer', @DScriptPointerToAddr);
  ScriptUnit.CreateFunction('procedure GetMem(var p: Pointer; size: Integer)', @DScriptGetMem);
  ScriptUnit.CreateFunction('procedure ReallocMem(var p: Pointer; size: Integer)', @DScriptReallocMem);
  ScriptUnit.CreateFunction('procedure FreeMem(const p: Pointer)', @DScriptFreeMem);
  ScriptUnit.CreateFunction('procedure MoveMem(const source: Pointer; var dest: Pointer; count: Integer)', @DScriptMoveMem);
  ScriptUnit.CreateFunction('procedure FillMem(var p: Pointer; size, val: Integer)', @DScriptFillMem);
  ScriptUnit.CreateFunction(' function Assigned(const p: Pointer): Boolean', @DScriptAssigned);
  ScriptUnit.CreateFunction('procedure StateMachineRegisterUnitsToLog(funcs, consts, vars, types: Boolean)', @DScriptStateMachineRegisterUnitsToLog);
  ScriptUnit.CreateFunction('procedure StateMachineReloadScript(const filescript: String)', @DScriptStateMachineReloadScript);
  ScriptUnit.CreateFunction('procedure StateMachineReloadLibrary', @DScriptStateMachineReloadLibrary);
  ScriptUnit.CreateFunction('procedure StateMachineReloadGUI', @DScriptStateMachineReloadGUI);
  ScriptUnit.CreateFunction('procedure EvaluateCode(const code: String)', @DScriptEvaluateCode);
  ScriptUnit.CreateFunction(' function EvaluateFile(const filename: String): Boolean', @DScriptEvaluateFile);
  ScriptUnit.CreateFunction(' function EvaluateCodeThread(const code: String): Boolean', @DScriptEvaluateCodeThread);
  ScriptUnit.CreateFunction(' function EvaluateFileThread(const filename: String): Boolean', @DScriptEvaluateFileThread);
  ScriptUnit.CreateFunction('procedure LockThreadAcquire', @DScriptLockThreadAcquire);
  ScriptUnit.CreateFunction('procedure LockThreadRelease', @DScriptLockThreadRelease);
  ScriptUnit.CreateFunction(' function RefreshFileList(const path: String): Integer', @DScriptRefreshFileList);
  ScriptUnit.CreateFunction(' function GetFileListNameByIndex(const index: Integer): String', @DScriptGetFileListNameByIndex);
  ScriptUnit.CreateFunction(' function StateMachineGetMapSMHandle: Integer', @DScriptStateMachineGetMapSMHandle);
  ScriptUnit.CreateFunction(' function StateMachineGetGUISMHandle: Integer', @DScriptStateMachineGetGUISMHandle);
  ScriptUnit.CreateFunction(' function StateMachineGetGrpSMHandle(const racename: String): Integer', @DScriptStateMachineGetGrpSMHandle);
  ScriptUnit.CreateFunction(' function StateMachineGetPlrSMHandle(const racename: String): Integer', @DScriptStateMachineGetPlrSMHandle);
  ScriptUnit.CreateFunction(' function StateMachineGetObjSMHandle(const racename, basename: String): Integer', @DScriptStateMachineGetObjSMHandle);
  ScriptUnit.CreateFunction(' function StateMachineGetGrpSMHandleByRaceInd(const raceind: Integer): Integer', @DScriptStateMachineGetGrpSMHandleByRaceInd);
  ScriptUnit.CreateFunction(' function StateMachineGetPlrSMHandleByRaceInd(const raceind: Integer): Integer', @DScriptStateMachineGetPlrSMHandleByRaceInd);
  ScriptUnit.CreateFunction(' function StateMachineGetObjSMHandleByRaceInd(const raceind: Integer; const basename: String): Integer', @DScriptStateMachineGetObjSMHandleByRaceInd);
  ScriptUnit.CreateFunction(' function StateMachineGetOwnerHndByHandle(const smhnd: Integer): Integer', @DScriptStateMachineGetOwnerHndByHandle);
  ScriptUnit.CreateFunction(' function StateMachineGetStateNameByInd(const smhnd, stateind: Integer): String', @DScriptStateMachineGetStateNameByInd);
  ScriptUnit.CreateFunction(' function StateMachineGetStateIndByName(const smhnd: Integer; const statename: String): Integer', @DScriptStateMachineGetStateIndByName);
  ScriptUnit.CreateFunction(' function StateMachineGetStateHndByInd(const smhnd, stateind: Integer): Integer', @DScriptStateMachineGetStateHndByInd);
  ScriptUnit.CreateFunction(' function StateMachineGetStateHndByName(const smhnd: Integer; const statename: String): Integer', @DScriptStateMachineGetStateHndByName);
  ScriptUnit.CreateFunction('procedure StateMachineExecuteByInd(const smhnd, stateind: Integer)', @DScriptStateMachineExecuteByInd);
  ScriptUnit.CreateFunction('procedure StateExecuteByHnd(const smhnd, statehnd: Integer)', @DScriptStateExecuteByHnd);
  ScriptUnit.CreateFunction('procedure StateExecuteTagByHnd(const smhnd, statehnd, taghandle: Integer)', @DScriptStateExecuteTagByHnd);
  ScriptUnit.CreateFunction('procedure StateDirectExecuteByHnd(const smhnd, statehnd: Integer)', @DScriptStateDirectExecuteByHnd);
  ScriptUnit.CreateFunction('procedure StateDirectExecuteTagByHnd(const smhnd, statehnd, taghandle: Integer)', @DScriptStateDirectExecuteTagByHnd);
  ScriptUnit.CreateFunction(' function StateMachineGetArgsCount(const smhnd: Integer): Integer', @DScriptStateMachineGetArgsCount);
  ScriptUnit.CreateFunction(' function StateMachineGetArgIndByKey(const smhnd: Integer; const key: String; const size: Integer): Integer', @DScriptStateMachineGetArgIndByKey);
  ScriptUnit.CreateFunction(' function StateMachineGetArgKeyByInd(const smhnd, argind: Integer): String', @DScriptStateMachineGetArgKeyByInd);
  ScriptUnit.CreateFunction('procedure StateMachineGetArgInfoByInd(const smhnd, argind: Integer; var key: String; var size: Integer; var typ: String; var enbl: Boolean)', @DScriptStateMachineGetArgInfoByInd);
  ScriptUnit.CreateFunction(' function StateMachineGetArgDataByInd(const smhnd, argind: Integer): Pointer', @DScriptStateMachineGetArgDataByInd);
  ScriptUnit.CreateFunction('procedure StateMachineSetArgDataByInd(const smhnd, argind: Integer; data: Pointer)', @DScriptStateMachineSetArgDataByInd);
  ScriptUnit.CreateFunction(' function StateGetArgsCount(const statehnd: Integer): Integer', @DScriptStateGetArgsCount);
  ScriptUnit.CreateFunction(' function StateGetArgIndByKey(const statehnd: Integer; const key: String; const size: Integer): Integer', @DScriptStateGetArgIndByKey);
  ScriptUnit.CreateFunction(' function StateGetArgKeyByInd(const statehnd, argind: Integer): String', @DScriptStateGetArgKeyByInd);
  ScriptUnit.CreateFunction('procedure StateGetArgInfoByInd(const statehnd, argind: Integer; var key: String; var size: Integer; var typ: String; var enbl: Boolean)', @DScriptStateGetArgInfoByInd);
  ScriptUnit.CreateFunction(' function StateGetArgDataByInd(const smhnd, statehnd, argind: Integer): Pointer', @DScriptStateGetArgDataByInd);
  ScriptUnit.CreateFunction('procedure StateSetArgDataByInd(const smhnd, statehnd, argind: Integer; data: Pointer)', @DScriptStateSetArgDataByInd);
  ScriptUnit.CreateFunction(' function GetStateOwnerStateMachineHandle(const statehnd: Integer): Integer', @DScriptGetStateOwnerStateMachineHandle);
  ScriptUnit.CreateFunction(' function GetGameObjectStateMachineHandle(const gohnd: Integer): Integer', @DScriptGetGameObjectStateMachineHandle);
  ScriptUnit.CreateFunction(' function GetGroupStateMachineHandle(const grhnd: Integer): Integer', @DScriptGetGroupStateMachineHandle);
  ScriptUnit.CreateFunction(' function GetPlayerStateMachineHandle(const plhnd: Integer): Integer', @DScriptGetPlayerStateMachineHandle);
  ScriptUnit.CreateFunction(' function GetCurrentStateHandle: Integer', @DScriptGetCurrentStateHandle);
  ScriptUnit.CreateFunction(' function GetCurrentStateName: String', @DScriptGetCurrentStateName);
  ScriptUnit.CreateFunction(' function GetCurrentStateIndex: Integer', @DScriptGetCurrentStateIndex);
  ScriptUnit.CreateFunction(' function GetCurrentStateFileName: String', @DScriptGetCurrentStateFileName);
  ScriptUnit.CreateFunction(' function GetCurrentStateMachineFileName: String', @DScriptGetCurrentStateMachineFileName);
  ScriptUnit.CreateFunction(' function GetCurrentStateIsUsedFile: Boolean', @DScriptGetCurrentStateIsUsedFile);
  ScriptUnit.CreateFunction(' function GetCurrentStateUsedFileName: String', @DScriptGetCurrentStateUsedFileName);
  ScriptUnit.CreateFunction(' function GetTagObjectByStateMachine(const smhnd: Integer): Integer', @DScriptGetTagObjectByStateMachine);
  ScriptUnit.CreateFunction(' function CreateTypeBase(const typ: Pointer): Pointer', @DScriptCreateTypeBase);
  ScriptUnit.CreateFunction('procedure DestroyTypeBase(const typ: Pointer; var addr: Pointer)', @DScriptDestroyTypeBase);
  ScriptUnit.CreateFunction('procedure ConstructorTypeBase(const typ, addr: Pointer)', @DScriptConstructorTypeBase);
  ScriptUnit.CreateFunction('procedure DestructorTypeBase(const typ, addr: Pointer)', @DScriptDestructorTypeBase);
  ScriptUnit.CreateFunction(' function GetTypeNameByTypeBase(const typ: Pointer): String', @DScriptGetTypeNameByTypeBase);
  ScriptUnit.CreateFunction(' function GetTypeBaseByTypeName(const typnam: String; const findinserialtypes: Boolean): Pointer', @DScriptGetTypeBaseByTypeName);
  ScriptUnit.CreateFunction(' function GetStreamSizeTypeBase(const typ, addr: Pointer; const nam: String; const sm: Integer; useproc: boolean): Integer', @DScriptGetStreamSizeTypeBase);
  ScriptUnit.CreateFunction('procedure SaveStreamTypeBase(const fs: Integer; const typ, addr: Pointer; const nam: String; const sm: Integer; useproc: boolean)', @DScriptSaveStreamTypeBase);
  ScriptUnit.CreateFunction('procedure LoadStreamTypeBase(const fs: Integer; const typ, addr: Pointer; const nam: String; const sm: Integer; useproc: boolean)', @DScriptLoadStreamTypeBase);
  ScriptUnit.CreateFunction('procedure MergeStreamTypeBase(const fs: Integer; const typdst, addr: Pointer; const nam: String; const sm: Integer; useproc: boolean; const typsrc: Pointer; const compared: boolean)', @DScriptMergeStreamTypeBase);
  ScriptUnit.CreateFunction('procedure SeekStreamTypeBase(const fs: Integer; const typ: Pointer; const nam: String; const sm: Integer; useproc: boolean)', @DScriptSeekStreamTypeBase);
  ScriptUnit.CreateFunction(' function DScriptIsSameTypeBase(const typ1, typ2: Pointer; const compared: Boolean): Boolean', @DScriptIsSameTypeBase);
  ScriptUnit.CreateFunction('procedure DScriptAssignDataTypeBase(const typsrc, typdst, addrsrc, addrdst: Pointer; const compared: Boolean)', @DScriptAssignDataTypeBase);
  ScriptUnit.CreateFunction('procedure SaveClassToFile(const filename, classname: String)', @DScriptSaveClassToFile);
  ScriptUnit.CreateFunction('procedure MachineLibrarySaveSerialsToFile(const filename: String)', @DScriptMachineLibrarySaveSerialsToFile);
  ScriptUnit.CreateFunction('procedure MachineLibraryToSerialTypes(const clean: Boolean)', @DScriptMachineLibraryToSerialTypes);
  ScriptUnit.CreateFunction('procedure SerializedToSerialTypes(const clean: Boolean)', @DScriptSerializedToSerialTypes);
  ScriptUnit.CreateFunction('procedure CleanSerialTypes', @DScriptCleanSerialTypes);
  ScriptUnit.CreateFunction('procedure ArgumentsToSerialTypes(const smhnd: Integer)', @DScriptArgumentsToSerialTypes);
  ScriptUnit.CreateFunction('procedure SaveSerialToParser(const parserhnd: Integer; clean: Boolean)', @DScriptSaveSerialToParser);
  ScriptUnit.CreateFunction('procedure LoadSerialFromParser(const parserhnd: Integer; clean: Boolean)', @DScriptLoadSerialFromParser);
  ScriptUnit.CreateFunction(' function SizeOfSerialTypes: Integer', @DScriptSizeOfSerialTypes);
  ScriptUnit.CreateConstant('nil=0');
  ScriptUnit.CreateConstant('null=0');
  Result := True;
end;
{ @end $6BE510 }

{ @routine $6C3100 DScriptCurrentStateOwner }
function DScriptCurrentStateOwner: Integer; stdcall;
begin
  if DMScript.FCurrentStateMachine.FCurrentState <> nil then
    Result := StateMachineObjToScriptHandle(DMScript.FCurrentStateMachine.FCurrentState.GetOwner)
  else
    Result := 0;
end;
{ @end $6C3100 }

{ @routine $6C3124 DScriptCurrentState }
function DScriptCurrentState: AnsiString; stdcall;
begin
  if DMScript.FCurrentStateMachine.FCurrentState <> nil then
    Result := DMScript.FCurrentStateMachine.FCurrentState.FName
  else
    Result := '';
end;
{ @end $6C3124 }

{ @routine $6C315C DScriptSwitchTo }
procedure DScriptSwitchTo(const state: AnsiString); stdcall;
begin
  DMScript.FCurrentStateMachine.SwitchToState(state);
end;
{ @end $6C315C }

{ @routine $6C3174 DScriptExecuteState }
procedure DScriptExecuteState(const state: AnsiString); stdcall;
begin
  DMScript.FCurrentStateMachine.ExecuteState(state);
end;
{ @end $6C3174 }

{ @routine $6C318C DScriptGetValueByName }
function DScriptGetValueByName(const name: AnsiString): AnsiString; stdcall;
begin
  Result := DMScript.FCurrentStateMachine.GetValue(name);
end;
{ @end $6C318C }

{ @routine $6C31A8 DScriptSetValueByName }
procedure DScriptSetValueByName(const name: AnsiString; const value: AnsiString); stdcall;
begin
  DMScript.FCurrentStateMachine.SetValue(name, value);
end;
{ @end $6C31A8 }

{ @routine $6C31C4 DScriptGetFloatValueByName }
function DScriptGetFloatValueByName(const name: AnsiString): Single; stdcall;
begin
  Result := DMScript.FCurrentStateMachine.GetFloatValue(name);
end;
{ @end $6C31C4 }

{ @routine $6C31E4 DScriptSetFloatValueByName }
procedure DScriptSetFloatValueByName(const name: AnsiString; value: Single); stdcall;
begin
  DMScript.FCurrentStateMachine.SetFloatValue(name, value);
end;
{ @end $6C31E4 }

{ @routine $6C3200 DScriptGetIntValueByName }
function DScriptGetIntValueByName(const name: AnsiString): Integer; stdcall;
begin
  Result := DMScript.FCurrentStateMachine.GetIntValue(name);
end;
{ @end $6C3200 }

{ @routine $6C3218 DScriptSetIntValueByName }
procedure DScriptSetIntValueByName(const name: AnsiString; value: Integer); stdcall;
begin
  DMScript.FCurrentStateMachine.SetIntValue(name, value);
end;
{ @end $6C3218 }

{ @routine $6C3234 DScriptGetValidGameObjectHandle }
function DScriptGetValidGameObjectHandle(gohandle: Integer): Boolean; stdcall;
begin
  if DMScript.GetGameObjectByHandle(gohandle) <> nil then
    Result := True
  else
    Result := False;
end;
{ @end $6C3234 }

{ @routine $6C3254 DScriptGetBoolValueByName }
function DScriptGetBoolValueByName(const name: AnsiString): Boolean; stdcall;
begin
  Result := DMScript.FCurrentStateMachine.GetBoolValue(name);
end;
{ @end $6C3254 }

{ @routine $6C326C DScriptSetBoolValueByName }
procedure DScriptSetBoolValueByName(const name: AnsiString; value: Boolean); stdcall;
begin
  DMScript.FCurrentStateMachine.SetBoolValue(name, value);
end;
{ @end $6C326C }

{ @routine $6C3288 DScriptGetValueByIndex }
function DScriptGetValueByIndex(index: Integer): AnsiString; stdcall;
begin
  Result := DMScript.FCurrentStateMachine.GetValueByInd(index);
end;
{ @end $6C3288 }

{ @routine $6C32A4 DScriptSetValueByIndex }
procedure DScriptSetValueByIndex(index: Integer; const value: AnsiString); stdcall;
begin
  DMScript.FCurrentStateMachine.SetValueByInd(index, value);
end;
{ @end $6C32A4 }

{ @routine $6C32C0 DScriptGetFloatValueByIndex }
function DScriptGetFloatValueByIndex(index: Integer): Single; stdcall;
begin
  Result := DMScript.FCurrentStateMachine.GetFloatValueByInd(index);
end;
{ @end $6C32C0 }

{ @routine $6C32E0 DScriptSetFloatValueByIndex }
procedure DScriptSetFloatValueByIndex(index: Integer; value: Single); stdcall;
begin
  DMScript.FCurrentStateMachine.SetFloatValueByInd(index, value);
end;
{ @end $6C32E0 }

{ @routine $6C32FC DScriptGetIntValueByIndex }
function DScriptGetIntValueByIndex(index: Integer): Integer; stdcall;
begin
  Result := DMScript.FCurrentStateMachine.GetIntValueByInd(index);
end;
{ @end $6C32FC }

{ @routine $6C3314 DScriptSetIntValueByIndex }
procedure DScriptSetIntValueByIndex(index: Integer; value: Integer); stdcall;
begin
  DMScript.FCurrentStateMachine.SetIntValueByInd(index, value);
end;
{ @end $6C3314 }

{ @routine $6C3330 DScriptGetBoolValueByIndex }
function DScriptGetBoolValueByIndex(index: Integer): Boolean; stdcall;
begin
  Result := DMScript.FCurrentStateMachine.GetBoolValueByInd(index);
end;
{ @end $6C3330 }

{ @routine $6C3348 DScriptSetBoolValueByIndex }
procedure DScriptSetBoolValueByIndex(index: Integer; value: Boolean); stdcall;
begin
  DMScript.FCurrentStateMachine.SetBoolValueByInd(index, value);
end;
{ @end $6C3348 }

{ @routine $6C3364 DScriptDeleteVariableByIndex }
procedure DScriptDeleteVariableByIndex(index: Integer); stdcall;
begin
  DMScript.FCurrentStateMachine.FStack.Delete(index);
end;
{ @end $6C3364 }

{ @routine $6C3380 DScriptGetIndexByName }
function DScriptGetIndexByName(const name: AnsiString): Integer; stdcall;
begin
  Result := DMScript.FCurrentStateMachine.FStack.IndexOfName(name);
end;
{ @end $6C3380 }

{ @routine $6C339C DScriptGetNameByIndex }
function DScriptGetNameByIndex(index: Integer): AnsiString; stdcall;
begin
  Result := DMScript.FCurrentStateMachine.GetNameByInd(index);
end;
{ @end $6C339C }

{ @routine $6C33B8 DScriptSetNameByIndex }
procedure DScriptSetNameByIndex(index: Integer; const name: AnsiString); stdcall;
begin
  DMScript.FCurrentStateMachine.SetNameByInd(index, name);
end;
{ @end $6C33B8 }

{ @routine $6C33D4 DScriptSetVarsCount }
procedure DScriptSetVarsCount(count: Integer); stdcall;
begin
  DMScript.FCurrentStateMachine.SetVariablesCount(count);
end;
{ @end $6C33D4 }

{ @routine $6C33EC DScriptGetVarsCount }
function DScriptGetVarsCount: Integer; stdcall;
begin
  Result := DMScript.FCurrentStateMachine.GetVariablesCount;
end;
{ @end $6C33EC }

{ @routine $6C33FC DScriptArrayAffineVectorPush }
procedure DScriptArrayAffineVectorPush(x, y, z: Single); stdcall;
begin
  DMScript.FVectorArray.Push(AffineVectorMake(x, y, z));
end;
{ @end $6C33FC }

{ @routine $6C342C DScriptArrayAffineVectorPop }
procedure DScriptArrayAffineVectorPop(var x: Single; var y: Single; var z: Single); stdcall;
var
  Point: TAffineVector;
begin
  Point := DMScript.FVectorArray.Pop;
  x := Point[0];
  y := Point[1];
  z := Point[2];
end;
{ @end $6C342C }

{ @routine $6C3460 DScriptArrayAffineVectorSetValueByIndex }
procedure DScriptArrayAffineVectorSetValueByIndex(index: Integer; x, y, z: Single); stdcall;
begin
  if (index >= 0) and (index < DMScript.FVectorArray.Count) then
    DMScript.FVectorArray.Put(index, AffineVectorMake(x, y, z));
end;
{ @end $6C3460 }

{ @routine $6C34A8 DScriptArrayAffineVectorGetValueByIndex }
procedure DScriptArrayAffineVectorGetValueByIndex(index: Integer; var x: Single; var y: Single; var z: Single); stdcall;
var
  Point: TAffineVector;
begin
  if (index >= 0) and (index < DMScript.FVectorArray.Count) then
    begin
      Point := DMScript.FVectorArray.Get(index);
      x := Point[0];
      y := Point[1];
      z := Point[2];
    end;
end;
{ @end $6C34A8 }

{ @routine $6C34F4 DScriptArrayAffineVectorSwap }
procedure DScriptArrayAffineVectorSwap(index0, index1: Integer); stdcall;
begin
  if (index0 >= 0) and (index0 < DMScript.FVectorArray.Count) and (index1 >= 0) and (index1 < DMScript.FVectorArray.Count) then
    DMScript.FVectorArray.Exchange(index0, index1);
end;
{ @end $6C34F4 }

{ @routine $6C3538 DScriptArrayAffineVectorSetCount }
procedure DScriptArrayAffineVectorSetCount(count: Integer); stdcall;
begin
  DMScript.FVectorArray.SetCount(count);
end;
{ @end $6C3538 }

{ @routine $6C3550 DScriptArrayAffineVectorGetCount }
function DScriptArrayAffineVectorGetCount: Integer; stdcall;
begin
  Result := DMScript.FVectorArray.Count;
end;
{ @end $6C3550 }

{ @routine $6C355C DScriptArrayAffineVectorClear }
procedure DScriptArrayAffineVectorClear; stdcall;
begin
  DMScript.FVectorArray.Clear;
end;
{ @end $6C355C }

{ @routine $6C356C DScriptArrayAffineVectorDeleteByRange }
procedure DScriptArrayAffineVectorDeleteByRange(index0, index1: Integer); stdcall;
begin
  if (index0 >= 0) and (index0 < DMScript.FVectorArray.Count) and (index1 >= 0) and (index1 < DMScript.FVectorArray.Count) then
    DMScript.FVectorArray.DeleteItems(index0, index1 - index0);
end;
{ @end $6C356C }

{ @routine $6C35B4 DScriptArrayAffineVectorDeleteByIndex }
procedure DScriptArrayAffineVectorDeleteByIndex(index: Integer); stdcall;
begin
  if (index >= 0) and (index < DMScript.FVectorArray.Count) then
    DMScript.FVectorArray.Delete(index);
end;
{ @end $6C35B4 }

{ @routine $6C35E0 DScriptArrayPushValue }
procedure DScriptArrayPushValue(value: Integer); stdcall;
begin
  DMScript.FIntegerArray.Push(Pointer(PtrInt(value)));
end;
{ @end $6C35E0 }

{ @routine $6C35F8 DScriptArrayPopValue }
function DScriptArrayPopValue: Integer; stdcall;
begin
  Result := ArraySlotToScriptInt(DMScript.FIntegerArray.Pop);
end;
{ @end $6C35F8 }

{ @routine $6C3608 DScriptArraySetValueByIndex }
procedure DScriptArraySetValueByIndex(index: Integer; value: Integer); stdcall;
begin
  if (index >= 0) and (index < DMScript.FIntegerArray.Count) then
    DMScript.FIntegerArray.Put(index, Pointer(PtrInt(value)));
end;
{ @end $6C3608 }

{ @routine $6C3638 DScriptArrayGetValueByIndex }
function DScriptArrayGetValueByIndex(index: Integer): Integer; stdcall;
begin
  if (index >= 0) and (index < DMScript.FIntegerArray.Count) then
    Result := ArraySlotToScriptInt(DMScript.FIntegerArray.Get(index))
  else
    Result := 0;
end;
{ @end $6C3638 }

{ @routine $6C3668 DScriptArrayGetIndexByValue }
function DScriptArrayGetIndexByValue(value: Integer): Integer; stdcall;
{$IFDEF CPUX86_64}{$IFDEF FPC}
var
  Obj: TObject;
{$ENDIF}{$ENDIF}
begin
  Result := DMScript.FIntegerArray.IndexOf(Pointer(PtrInt(value)));
  {$IFDEF CPUX86_64}{$IFDEF FPC}
  if (Result < 0) and (value > 0) then
  begin
    Obj := ScriptHandleToObj(TScriptHandle(value));
    if Obj <> nil then
      Result := DMScript.FIntegerArray.IndexOf(Obj);
  end;
  {$ENDIF}{$ENDIF}
end;
{ @end $6C3668 }

{ @routine $6C3680 DScriptArraySwapValues }
procedure DScriptArraySwapValues(index1: Integer; index2: Integer); stdcall;
var
  First, Last: Integer;
begin
  First := index1;
  Last := index2;
  if (First >= 0) and (First < DMScript.FIntegerArray.Count) and
     (Last >= 0) and (Last < DMScript.FIntegerArray.Count) then
    DMScript.FIntegerArray.Exchange(First, Last);
end;
{ @end $6C3680 }

{ @routine $6C36C4 DScriptArraySetDirectCount }
procedure DScriptArraySetDirectCount(count: Integer); stdcall;
begin
  DMScript.FIntegerArray.SetCount(count);
end;
{ @end $6C36C4 }

{ @routine $6C36DC DScriptArraySetCount }
procedure DScriptArraySetCount(count: Integer); stdcall;
begin
  if count > DMScript.FIntegerArray.Count then
    DMScript.FIntegerArray.AddNils(count - DMScript.FIntegerArray.Count)
  else
    DMScript.FIntegerArray.DeleteItems(count, DMScript.FIntegerArray.Count - count);
end;
{ @end $6C36DC }

{ @routine $6C3730 DScriptArrayGetCount }
function DScriptArrayGetCount: Integer; stdcall;
begin
  Result := DMScript.FIntegerArray.Count;
end;
{ @end $6C3730 }

{ @routine $6C373C DScriptArrayClear }
procedure DScriptArrayClear; stdcall;
begin
  DMScript.FIntegerArray.Clear;
end;
{ @end $6C373C }

{ @routine $6C374C DScriptArrayDeleteItemsByRange }
procedure DScriptArrayDeleteItemsByRange(index1: Integer; index2: Integer); stdcall;
var
  First, Last: Integer;
begin
  First := index1;
  Last := index2;
  if (First >= 0) and (First < DMScript.FIntegerArray.Count) and
     (Last >= 0) and (Last < DMScript.FIntegerArray.Count) and (First < Last) then
    DMScript.FIntegerArray.DeleteItems(First, Last - First);
end;
{ @end $6C374C }

{ @routine $6C3798 DScriptArrayDeleteItemByIndex }
procedure DScriptArrayDeleteItemByIndex(index: Integer); stdcall;
begin
  if (index >= 0) and (index < DMScript.FIntegerArray.Count) then
    DMScript.FIntegerArray.Delete(index);
end;
{ @end $6C3798 }

{ @routine $6C37C4 DScriptArrayFlip }
procedure DScriptArrayFlip; stdcall;
var
  I: Integer;
  Temp: Pointer;
begin
  if DMScript.FIntegerArray.Count > 0 then
    for I := DMScript.FIntegerArray.Count div 2 - 1 downto 0 do
      begin
        Temp := DMScript.FIntegerArray.List^[DMScript.FIntegerArray.Count - 1 - I];
        DMScript.FIntegerArray.List^[DMScript.FIntegerArray.Count - 1 - I] := DMScript.FIntegerArray.List^[I];
        DMScript.FIntegerArray.List^[I] := Temp;
      end;
end;
{ @end $6C37C4 }

{ @routine $6C3850 DScriptArraySort }
procedure DScriptArraySort(grow: Boolean); stdcall;
var
  I: Integer;
  J: Integer;
  Temp: Pointer;
begin
  if DMScript.FIntegerArray.Count > 0 then
    if grow then
      begin
        for I := 0 to DMScript.FIntegerArray.Count - 2 do
          for J := I + 1 to DMScript.FIntegerArray.Count - 1 do
            if PtrInt(DMScript.FIntegerArray.List^[I]) < PtrInt(DMScript.FIntegerArray.List^[J]) then
              begin
                Temp := DMScript.FIntegerArray.List^[I];
                DMScript.FIntegerArray.List^[I] := DMScript.FIntegerArray.List^[J];
                DMScript.FIntegerArray.List^[J] := Temp;
              end;
      end
    else
      for I := 0 to DMScript.FIntegerArray.Count - 2 do
        for J := I + 1 to DMScript.FIntegerArray.Count - 1 do
          if PtrInt(DMScript.FIntegerArray.List^[I]) > PtrInt(DMScript.FIntegerArray.List^[J]) then
            begin
              Temp := DMScript.FIntegerArray.List^[I];
              DMScript.FIntegerArray.List^[I] := DMScript.FIntegerArray.List^[J];
              DMScript.FIntegerArray.List^[J] := Temp;
            end;
end;
{ @end $6C3850 }

{ @routine $6C39B8 DScriptClearVariables }
procedure DScriptClearVariables; stdcall;
begin
  DMScript.FCurrentStateMachine.FStack.Clear;
end;
{ @end $6C39B8 }

{ @routine $6C39CC DScriptGetValueExistedByIndex }
function DScriptGetValueExistedByIndex(index: Integer): Boolean; stdcall;
begin
  Result := DMScript.FCurrentStateMachine.GetValueExisted(index);
end;
{ @end $6C39CC }

{ @routine $6C39E4 DScriptGetValueExistedByName }
function DScriptGetValueExistedByName(const name: AnsiString): Boolean; stdcall;
begin
  Result := DMScript.FCurrentStateMachine.GetValueExisted(name);
end;
{ @end $6C39E4 }

{ @routine $6C39FC DScriptStateMachineClearVariables }
procedure DScriptStateMachineClearVariables(const handle: Integer); stdcall;
var
  Machine: TXStateMachine;
  SavedTag: PtrInt;
begin
  {$IFDEF CPUX86_64}{$IFDEF FPC}
  Machine := DMScript.GetStateMachineByHandle(handle);
  if Machine = nil then Exit;
  {$ELSE}
  Machine := TXStateMachine(PtrInt(handle));
  {$ENDIF}{$ELSE}
  Machine := TXStateMachine(PtrInt(handle));
  {$ENDIF}
  SavedTag := Machine.FTagObjectByStateMachine;
  Machine.FStack.Clear;
  Machine.FTagObjectByStateMachine := SavedTag;
end;
{ @end $6C39FC }

{ @routine $6C3A18 DScriptStateMachineClear }
procedure DScriptStateMachineClear(const handle: Integer); stdcall;
var
  Machine: TXStateMachine;
  SavedTag: PtrInt;
begin
  {$IFDEF CPUX86_64}{$IFDEF FPC}
  Machine := DMScript.GetStateMachineByHandle(handle);
  if Machine = nil then Exit;
  UnregisterStateMachineStates(Machine);
  {$ELSE}
  Machine := TXStateMachine(PtrInt(handle));
  {$ENDIF}{$ELSE}
  Machine := TXStateMachine(PtrInt(handle));
  {$ENDIF}
  SavedTag := Machine.FTagObjectByStateMachine;
  Machine.Clear;
  Machine.FTagObjectByStateMachine := SavedTag;
end;
{ @end $6C3A18 }

{ @routine $6C3A34 DScriptStateMachineClearStates }
procedure DScriptStateMachineClearStates(const handle: Integer); stdcall;
var
  Machine: TXStateMachine;
  SavedTag: PtrInt;
begin
  {$IFDEF CPUX86_64}{$IFDEF FPC}
  Machine := DMScript.GetStateMachineByHandle(handle);
  if Machine = nil then Exit;
  UnregisterStateMachineStates(Machine);
  {$ELSE}
  Machine := TXStateMachine(PtrInt(handle));
  {$ENDIF}{$ELSE}
  Machine := TXStateMachine(PtrInt(handle));
  {$ENDIF}
  SavedTag := Machine.FTagObjectByStateMachine;
  Machine.ClearStates;
  Machine.FTagObjectByStateMachine := SavedTag;
end;
{ @end $6C3A34 }

{ @routine $6C3A50 DScriptStateMachineStateAdd }
procedure DScriptStateMachineStateAdd(const handle: Integer; const state: AnsiString); stdcall;
var
  Machine: TXStateMachine;
  NewState: TXDWSState;
begin
  {$IFDEF CPUX86_64}{$IFDEF FPC}
  Machine := DMScript.GetStateMachineByHandle(handle);
  if Machine = nil then Exit;
  {$ELSE}
  Machine := TXStateMachine(PtrInt(handle));
  {$ENDIF}{$ELSE}
  Machine := TXStateMachine(PtrInt(handle));
  {$ENDIF}
  NewState := TXDWSState.Create;
  NewState.FName := state;
  Machine.AddState(NewState);
end;
{ @end $6C3A50 }

{ @routine $6C3A80 DScriptStateMachineStateAddCodeLine }
procedure DScriptStateMachineStateAddCodeLine(const handle: Integer; const state, codeline: AnsiString); stdcall;
var
  Machine: TXStateMachine;
  S: TXDWSState;
begin
  {$IFDEF CPUX86_64}{$IFDEF FPC}
  Machine := DMScript.GetStateMachineByHandle(handle);
  if Machine = nil then Exit;
  {$ELSE}
  Machine := TXStateMachine(PtrInt(handle));
  {$ENDIF}{$ELSE}
  Machine := TXStateMachine(PtrInt(handle));
  {$ENDIF}
  S := TXDWSState(Machine.StateByName(state));
  if S = nil then
  begin
    S := TXDWSState.Create;
    S.FName := state;
    Machine.AddState(S);
  end;
  S.FCode.Add(codeline);
end;
{ @end $6C3A80 }

{ @routine $6C3AD0 DScriptStateMachineLoadFromFile }
procedure DScriptStateMachineLoadFromFile(const handle: Integer; const filename: AnsiString); stdcall;
var
  Machine: TXStateMachine;
  SavedTag: PtrInt;
begin
  {$IFDEF CPUX86_64}{$IFDEF FPC}
  Machine := DMScript.GetStateMachineByHandle(handle);
  {$ELSE}
  Machine := TXStateMachine(PtrInt(handle));
  {$ENDIF}{$ELSE}
  Machine := TXStateMachine(PtrInt(handle));
  {$ENDIF}
  if Machine <> nil then
  begin
    {$IFDEF CPUX86_64}{$IFDEF FPC}
    UnregisterStateMachineStates(Machine);
    {$ENDIF}{$ENDIF}
    SavedTag := Machine.FTagObjectByStateMachine;
    Machine.LoadFromTextFile(filename);
    Machine.FTagObjectByStateMachine := SavedTag;
  end;
end;
{ @end $6C3AD0 }

{ @routine $6C3AF4 DScriptGetStateMachineFileName }
function DScriptGetStateMachineFileName(const handle: Integer): AnsiString; stdcall;
{$IFDEF CPUX86_64}{$IFDEF FPC}
var
  Machine: TXStateMachine;
{$ENDIF}{$ENDIF}
begin
  {$IFDEF CPUX86_64}{$IFDEF FPC}
  Machine := DMScript.GetStateMachineByHandle(handle);
  if Machine <> nil then
    Result := Machine.FFileScript
  else
    Result := '';
  {$ELSE}
  if handle <> 0 then
    Result := TXStateMachine(PtrInt(handle)).FFileScript
  else
    Result := '';
  {$ENDIF}{$ELSE}
  if handle <> 0 then
    Result := TXStateMachine(PtrInt(handle)).FFileScript
  else
    Result := '';
  {$ENDIF}
end;
{ @end $6C3AF4 }

{ @routine $6C3B1C DScriptStateMachineLibraryGet }
function DScriptStateMachineLibraryGet(const filename: AnsiString): Integer; stdcall;
begin
  Result := StateMachineObjToScriptHandle(TXStateMachineLibrary(DMScript.FProject.MachineLibrary).Get(filename));
end;
{ @end $6C3B1C }

{ @routine $6C3B38 DScriptStateMachineLibraryGetOrAdd }
function DScriptStateMachineLibraryGetOrAdd(const filename: AnsiString): Integer; stdcall;
begin
  Result := StateMachineObjToScriptHandle(TXStateMachineLibrary(DMScript.FProject.MachineLibrary).GetOrAdd(filename));
end;
{ @end $6C3B38 }

{ @routine $6C3B54 DScriptStateMachineLibraryGetOrAddExt }
function DScriptStateMachineLibraryGetOrAddExt(const filename: AnsiString; const compile: Boolean; const compilestate: AnsiString): Integer; stdcall;
var
  Machine: TXStateMachine;
  S: TXBaseState;
begin
  Machine := DMScript.FProject.MachineLibrary.GetOrAdd(filename);
  if (Machine <> nil) and compile then
    if compilestate = '' then Machine.Compile
    else
    begin
      S := Machine.StateByName(compilestate);
      if (S <> nil) and not S.FCompiled then S.Compile;
    end;
  Result := StateMachineObjToScriptHandle(Machine);
end;
{ @end $6C3B54 }

{ @routine $6C3BA8 DScriptStateMachineCurrentState }
function DScriptStateMachineCurrentState(const handle: Integer): AnsiString; stdcall;
var
  StateMachine: TXStateMachine;
begin
  StateMachine := DMScript.GetStateMachineByHandle(handle);
  if (StateMachine <> nil) and (StateMachine.FCurrentState <> nil) then
    Result := StateMachine.FCurrentState.FName
  else
    Result := '';
end;
{ @end $6C3BA8 }

{ @routine $6C3BE8 DScriptStateMachineSwitchTo }
procedure DScriptStateMachineSwitchTo(const handle: Integer; const state: AnsiString); stdcall;
var
  StateMachine: TXStateMachine;
begin
  StateMachine := DMScript.GetStateMachineByHandle(handle);
  if StateMachine <> nil then
    StateMachine.SwitchToState(state);
end;
{ @end $6C3BE8 }

{ @routine $6C3C08 DScriptStateMachineExecuteState }
procedure DScriptStateMachineExecuteState(const handle: Integer; const state: AnsiString; const taghandle: Integer); stdcall;
var
  StateMachine: TXStateMachine;
  SavedTag: PtrInt;
begin
  StateMachine := DMScript.GetStateMachineByHandle(handle);
  if StateMachine <> nil then
  begin
    SavedTag := StateMachine.FTagObjectByStateMachine;
    StateMachine.FTagObjectByStateMachine := PtrInt(StateMachineTagHandleToObj(taghandle));
    StateMachine.ExecuteState(state);
    StateMachine.FTagObjectByStateMachine := SavedTag;
  end;
end;
{ @end $6C3C08 }

{ @routine $6C3C3C DScriptStateMachineGetValueByName }
function DScriptStateMachineGetValueByName(const handle: Integer; const name: AnsiString): AnsiString; stdcall;
var
  StateMachine: TXStateMachine;
begin
  StateMachine := DMScript.GetStateMachineByHandle(handle);
  if StateMachine <> nil then
    Result := StateMachine.GetValue(name)
  else
    Result := '';
end;
{ @end $6C3C3C }

{ @routine $6C3C74 DScriptStateMachineSetValueByName }
procedure DScriptStateMachineSetValueByName(const handle: Integer; const name: AnsiString; const value: AnsiString); stdcall;
var
  StateMachine: TXStateMachine;
begin
  StateMachine := DMScript.GetStateMachineByHandle(handle);
  if StateMachine <> nil then
    StateMachine.SetValue(name, value);
end;
{ @end $6C3C74 }

{ @routine $6C3C98 DScriptStateMachineGetFloatValueByName }
function DScriptStateMachineGetFloatValueByName(const handle: Integer; const name: AnsiString): Single; stdcall;
var
  StateMachine: TXStateMachine;
begin
  StateMachine := DMScript.GetStateMachineByHandle(handle);
  if StateMachine <> nil then
    Result := StateMachine.GetFloatValue(name)
  else
    Result := 0;
end;
{ @end $6C3C98 }

{ @routine $6C3CC8 DScriptStateMachineSetFloatValueByName }
procedure DScriptStateMachineSetFloatValueByName(const handle: Integer; const name: AnsiString; value: Single); stdcall;
var
  StateMachine: TXStateMachine;
begin
  StateMachine := DMScript.GetStateMachineByHandle(handle);
  if StateMachine <> nil then
    StateMachine.SetFloatValue(name, value);
end;
{ @end $6C3CC8 }

{ @routine $6C3CEC DScriptStateMachineGetIntValueByName }
function DScriptStateMachineGetIntValueByName(const handle: Integer; const name: AnsiString): Integer; stdcall;
var
  StateMachine: TXStateMachine;
begin
  StateMachine := DMScript.GetStateMachineByHandle(handle);
  if StateMachine <> nil then
    Result := StateMachine.GetIntValue(name)
  else
    Result := 0;
end;
{ @end $6C3CEC }

{ @routine $6C3D10 DScriptStateMachineSetIntValueByName }
procedure DScriptStateMachineSetIntValueByName(const handle: Integer; const name: AnsiString; value: Integer); stdcall;
var
  StateMachine: TXStateMachine;
begin
  StateMachine := DMScript.GetStateMachineByHandle(handle);
  if StateMachine <> nil then
    StateMachine.SetIntValue(name, value);
end;
{ @end $6C3D10 }

{ @routine $6C3D34 DScriptStateMachineGetBoolValueByName }
function DScriptStateMachineGetBoolValueByName(const handle: Integer; const name: AnsiString): Boolean; stdcall;
var
  StateMachine: TXStateMachine;
begin
  StateMachine := DMScript.GetStateMachineByHandle(handle);
  if StateMachine <> nil then
    Result := StateMachine.GetBoolValue(name)
  else
    Result := False;
end;
{ @end $6C3D34 }

{ @routine $6C3D58 DScriptStateMachineSetBoolValueByName }
procedure DScriptStateMachineSetBoolValueByName(const handle: Integer; const name: AnsiString; value: Boolean); stdcall;
var
  StateMachine: TXStateMachine;
begin
  StateMachine := DMScript.GetStateMachineByHandle(handle);
  if StateMachine <> nil then
    StateMachine.SetBoolValue(name, value);
end;
{ @end $6C3D58 }

{ @routine $6C3D7C DScriptStateMachineGetValueByIndex }
function DScriptStateMachineGetValueByIndex(const handle: Integer; const index: Integer): AnsiString; stdcall;
var
  StateMachine: TXStateMachine;
begin
  StateMachine := DMScript.GetStateMachineByHandle(handle);
  if StateMachine <> nil then
    Result := StateMachine.GetValueByInd(index)
  else
    Result := '';
end;
{ @end $6C3D7C }

{ @routine $6C3DB4 DScriptStateMachineSetValueByIndex }
procedure DScriptStateMachineSetValueByIndex(const handle: Integer; const index: Integer; const value: AnsiString); stdcall;
var
  StateMachine: TXStateMachine;
begin
  StateMachine := DMScript.GetStateMachineByHandle(handle);
  if StateMachine <> nil then
    StateMachine.SetValueByInd(index, value);
end;
{ @end $6C3DB4 }

{ @routine $6C3DD8 DScriptStateMachineGetFloatValueByIndex }
function DScriptStateMachineGetFloatValueByIndex(const handle: Integer; const index: Integer): Single; stdcall;
var
  StateMachine: TXStateMachine;
begin
  StateMachine := DMScript.GetStateMachineByHandle(handle);
  if StateMachine <> nil then
    Result := StateMachine.GetFloatValueByInd(index)
  else
    Result := 0;
end;
{ @end $6C3DD8 }

{ @routine $6C3E08 DScriptStateMachineSetFloatValueByIndex }
procedure DScriptStateMachineSetFloatValueByIndex(const handle: Integer; const index: Integer; value: Single); stdcall;
var
  StateMachine: TXStateMachine;
begin
  StateMachine := DMScript.GetStateMachineByHandle(handle);
  if StateMachine <> nil then
    StateMachine.SetFloatValueByInd(index, value);
end;
{ @end $6C3E08 }

{ @routine $6C3E2C DScriptStateMachineGetIntValueByIndex }
function DScriptStateMachineGetIntValueByIndex(const handle: Integer; const index: Integer): Integer; stdcall;
var
  StateMachine: TXStateMachine;
begin
  StateMachine := DMScript.GetStateMachineByHandle(handle);
  if StateMachine <> nil then
    Result := StateMachine.GetIntValueByInd(index)
  else
    Result := 0;
end;
{ @end $6C3E2C }

{ @routine $6C3E50 DScriptStateMachineSetIntValueByIndex }
procedure DScriptStateMachineSetIntValueByIndex(const handle: Integer; const index: Integer; value: Integer); stdcall;
var
  StateMachine: TXStateMachine;
begin
  StateMachine := DMScript.GetStateMachineByHandle(handle);
  if StateMachine <> nil then
    StateMachine.SetIntValueByInd(index, value);
end;
{ @end $6C3E50 }

{ @routine $6C3E74 DScriptStateMachineGetBoolValueByIndex }
function DScriptStateMachineGetBoolValueByIndex(const handle: Integer; const index: Integer): Boolean; stdcall;
var
  StateMachine: TXStateMachine;
begin
  StateMachine := DMScript.GetStateMachineByHandle(handle);
  if StateMachine <> nil then
    Result := StateMachine.GetBoolValueByInd(index)
  else
    Result := False;
end;
{ @end $6C3E74 }

{ @routine $6C3E98 DScriptStateMachineSetBoolValueByIndex }
procedure DScriptStateMachineSetBoolValueByIndex(const handle: Integer; const index: Integer; value: Boolean); stdcall;
var
  StateMachine: TXStateMachine;
begin
  StateMachine := DMScript.GetStateMachineByHandle(handle);
  if StateMachine <> nil then
    StateMachine.SetBoolValueByInd(index, value);
end;
{ @end $6C3E98 }

{ @routine $6C3EBC DScriptStateMachineDeleteVariableByIndex }
procedure DScriptStateMachineDeleteVariableByIndex(const handle: Integer; const index: Integer); stdcall;
var
  StateMachine: TXStateMachine;
begin
  StateMachine := DMScript.GetStateMachineByHandle(handle);
  if StateMachine <> nil then
    StateMachine.FStack.Delete(index);
end;
{ @end $6C3EBC }

{ @routine $6C3EE0 DScriptStateMachineGetIndexByName }
function DScriptStateMachineGetIndexByName(const handle: Integer; const name: AnsiString): Integer; stdcall;
var
  StateMachine: TXStateMachine;
begin
  StateMachine := DMScript.GetStateMachineByHandle(handle);
  if StateMachine <> nil then
    Result := StateMachine.FStack.IndexOfName(name);
end;
{ @end $6C3EE0 }

{ @routine $6C3F0C DScriptStateMachineGetNameByIndex }
function DScriptStateMachineGetNameByIndex(const handle: Integer; const index: Integer): AnsiString; stdcall;
var
  StateMachine: TXStateMachine;
begin
  StateMachine := DMScript.GetStateMachineByHandle(handle);
  if StateMachine <> nil then
    Result := StateMachine.GetNameByInd(index);
end;
{ @end $6C3F0C }

{ @routine $6C3F38 DScriptStateMachineSetNameByIndex }
procedure DScriptStateMachineSetNameByIndex(const handle: Integer; const index: Integer; const name: AnsiString); stdcall;
var
  StateMachine: TXStateMachine;
begin
  StateMachine := DMScript.GetStateMachineByHandle(handle);
  if StateMachine <> nil then
    StateMachine.SetNameByInd(index, name);
end;
{ @end $6C3F38 }

{ @routine $6C3F5C DScriptStateMachineSetVarsCount }
procedure DScriptStateMachineSetVarsCount(const handle: Integer; const count: Integer); stdcall;
var
  StateMachine: TXStateMachine;
begin
  StateMachine := DMScript.GetStateMachineByHandle(handle);
  if StateMachine <> nil then
    StateMachine.SetVariablesCount(count);
end;
{ @end $6C3F5C }

{ @routine $6C3F7C DScriptStateMachineGetVarsCount }
function DScriptStateMachineGetVarsCount(const handle: Integer): Integer; stdcall;
var
  StateMachine: TXStateMachine;
begin
  StateMachine := DMScript.GetStateMachineByHandle(handle);
  if StateMachine <> nil then
    Result := StateMachine.GetVariablesCount
  else
    Result := 0;
end;
{ @end $6C3F7C }

{ @routine $6C3FA0 DScriptStateMachineGetFileScript }
function DScriptStateMachineGetFileScript(const handle: Integer): AnsiString; stdcall;
var
  StateMachine: TXStateMachine;
begin
  StateMachine := DMScript.GetStateMachineByHandle(handle);
  if StateMachine <> nil then
    Result := StateMachine.FFileScript
  else
    Result := '';
end;
{ @end $6C3FA0 }

{ @routine $6C3FD4 DScriptGetCurrentStateMachineHandle }
function DScriptGetCurrentStateMachineHandle: Integer; stdcall;
begin
  Result := StateMachineObjToScriptHandle(DMScript.FCurrentStateMachine);
end;
{ @end $6C3FD4 }

{ @routine $6C3FE0 DScriptStateMachineLibraryInstrMD5Checksum }
function DScriptStateMachineLibraryInstrMD5Checksum: AnsiString; stdcall;
begin
  Result := DMScript.FProject.SMLInstrMD5Checksum;
end;
{ @end $6C3FE0 }

{ @routine $6C3FF8 DScriptStateMachineLibraryCodeMD5Checksum }
function DScriptStateMachineLibraryCodeMD5Checksum: AnsiString; stdcall;
begin
  Result := DMScript.FProject.SMLCodeMD5Checksum;
end;
{ @end $6C3FF8 }

{ @routine $6C4010 DScriptStateMachineLibraryInstrSize }
function DScriptStateMachineLibraryInstrSize: Integer; stdcall;
begin
  Result := DMScript.FProject.SMLInstrSize;
end;
{ @end $6C4010 }

{ @routine $6C4020 DScriptStateMachineLibraryCodeSize }
function DScriptStateMachineLibraryCodeSize: Integer; stdcall;
begin
  Result := DMScript.FProject.SMLCodeSize;
end;
{ @end $6C4020 }

{ @routine $6C4030 DScriptStateMachineGlobalInstrSize }
function DScriptStateMachineGlobalInstrSize: Integer; stdcall;
begin
  Result := DMScript.FProject.SMGInstrSize;
end;
{ @end $6C4030 }

{ @routine $6C4040 DScriptStateMachineGlobalCodeSize }
function DScriptStateMachineGlobalCodeSize: Integer; stdcall;
begin
  Result := DMScript.FProject.SMGCodeSize;
end;
{ @end $6C4040 }

{ @routine $6C4050 DScriptStateMachineLibraryCompile }
procedure DScriptStateMachineLibraryCompile; stdcall;
var
  I, J: Integer;
  Machine: TXStateMachine;
begin
  for I := 0 to TXStateMachineLibrary(DMScript.FProject.MachineLibrary).Count - 1 do
  begin
    Machine := TXStateMachineLibrary(DMScript.FProject.MachineLibrary).Get(I);
    if DMScript.FCurrentStateMachine <> Machine then
      Machine.Compile
    else
      for J := 0 to Machine.StateCount - 1 do
        if Machine.GetStates(J) <> DMScript.FCurrentStateMachine.FCurrentState then
          Machine.GetStates(J).Compile;
  end;
end;
{ @end $6C4050 }

{ @routine $6C40E4 DScriptStateMachineLibraryFlush }
procedure DScriptStateMachineLibraryFlush; stdcall;
var
  I, J: Integer;
  Machine: TXStateMachine;
begin
  for I := 0 to TXStateMachineLibrary(DMScript.FProject.MachineLibrary).Count - 1 do
  begin
    Machine := TXStateMachineLibrary(DMScript.FProject.MachineLibrary).Get(I);
    if DMScript.FCurrentStateMachine <> Machine then
      Machine.Flush
    else
      for J := 0 to Machine.StateCount - 1 do
        if Machine.GetStates(J) <> DMScript.FCurrentStateMachine.FCurrentState then
          Machine.GetStates(J).Flush;
  end;
end;
{ @end $6C40E4 }

{ @routine $6C4178 DScriptStateMachineLoadGlobal }
procedure DScriptStateMachineLoadGlobal; stdcall;
var
  I, J: Integer;
  Machine: TXStateMachine;
begin
  for I := 0 to TXStateMachineLibrary(DMScript.FProject.MachineLibrary).Count - 1 do
  begin
    Machine := TXStateMachineLibrary(DMScript.FProject.MachineLibrary).Get(I);
    if DMScript.FCurrentStateMachine <> Machine then
      Machine.Flush
    else
      for J := 0 to Machine.StateCount - 1 do
        if Machine.GetStates(J) <> DMScript.FCurrentStateMachine.FCurrentState then
          Machine.GetStates(J).Flush;
  end;
  DMScript.LoadGlobal(DMScript.FProject.Resources.FDMScriptGlobalFileName, True);
end;
{ @end $6C4178 }

{ @routine $6C422C DScriptStateMachineReloadGlobal }
procedure DScriptStateMachineReloadGlobal; stdcall;
var
  I, J: Integer;
  Machine: TXStateMachine;
begin
  for I := 0 to TXStateMachineLibrary(DMScript.FProject.MachineLibrary).Count - 1 do
  begin
    Machine := TXStateMachineLibrary(DMScript.FProject.MachineLibrary).Get(I);
    if DMScript.FCurrentStateMachine <> Machine then
      Machine.Flush
    else
      for J := 0 to Machine.StateCount - 1 do
        if Machine.GetStates(J) <> DMScript.FCurrentStateMachine.FCurrentState then
          Machine.GetStates(J).Flush;
  end;
  DMScript.LoadGlobal(DMScript.FProject.Resources.FDMScriptGlobalFileName, True);
end;
{ @end $6C422C }

{ @routine $6C42E0 DScriptStateMachineGlobalVariablesSaveToParser }
procedure DScriptStateMachineGlobalVariablesSaveToParser(const handle: Integer; const justkey: AnsiString; const excludeprivate, addchild: Boolean); stdcall;
var
  Node: TOSWParserStruct;
begin
  Node := DMScript.GetParserStructByHandle(handle);
  if Node <> nil then DMScript.GlobalVariablesSaveToParser(Node, justkey, True, excludeprivate, addchild);
end;
{ @end $6C42E0 }

{ @routine $6C4318 DScriptStateMachineGlobalVariablesLoadFromParser }
procedure DScriptStateMachineGlobalVariablesLoadFromParser(const handle: Integer; const justkey: AnsiString; const excludeprivate, findkey: Boolean); stdcall;
var
  Node: TOSWParserStruct;
begin
  Node := DMScript.GetParserStructByHandle(handle);
  if Node <> nil then DMScript.GlobalVariablesLoadFromParser(Node, justkey, excludeprivate, findkey);
end;
{ @end $6C4318 }

{ @routine $6C434C DScriptStateMachineGlobalVariablesLoadFromStack }
procedure DScriptStateMachineGlobalVariablesLoadFromStack(const statemachinehandle: Integer; const keyclass, keyvar: AnsiString); stdcall;
var
  Machine: TXStateMachine;
begin
  Machine := DMScript.GetStateMachineByHandle(statemachinehandle);
  if Machine <> nil then DMScript.GlobalVariablesLoadFromStack(Machine.FStack, keyclass, keyvar);
end;
{ @end $6C434C }

{ @routine $6C437C DScriptStateMachineGlobalVariablesSaveToStack }
procedure DScriptStateMachineGlobalVariablesSaveToStack(const statemachinehandle: Integer; const keyclass, keyvar: AnsiString); stdcall;
var
  Machine: TXStateMachine;
begin
  Machine := DMScript.GetStateMachineByHandle(statemachinehandle);
  if Machine <> nil then DMScript.GlobalVariablesSaveToStack(Machine.FStack, keyclass, keyvar);
end;
{ @end $6C437C }

{ @routine $6C43AC DScriptGetAddrFunction }
function DScriptGetAddrFunction(const func: AnsiString): Integer; stdcall;
var
  Proc: TDSFunction;
begin
  if func <> '' then
  begin
    Proc := DMScript.GetFunction(func);
    if Proc <> nil then Result := StateMachinePtrToScriptAddr(Proc.Address)
    else Result := 0;
  end
  else Result := 0;
end;
{ @end $6C43AC }

{ @routine $6C43D8 DScriptGetAddrGlobal }
function DScriptGetAddrGlobal(const keyclass, keyvar: AnsiString): Integer; stdcall;
begin
  Result := StateMachinePtrToScriptAddr(Pointer(DMScript.GetAddressGlobalVariable(keyclass, keyvar)));
end;
{ @end $6C43D8 }

{ @routine $6C43F0 DScriptGetAddrInteger }
function DScriptGetAddrInteger(var v: Integer): Integer; stdcall;
begin
  Result := StateMachinePtrToScriptAddr(@v);
end;
{ @end $6C43F0 }

{ @routine $6C43FC DScriptGetAddrFloat }
function DScriptGetAddrFloat(var v: Single): Integer; stdcall;
begin
  Result := StateMachinePtrToScriptAddr(@v);
end;
{ @end $6C43FC }

{ @routine $6C4408 DScriptGetAddrString }
function DScriptGetAddrString(var v: AnsiString): Integer; stdcall;
begin
  Result := StateMachinePtrToScriptAddr(@v);
end;
{ @end $6C4408 }

{ @routine $6C4414 DScriptGetAddrBoolean }
function DScriptGetAddrBoolean(var v: Boolean): Integer; stdcall;
begin
  Result := StateMachinePtrToScriptAddr(@v);
end;
{ @end $6C4414 }

{ @routine $6C4420 DScriptGetAddrPointer }
function DScriptGetAddrPointer(var v: Pointer): Integer; stdcall;
begin
  Result := StateMachinePtrToScriptAddr(@v);
end;
{ @end $6C4420 }

{ @routine $6C442C DScriptGetAddrByte }
function DScriptGetAddrByte(var v: Byte): Integer; stdcall;
begin
  Result := StateMachinePtrToScriptAddr(@v);
end;
{ @end $6C442C }

{ @routine $6C4438 DScriptGetAddrChar }
function DScriptGetAddrChar(var v: Char): Integer; stdcall;
begin
  Result := StateMachinePtrToScriptAddr(@v);
end;
{ @end $6C4438 }

{ @routine $6C4444 DScriptGetAddrWord }
function DScriptGetAddrWord(var v: Word): Integer; stdcall;
begin
  Result := StateMachinePtrToScriptAddr(@v);
end;
{ @end $6C4444 }

{ @routine $6C4450 DScriptGetPtrFunction }
function DScriptGetPtrFunction(const func: AnsiString): Pointer; stdcall;
var
  Symbol: TDSFunction;
begin
  if func <> '' then
  begin
    Symbol := DMScript.GetFunction(func);
    if Symbol <> nil then Result := Symbol.Address else Result := nil;
  end
  else Result := nil;
end;
{ @end $6C4450 }

{ @routine $6C447C DScriptGetPtrGlobal }
function DScriptGetPtrGlobal(const keyclass, keyvar: AnsiString): Pointer; stdcall;
begin
  Result := DMScript.GetPointerGlobalVariable(keyclass, keyvar);
end;
{ @end $6C447C }

{ @routine $6C4494 DScriptGetPtrInteger }
function DScriptGetPtrInteger(var v: Integer): Pointer; stdcall;
begin
  Result := @v;
end;
{ @end $6C4494 }

{ @routine $6C44A0 DScriptGetPtrFloat }
function DScriptGetPtrFloat(var v: Single): Pointer; stdcall;
begin
  Result := @v;
end;
{ @end $6C44A0 }

{ @routine $6C44AC DScriptGetPtrString }
function DScriptGetPtrString(var v: AnsiString): Pointer; stdcall;
begin
  Result := @v;
end;
{ @end $6C44AC }

{ @routine $6C44B8 DScriptGetPtrBoolean }
function DScriptGetPtrBoolean(var v: Boolean): Pointer; stdcall;
begin
  Result := @v;
end;
{ @end $6C44B8 }

{ @routine $6C44C4 DScriptGetPtrPointer }
function DScriptGetPtrPointer(var v: Pointer): Pointer; stdcall;
begin
  Result := @v;
end;
{ @end $6C44C4 }

{ @routine $6C44D0 DScriptGetPtrByte }
function DScriptGetPtrByte(var v: Byte): Pointer; stdcall;
begin
  Result := @v;
end;
{ @end $6C44D0 }

{ @routine $6C44DC DScriptGetPtrChar }
function DScriptGetPtrChar(var v: Char): Pointer; stdcall;
begin
  Result := @v;
end;
{ @end $6C44DC }

{ @routine $6C44E8 DScriptGetPtrWord }
function DScriptGetPtrWord(var v: Word): Pointer; stdcall;
begin
  Result := @v;
end;
{ @end $6C44E8 }

{ @routine $6C44F4 DScriptAddrToPointer }
function DScriptAddrToPointer(const addr: Integer): Pointer; stdcall;
begin
  Result := StateMachineAddrToScriptPtr(addr);
end;
{ @end $6C44F4 }

{ @routine $6C4500 DScriptPointerToAddr }
function DScriptPointerToAddr(const p: Pointer): Integer; stdcall;
begin
  Result := StateMachinePtrToScriptAddr(p);
end;
{ @end $6C4500 }

{ @routine $6C450C DScriptGetMem }
procedure DScriptGetMem(var p: Pointer; size: Integer); stdcall;
begin
  try
    GetMem(p, size);
  except
  end;
end;
{ @end $6C450C }

{ @routine $6C4548 DScriptReallocMem }
procedure DScriptReallocMem(var p: Pointer; size: Integer); stdcall;
begin
  try
    ReallocMem(p, size);
  except
  end;
end;
{ @end $6C4548 }

{ @routine $6C4584 DScriptFreeMem }
procedure DScriptFreeMem(const p: Pointer); stdcall;
begin
  try
    if p <> nil then
      FreeMem(p);
  except
  end;
end;
{ @end $6C4584 }

{ @routine $6C45C0 DScriptMoveMem }
procedure DScriptMoveMem(const source: Pointer; var dest: Pointer; count: Integer); stdcall;
begin
  try
    if (source <> nil) and (dest <> nil) and (count > 0) then
      Move(source^, dest^, count);
  except
  end;
end;
{ @end $6C45C0 }

{ @routine $6C460C DScriptFillMem }
procedure DScriptFillMem(var p: Pointer; size, val: Integer); stdcall;
begin
  try
    if p <> nil then
      FillChar(p^, size, val);
  except
  end;
end;
{ @end $6C460C }

{ @routine $6C4650 DScriptAssigned }
function DScriptAssigned(const p: Pointer): Boolean; stdcall;
begin
  Result := p <> nil;
end;
{ @end $6C4650 }

{ @routine $6C4660 DScriptStateMachineRegisterUnitsToLog }
procedure DScriptStateMachineRegisterUnitsToLog(funcs, consts, vars, types: Boolean); stdcall;
var
  I, J: Integer;
  UnitList: TDSBaseObjectList;
  ScriptUnit: TDSUnit;
begin
  {$IFNDEF UTILITY}
  UnitList := TDSBaseObjectList.Create(nil, True);
  UnitList.Add(DMScript);
  for I := 0 to UnitList.Count - 1 do
  begin
    ScriptUnit := TDSUnit(UnitList.Get(I));
    ScriptLog('---- ' + ScriptUnit.Name + ' ----');
    if funcs then
    begin
      ScriptLog('---- Function ----');
      for J := 0 to ScriptUnit.GetFuncCount - 1 do
        ScriptLog(ScriptUnit.GetFuncByIndex(J).ToString);
    end;
    if consts then
    begin
      ScriptLog('---- Constants ----');
      for J := 0 to ScriptUnit.GetConstantCount - 1 do
        ScriptLog(ScriptUnit.GetConstantByIndex(J).ToString);
    end;
    if vars then
    begin
      ScriptLog('---- Variables ----');
      for J := 0 to ScriptUnit.GetVariablesCount - 1 do
        ScriptLog(ScriptUnit.GetVariableByIndex(J).ToString);
    end;
    if types then
    begin
      ScriptLog('---- Types ----');
      for J := 0 to ScriptUnit.GetTypeCount - 1 do
        ScriptLog(ScriptUnit.GetTypeByIndex(J).ToString);
    end;
  end;
  UnitList.Free;
  {$ENDIF}
end;
{ @end $6C4660 }

{ @routine $6C48CC DScriptStateMachineReloadScript }
procedure DScriptStateMachineReloadScript(const filescript: AnsiString); stdcall;
begin
  DMScript.FProject.MachineLibrary.Reload(filescript);
end;
{ @end $6C48CC }

{ @routine $6C48E8 DScriptStateMachineReloadLibrary }
procedure DScriptStateMachineReloadLibrary; stdcall;
begin
  DMScript.FProject.MachineLibrary.ReloadLibrary;
end;
{ @end $6C48E8 }

{ @routine $6C48FC DScriptStateMachineReloadGUI }
procedure DScriptStateMachineReloadGUI; stdcall;
var
  I: Integer;
  Loaded: TXStateMachine;
begin
  Loaded := TXStateMachine.Create;
  Loaded.LoadFromTextFile(DMScript.FProject.GetGuiBaseControl.GetStateMachineFileName);
  if Loaded.StateCount <> DMScript.FProject.GetGuiBaseControl.FStateMachine.StateCount then
    DMScript.FProject.GetGuiBaseControl.FStateMachine.LoadFromTextFile(DMScript.FProject.GetGuiBaseControl.GetStateMachineFileName)
  else
    for I := 0 to Loaded.StateCount - 1 do
      DMScript.FProject.GetGuiBaseControl.FStateMachine.GetStates(I).Assign(Loaded.GetStates(I));
  Loaded.Free;
end;
{ @end $6C48FC }

{ @routine $6C4A0C DScriptEvaluateCode }
procedure DScriptEvaluateCode(const code: AnsiString); stdcall;
begin
  DMScript.EvaluateCode(code);
end;
{ @end $6C4A0C }

{ @routine $6C4A20 DScriptEvaluateFile }
function DScriptEvaluateFile(const filename: AnsiString): Boolean; stdcall;
begin
  Result := DMScript.EvaluateFile(filename);
end;
{ @end $6C4A20 }

{ @routine $6C4A34 DScriptEvaluateCodeThread }
function DScriptEvaluateCodeThread(const code: AnsiString): Boolean; stdcall;
begin
  Result := DMScript.EvaluateCodeThread(code);
end;
{ @end $6C4A34 }

{ @routine $6C4A48 DScriptEvaluateFileThread }
function DScriptEvaluateFileThread(const filename: AnsiString): Boolean; stdcall;
begin
  Result := DMScript.EvaluateFileThread(filename);
end;
{ @end $6C4A48 }

{ @routine $6C4A5C DScriptLockThreadAcquire }
procedure DScriptLockThreadAcquire; stdcall;
begin
  if DMScript.FThreadLock <> nil then DMScript.FThreadLock.Acquire;
end;
{ @end $6C4A5C }

{ @routine $6C4A7C DScriptLockThreadRelease }
procedure DScriptLockThreadRelease; stdcall;
begin
  if DMScript.FThreadLock <> nil then DMScript.FThreadLock.Release;
end;
{ @end $6C4A7C }

{ @routine $6C4A9C DScriptRefreshFileList }
function DScriptRefreshFileList(const path: AnsiString): Integer; stdcall;
begin
  Result := DMScript.RefreshFileList(path);
end;
{ @end $6C4A9C }

{ @routine $6C4AB0 DScriptGetFileListNameByIndex }
function DScriptGetFileListNameByIndex(const index: Integer): AnsiString; stdcall;
begin
  if (index >= 0) and (index < DMScript.FFileList.Count) then
    Result := DMScript.FFileList[index]
  else Result := '';
end;
{ @end $6C4AB0 }

{ @routine $6C4AF0 DScriptStateMachineGetMapSMHandle }
function DScriptStateMachineGetMapSMHandle: Integer; stdcall;
begin
  Result := StateMachineObjToScriptHandle(DMScript.FProject.FMap.StateMachine);
end;
{ @end $6C4AF0 }

{ @routine $6C4B00 DScriptStateMachineGetGUISMHandle }
function DScriptStateMachineGetGUISMHandle: Integer; stdcall;
begin
  Result := StateMachineObjToScriptHandle(DMScript.FProject.GetGuiBaseControl.FStateMachine);
end;
{ @end $6C4B00 }

{ @routine $6C4B14 DScriptStateMachineGetGrpSMHandle }
function DScriptStateMachineGetGrpSMHandle(const racename: AnsiString): Integer; stdcall;
var
  Race: TXRace;
begin
  Race := DMScript.FProject.Races.GetRaceByName(racename);
  if Race <> nil then
    Result := StateMachineObjToScriptHandle(Race.FGroupsStateMachine)
  else
    Result := 0;
end;
{ @end $6C4B14 }

{ @routine $6C4B3C DScriptStateMachineGetPlrSMHandle }
function DScriptStateMachineGetPlrSMHandle(const racename: AnsiString): Integer; stdcall;
var
  Race: TXRace;
begin
  Race := DMScript.FProject.Races.GetRaceByName(racename);
  if Race <> nil then
    Result := StateMachineObjToScriptHandle(Race.FGlobalStateMachine)
  else
    Result := 0;
end;
{ @end $6C4B3C }

{ @routine $6C4B64 DScriptStateMachineGetObjSMHandle }
function DScriptStateMachineGetObjSMHandle(const racename, basename: AnsiString): Integer; stdcall;
var
  ObjectItem: TXObjectItem;
begin
  ObjectItem := DMScript.FProject.Races.GetObjectItemByRaceNameAndBaseName(racename, basename);
  if ((ObjectItem <> nil) and (ObjectItem.GetProperties <> nil)) and (ObjectItem.GetProperties.FStateMachine <> nil) then
    Result := StateMachineObjToScriptHandle(ObjectItem.GetProperties.FStateMachine.FStateMachine)
  else
    Result := 0;
end;
{ @end $6C4B64 }

{ @routine $6C4BB4 DScriptStateMachineGetGrpSMHandleByRaceInd }
function DScriptStateMachineGetGrpSMHandleByRaceInd(const raceind: Integer): Integer; stdcall;
var
  Race: TXRace;
begin
  Race := DMScript.FProject.Races.GetRaceByIndex(raceind);
  if Race <> nil then
    Result := StateMachineObjToScriptHandle(Race.FGroupsStateMachine)
  else
    Result := 0;
end;
{ @end $6C4BB4 }

{ @routine $6C4BDC DScriptStateMachineGetPlrSMHandleByRaceInd }
function DScriptStateMachineGetPlrSMHandleByRaceInd(const raceind: Integer): Integer; stdcall;
var
  Race: TXRace;
begin
  Race := DMScript.FProject.Races.GetRaceByIndex(raceind);
  if Race <> nil then
    Result := StateMachineObjToScriptHandle(Race.FGlobalStateMachine)
  else
    Result := 0;
end;
{ @end $6C4BDC }

{ @routine $6C4C04 DScriptStateMachineGetObjSMHandleByRaceInd }
function DScriptStateMachineGetObjSMHandleByRaceInd(const raceind: Integer; const basename: AnsiString): Integer; stdcall;
var
  Race: TXRace;
  Item: TXObjectItem;
begin
  Race := DMScript.FProject.Races.GetRaceByIndex(raceind);
  if Race <> nil then
  begin
    Item := Race.GetObjectItemByBaseName(basename);
    if (Item <> nil) and (Item.GetProperties <> nil) and (Item.GetProperties.FStateMachine <> nil) then
      Result := StateMachineObjToScriptHandle(Item.GetProperties.FStateMachine.FStateMachine)
    else Result := 0;
  end
  else Result := 0;
end;
{ @end $6C4C04 }

{ @routine $6C4C64 DScriptStateMachineGetOwnerHndByHandle }
function DScriptStateMachineGetOwnerHndByHandle(const smhnd: Integer): Integer; stdcall;
var
  StateMachine: TXStateMachine;
begin
  StateMachine := DMScript.GetStateMachineByHandle(smhnd);
  if StateMachine <> nil then
    Result := StateMachineObjToScriptHandle(TObject(StateMachine.FOwnerHnd))
  else
    Result := 0;
end;
{ @end $6C4C64 }

{ @routine $6C4C84 DScriptStateMachineGetStateNameByInd }
function DScriptStateMachineGetStateNameByInd(const smhnd, stateind: Integer): AnsiString; stdcall;
var
  StateMachine: TXStateMachine;
begin
  StateMachine := DMScript.GetStateMachineByHandle(smhnd);
  if StateMachine <> nil then
    Result := StateMachine.StateNameByIndex(stateind)
  else
    Result := '';
end;
{ @end $6C4C84 }

{ @routine $6C4CBC DScriptStateMachineGetStateIndByName }
function DScriptStateMachineGetStateIndByName(const smhnd: Integer; const statename: AnsiString): Integer; stdcall;
var
  StateMachine: TXStateMachine;
begin
  StateMachine := DMScript.GetStateMachineByHandle(smhnd);
  if StateMachine <> nil then
    Result := StateMachine.IndexOfState(statename)
  else
    Result := -1;
end;
{ @end $6C4CBC }

{ @routine $6C4CE4 DScriptStateMachineGetStateHndByInd }
function DScriptStateMachineGetStateHndByInd(const smhnd, stateind: Integer): Integer; stdcall;
var
  StateMachine: TXStateMachine;
begin
  StateMachine := DMScript.GetStateMachineByHandle(smhnd);
  if StateMachine <> nil then
    Result := StateMachineObjToScriptHandle(StateMachine.GetStates(stateind))
  else
    Result := 0;
end;
{ @end $6C4CE4 }

{ @routine $6C4D10 DScriptStateMachineGetStateHndByName }
function DScriptStateMachineGetStateHndByName(const smhnd: Integer; const statename: AnsiString): Integer; stdcall;
var
  Machine: TXStateMachine;
begin
  Machine := DMScript.GetStateMachineByHandle(smhnd);
  if Machine <> nil then Result := StateMachineObjToScriptHandle(Machine.StateByName(statename))
  else Result := 0;
end;
{ @end $6C4D10 }

{ @routine $6C4D3C DScriptStateMachineExecuteByInd }
procedure DScriptStateMachineExecuteByInd(const smhnd, stateind: Integer); stdcall;
var
  StateMachine: TXStateMachine;
begin
  StateMachine := DMScript.GetStateMachineByHandle(smhnd);
  if StateMachine <> nil then
    StateMachine.ExecuteStateByIndex(stateind);
end;
{ @end $6C4D3C }

{ @routine $6C4D5C DScriptStateExecuteByHnd }
procedure DScriptStateExecuteByHnd(const smhnd, statehnd: Integer); stdcall;
var
  S: TXBaseState;
  Machine: TXStateMachine;
begin
  S := DMScript.GetStateByHandle(statehnd);
  if S <> nil then
  begin
    Machine := DMScript.GetStateMachineByHandle(smhnd);
    if Machine <> nil then S.Execute(Machine);
  end;
end;
{ @end $6C4D5C }

{ @routine $6C4D94 DScriptStateExecuteTagByHnd }
procedure DScriptStateExecuteTagByHnd(const smhnd, statehnd, taghandle: Integer); stdcall;
var
  S: TXBaseState;
  Machine: TXStateMachine;
begin
  S := DMScript.GetStateByHandle(statehnd);
  if S <> nil then
  begin
    Machine := DMScript.GetStateMachineByHandle(smhnd);
    if Machine <> nil then S.ExecuteTag(Machine, StateMachineTagHandleToObj(taghandle));
  end;
end;
{ @end $6C4D94 }

{ @routine $6C4DD0 DScriptStateDirectExecuteByHnd }
procedure DScriptStateDirectExecuteByHnd(const smhnd, statehnd: Integer); stdcall;
var
  S: TXBaseState;
  Machine: TXStateMachine;
begin
  S := DMScript.GetStateByHandle(statehnd);
  if S <> nil then
  begin
    Machine := DMScript.GetStateMachineByHandle(smhnd);
    if Machine <> nil then S.DirectExecute(Machine);
  end;
end;
{ @end $6C4DD0 }

{ @routine $6C4E08 DScriptStateDirectExecuteTagByHnd }
procedure DScriptStateDirectExecuteTagByHnd(const smhnd, statehnd, taghandle: Integer); stdcall;
var
  S: TXBaseState;
  Machine: TXStateMachine;
begin
  S := DMScript.GetStateByHandle(statehnd);
  if S <> nil then
  begin
    Machine := DMScript.GetStateMachineByHandle(smhnd);
    if Machine <> nil then S.DirectExecuteTag(Machine, StateMachineTagHandleToObj(taghandle));
  end;
end;
{ @end $6C4E08 }

{ @routine $6C4E44 DScriptStateMachineGetArgsCount }
function DScriptStateMachineGetArgsCount(const smhnd: Integer): Integer; stdcall;
var
  StateMachine: TXStateMachine;
begin
  StateMachine := DMScript.GetStateMachineByHandle(smhnd);
  if (StateMachine <> nil) and (StateMachine.FArgs <> nil) then
    Result := StateMachine.FArgs.GetInfoCount
  else
    Result := 0;
end;
{ @end $6C4E44 }

{ @routine $6C4E70 DScriptStateMachineGetArgIndByKey }
function DScriptStateMachineGetArgIndByKey(const smhnd: Integer; const key: AnsiString; const size: Integer): Integer; stdcall;
var
  StateMachine: TXStateMachine;
begin
  StateMachine := DMScript.GetStateMachineByHandle(smhnd);
  if (StateMachine <> nil) and (StateMachine.FArgs <> nil) then
    Result := StateMachine.FArgs.GetInfoIndByKey(key, size)
  else
    Result := -1;
end;
{ @end $6C4E70 }

{ @routine $6C4EA4 DScriptStateMachineGetArgKeyByInd }
function DScriptStateMachineGetArgKeyByInd(const smhnd, argind: Integer): AnsiString; stdcall;
var
  StateMachine: TXStateMachine;
  ArgInfo: TXArgInfo;
begin
  StateMachine := DMScript.GetStateMachineByHandle(smhnd);
  if (StateMachine <> nil) and (StateMachine.FArgs <> nil) then
  begin
    ArgInfo := StateMachine.FArgs.GetInfoByInd(argind);
    if ArgInfo <> nil then
      Result := ArgInfo.Key
    else
      Result := '';
  end
  else
    Result := '';
end;
{ @end $6C4EA4 }

{ @routine $6C4EF8 DScriptStateMachineGetArgInfoByInd }
procedure DScriptStateMachineGetArgInfoByInd(const smhnd, argind: Integer; var key: AnsiString;
  var size: Integer; var typ: AnsiString; var enbl: Boolean); stdcall;
var
  Machine: TXStateMachine;
  Info: TXArgInfo;
begin
  Machine := DMScript.GetStateMachineByHandle(smhnd);
  if (Machine <> nil) and (Machine.FArgs <> nil) then
  begin
    Info := Machine.FArgs.GetInfoByInd(argind);
    if Info <> nil then
    begin
      key := Info.Key;
      size := Info.Size;
      typ := Info.TypeName;
      enbl := Info.Active;
    end
    else
    begin
      key := '';
      size := 0;
      typ := '';
      enbl := False;
    end;
  end
  else
  begin
    key := '';
    size := 0;
    typ := '';
    enbl := False;
  end;
end;
{ @end $6C4EF8 }

{ @routine $6C4F8C DScriptStateMachineGetArgDataByInd }
function DScriptStateMachineGetArgDataByInd(const smhnd, argind: Integer): Pointer; stdcall;
var
  StateMachine: TXStateMachine;
begin
  {$IFDEF CPUX86_64}{$IFDEF FPC}
  StateMachine := TXStateMachine(ScriptHandleToObj(smhnd, TXStateMachine));
  {$ELSE}
  StateMachine := DMScript.GetStateMachineByHandle(smhnd);
  {$ENDIF}{$ELSE}
  StateMachine := DMScript.GetStateMachineByHandle(smhnd);
  {$ENDIF}
  if (StateMachine <> nil) and (StateMachine.FArgs <> nil) then
    Result := StateMachine.FArgs.GetDataByInd(argind)
  else
    Result := nil;
end;
{ @end $6C4F8C }

{ @routine $6C4FBC DScriptStateMachineSetArgDataByInd }
procedure DScriptStateMachineSetArgDataByInd(const smhnd, argind: Integer; data: Pointer); stdcall;
var
  Machine: TXStateMachine;
  Info: TXArgInfo;
begin
  Machine := DMScript.GetStateMachineByHandle(smhnd);
  if (Machine <> nil) and (Machine.FArgs <> nil) then
  begin
    Info := Machine.FArgs.GetInfoByInd(argind);
    if Info <> nil then Move(data^, Machine.FArgs.GetOrAddData(argind)^, Info.Size);
  end;
end;
{ @end $6C4FBC }

{ @routine $6C500C DScriptStateGetArgsCount }
function DScriptStateGetArgsCount(const statehnd: Integer): Integer; stdcall;
var
  BaseState: TXBaseState;
begin
  BaseState := DMScript.GetStateByHandle(statehnd);
  if BaseState <> nil then
    Result := TXDWSState(BaseState).CountArgsIndices
  else
    Result := 0;
end;
{ @end $6C500C }

{ @routine $6C5030 DScriptStateGetArgIndByKey }
function DScriptStateGetArgIndByKey(const statehnd: Integer; const key: AnsiString; const size: Integer): Integer; stdcall;
var
  BaseState: TXBaseState;
begin
  BaseState := DMScript.GetStateByHandle(statehnd);
  if BaseState <> nil then
    Result := TXDWSState(BaseState).IndexOfArgsIndices(key, size)
  else
    Result := 0;
end;
{ @end $6C5030 }

{ @routine $6C5058 DScriptStateGetArgKeyByInd }
function DScriptStateGetArgKeyByInd(const statehnd, argind: Integer): AnsiString; stdcall;
var
  S: TXBaseState;
  Info: TXArgInfo;
begin
  S := DMScript.GetStateByHandle(statehnd);
  if (S <> nil) and (S.GetOwner <> nil) and (S.GetOwner.FArgs <> nil) and
    (TXDWSState(S).FArgumentIndices <> nil) and (argind >= 0) and (argind < TXDWSState(S).FArgumentIndices.Count) then
  begin
    Info := S.GetOwner.FArgs.GetInfoByInd(TXDWSState(S).FArgumentIndices[argind]);
    if Info <> nil then Result := Info.Key else Result := '';
  end
  else Result := '';
end;
{ @end $6C5058 }

{ @routine $6C50E8 DScriptStateGetArgInfoByInd }
procedure DScriptStateGetArgInfoByInd(const statehnd, argind: Integer; var key: AnsiString; var size: Integer; var typ: AnsiString; var enbl: Boolean); stdcall;
var
  S: TXBaseState;
  Info: TXArgInfo;
begin
  S := DMScript.GetStateByHandle(statehnd);
  if (S <> nil) and (S.GetOwner <> nil) and (S.GetOwner.FArgs <> nil) and
    (TXDWSState(S).FArgumentIndices <> nil) and (argind >= 0) and (argind < TXDWSState(S).FArgumentIndices.Count) then
  begin
    Info := S.GetOwner.FArgs.GetInfoByInd(TXDWSState(S).FArgumentIndices[argind]);
    if Info <> nil then
    begin
      key := Info.Key;
      size := Info.Size;
      typ := Info.TypeName;
      enbl := Info.Active;
    end
    else
    begin
      key := '';
      size := 0;
      typ := '';
      enbl := False;
    end;
  end
  else
  begin
    key := '';
    size := 0;
    typ := '';
    enbl := False;
  end;
end;
{ @end $6C50E8 }

{ @routine $6C51C4 DScriptStateGetArgDataByInd }
function DScriptStateGetArgDataByInd(const smhnd, statehnd, argind: Integer): Pointer; stdcall;
var
  S: TXBaseState;
  Machine: TXStateMachine;
begin
  S := DMScript.GetStateByHandle(statehnd);
  if S <> nil then
  begin
    Machine := DMScript.GetStateMachineByHandle(smhnd);
    if (Machine <> nil) and (Machine.FArgs <> nil) and (TXDWSState(S).FArgumentIndices <> nil) and
      (argind >= 0) and (argind < TXDWSState(S).FArgumentIndices.Count) then
      Result := Machine.FArgs.GetDataByInd(TXDWSState(S).FArgumentIndices[argind])
    else Result := nil;
  end
  else Result := nil;
end;
{ @end $6C51C4 }

{ @routine $6C5230 DScriptStateSetArgDataByInd }
procedure DScriptStateSetArgDataByInd(const smhnd, statehnd, argind: Integer; data: Pointer); stdcall;
var
  S: TXBaseState;
  Machine: TXStateMachine;
  Index: Integer;
  Info: TXArgInfo;
  Destination: Pointer;
begin
  S := DMScript.GetStateByHandle(statehnd);
  if S <> nil then
  begin
    Machine := DMScript.GetStateMachineByHandle(smhnd);
    if (Machine <> nil) and (Machine.FArgs <> nil) and (TXDWSState(S).FArgumentIndices <> nil) and
      (argind >= 0) and (argind < TXDWSState(S).FArgumentIndices.Count) then
    begin
      Index := TXDWSState(S).FArgumentIndices[argind];
      Info := Machine.FArgs.GetInfoByInd(Index);
      if Info <> nil then
      begin
        Destination := Machine.FArgs.GetOrAddData(Index);
        Move(data^, Destination^, Info.Size);
      end;
    end;
  end;
end;
{ @end $6C5230 }

{ @routine $6C52B4 DScriptGetStateOwnerStateMachineHandle }
function DScriptGetStateOwnerStateMachineHandle(const statehnd: Integer): Integer; stdcall;
var
  State: TXBaseState;
begin
  State := DMScript.GetStateByHandle(statehnd);
  if State <> nil then
    Result := StateMachineObjToScriptHandle(State.GetOwner)
  else
    Result := 0;
end;
{ @end $6C52B4 }

{ @routine $6C52DC DScriptGetGameObjectStateMachineHandle }
function DScriptGetGameObjectStateMachineHandle(const gohnd: Integer): Integer; stdcall;
var
  GameObject: TXGameObject;
begin
  {$IFDEF CPUX86_64}{$IFDEF FPC}
  GameObject := TXGameObject(ScriptHandleToObj(gohnd, TXGameObject));
  if (GameObject <> nil) and (GameObject.FObjectData <> nil) and
     (GameObject.FObjectData.FStateMachine <> nil) then
    Result := StateMachineObjToScriptHandle(GameObject.FObjectData.FStateMachine.FStateMachine)
  else
    Result := 0;
  {$ELSE}
  GameObject := DMScript.GetGameObjectByHandle(gohnd);
  if GameObject <> nil then
    Result := StateMachineObjToScriptHandle(GameObject.GetStateMachine)
  else
    Result := 0;
  {$ENDIF}{$ELSE}
  GameObject := DMScript.GetGameObjectByHandle(gohnd);
  if GameObject <> nil then
    Result := StateMachineObjToScriptHandle(GameObject.GetStateMachine)
  else
    Result := 0;
  {$ENDIF}
end;
{ @end $6C52DC }

{ @routine $6C5304 DScriptGetGroupStateMachineHandle }
function DScriptGetGroupStateMachineHandle(const grhnd: Integer): Integer; stdcall;
var
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhnd);
  if Group <> nil then
    Result := StateMachineObjToScriptHandle(Group.FStateMachine)
  else
    Result := 0;
end;
{ @end $6C5304 }

{ @routine $6C5324 DScriptGetPlayerStateMachineHandle }
function DScriptGetPlayerStateMachineHandle(const plhnd: Integer): Integer; stdcall;
var
  Player: TXPlayer;
begin
  Player := DMScript.GetPlayerByHandle(plhnd);
  if Player <> nil then
    Result := StateMachineObjToScriptHandle(Player.FStateMachine)
  else
    Result := 0;
end;
{ @end $6C5324 }

{ @routine $6C5344 DScriptGetCurrentStateHandle }
function DScriptGetCurrentStateHandle: Integer; stdcall;
begin
  Result := StateMachineObjToScriptHandle(DMScript.FCurrentStateMachine.FCurrentState);
end;
{ @end $6C5344 }

{ @routine $6C5350 DScriptGetCurrentStateName }
function DScriptGetCurrentStateName: AnsiString; stdcall;
begin
  if DMScript.FCurrentStateMachine <> nil then
    Result := DMScript.FCurrentStateMachine.GetCurrentStateName
  else
    Result := '';
end;
{ @end $6C5350 }

{ @routine $6C5380 DScriptGetCurrentStateIndex }
function DScriptGetCurrentStateIndex: Integer; stdcall;
begin
  Result := DMScript.FCurrentStateMachine.FCurrentStateIndex;
end;
{ @end $6C5380 }

{ @routine $6C538C DScriptGetCurrentStateFileName }
function DScriptGetCurrentStateFileName: AnsiString; stdcall;
begin
  if (DMScript.FCurrentStateMachine.FCurrentState = nil) or
    not DMScript.FCurrentStateMachine.FCurrentState.IsUsedFile then
    Result := DMScript.FCurrentStateMachine.FFileScript
  else Result := DMScript.FCurrentStateMachine.FCurrentState.FUsedFileName;
end;
{ @end $6C538C }

{ @routine $6C53E4 DScriptGetCurrentStateMachineFileName }
function DScriptGetCurrentStateMachineFileName: AnsiString; stdcall;
begin
  Result := DMScript.FCurrentStateMachine.FFileScript;
end;
{ @end $6C53E4 }

{ @routine $6C5400 DScriptGetCurrentStateIsUsedFile }
function DScriptGetCurrentStateIsUsedFile: Boolean; stdcall;
begin
  if DMScript.FCurrentStateMachine.FCurrentState <> nil then
    Result := DMScript.FCurrentStateMachine.FCurrentState.IsUsedFile
  else
    Result := False;
end;
{ @end $6C5400 }

{ @routine $6C5424 DScriptGetCurrentStateUsedFileName }
function DScriptGetCurrentStateUsedFileName: AnsiString; stdcall;
begin
  if DMScript.FCurrentStateMachine.FCurrentState <> nil then
    Result := DMScript.FCurrentStateMachine.FCurrentState.FUsedFileName
  else
    Result := '';
end;
{ @end $6C5424 }

{ @routine $6C545C DScriptGetTagObjectByStateMachine }
function DScriptGetTagObjectByStateMachine(const smhnd: Integer): Integer; stdcall;
var
  StateMachine: TXStateMachine;
begin
  StateMachine := DMScript.GetStateMachineByHandle(smhnd);
  if StateMachine <> nil then
    Result := StateMachineRawTagToScriptHandle(StateMachine.FTagObjectByStateMachine)
  else
    Result := 0;
end;
{ @end $6C545C }

{ @routine $6C547C DScriptCreateTypeBase }
function DScriptCreateTypeBase(const typ: Pointer): Pointer; stdcall;
begin
  Result := nil;
  DMScript.CreateData(TDSTypeBase(typ), Result, True, True);
end;
{ @end $6C547C }

{ @routine $6C549C DScriptDestroyTypeBase }
procedure DScriptDestroyTypeBase(const typ: Pointer; var addr: Pointer); stdcall;
begin
  DMScript.DestroyData(TDSTypeBase(typ), addr, True);
end;
{ @end $6C549C }

{ @routine $6C54B8 DScriptConstructorTypeBase }
procedure DScriptConstructorTypeBase(const typ, addr: Pointer); stdcall;
begin
  DMScript.ConstructorData(TDSTypeBase(typ), addr);
end;
{ @end $6C54B8 }

{ @routine $6C54D0 DScriptDestructorTypeBase }
procedure DScriptDestructorTypeBase(const typ, addr: Pointer); stdcall;
begin
  DMScript.DestructorData(TDSTypeBase(typ), addr);
end;
{ @end $6C54D0 }

{ @routine $6C54E8 DScriptGetTypeNameByTypeBase }
function DScriptGetTypeNameByTypeBase(const typ: Pointer): AnsiString; stdcall;
begin
  if typ <> nil then Result := TDSTypeBase(typ).Name else Result := '';
end;
{ @end $6C54E8 }

{ @routine $6C5510 DScriptGetTypeBaseByTypeName }
function DScriptGetTypeBaseByTypeName(const typnam: AnsiString; const findinserialtypes: Boolean): Pointer; stdcall;
begin
  if not findinserialtypes then
    Result := DMScript.GetTypeByName(typnam)
  else
    if DMScript.FTypeBaseByTypeName <> nil then
      Result := DMScript.FTypeBaseByTypeName.GetTypeByName(typnam)
    else
      Result := nil;
end;
{ @end $6C5510 }

{ @routine $6C5554 DScriptGetStreamSizeTypeBase }
function DScriptGetStreamSizeTypeBase(const typ, addr: Pointer; const nam: AnsiString; const sm: Integer; useproc: Boolean): Integer; stdcall;
begin
  {$IFDEF CPUX86_64}{$IFDEF FPC}
  if typ = nil then
  begin
    Result := 0;
    Exit;
  end;
  Result := DMScript.GetStreamSizeTypeBase(TDSTypeBase(typ), addr, nam, DMScript.GetStateMachineByHandle(sm), useproc);
  {$ELSE}
  Result := DMScript.GetStreamSizeTypeBase(TDSTypeBase(typ), addr, nam, TXStateMachine(PtrInt(sm)), useproc);
  {$ENDIF}{$ELSE}
  Result := DMScript.GetStreamSizeTypeBase(TDSTypeBase(typ), addr, nam, TXStateMachine(PtrInt(sm)), useproc);
  {$ENDIF}
end;
{ @end $6C5554 }

{ @routine $6C5578 DScriptSaveStreamTypeBase }
procedure DScriptSaveStreamTypeBase(const fs: Integer; const typ, addr: Pointer; const nam: AnsiString; const sm: Integer; useproc: Boolean); stdcall;
{$IFDEF CPUX86_64}{$IFDEF FPC}
var
  Stream: TStream;
{$ENDIF}{$ENDIF}
begin
  {$IFDEF CPUX86_64}{$IFDEF FPC}
  Stream := TStream(ScriptHandleToObj(TScriptHandle(fs), TStream));
  if (Stream = nil) or (typ = nil) then Exit;
  DMScript.SaveStreamTypeBase(Stream, TDSTypeBase(typ), addr, nam, DMScript.GetStateMachineByHandle(sm), useproc);
  {$ELSE}
  DMScript.SaveStreamTypeBase(TStream(PtrInt(fs)), TDSTypeBase(typ), addr, nam, TXStateMachine(PtrInt(sm)), useproc);
  {$ENDIF}{$ELSE}
  DMScript.SaveStreamTypeBase(TStream(PtrInt(fs)), TDSTypeBase(typ), addr, nam, TXStateMachine(PtrInt(sm)), useproc);
  {$ENDIF}
end;
{ @end $6C5578 }

{ @routine $6C55A0 DScriptLoadStreamTypeBase }
procedure DScriptLoadStreamTypeBase(const fs: Integer; const typ, addr: Pointer; const nam: AnsiString; const sm: Integer; useproc: Boolean); stdcall;
{$IFDEF CPUX86_64}{$IFDEF FPC}
var
  Stream: TStream;
{$ENDIF}{$ENDIF}
begin
  {$IFDEF CPUX86_64}{$IFDEF FPC}
  Stream := TStream(ScriptHandleToObj(TScriptHandle(fs), TStream));
  if (Stream = nil) or (typ = nil) then Exit;
  DMScript.LoadStreamTypeBase(Stream, TDSTypeBase(typ), addr, nam, DMScript.GetStateMachineByHandle(sm), useproc);
  {$ELSE}
  DMScript.LoadStreamTypeBase(TStream(PtrInt(fs)), TDSTypeBase(typ), addr, nam, TXStateMachine(PtrInt(sm)), useproc);
  {$ENDIF}{$ELSE}
  DMScript.LoadStreamTypeBase(TStream(PtrInt(fs)), TDSTypeBase(typ), addr, nam, TXStateMachine(PtrInt(sm)), useproc);
  {$ENDIF}
end;
{ @end $6C55A0 }

{ @routine $6C55C8 DScriptMergeStreamTypeBase }
procedure DScriptMergeStreamTypeBase(const fs: Integer; const typdst: Pointer; const addr: Pointer; const nam: AnsiString; const sm: Integer; useproc: Boolean; const typsrc: Pointer; const compared: Boolean); stdcall;
{$IFDEF CPUX86_64}{$IFDEF FPC}
var
  Stream: TStream;
{$ENDIF}{$ENDIF}
begin
  {$IFDEF CPUX86_64}{$IFDEF FPC}
  Stream := TStream(ScriptHandleToObj(TScriptHandle(fs), TStream));
  if (Stream = nil) or ((typsrc = nil) and (typdst = nil)) then Exit;
  DMScript.LoadStreamTypeBase(Stream, TDSTypeBase(typsrc), TDSTypeBase(typdst), addr, nam, DMScript.GetStateMachineByHandle(sm), useproc, compared);
  {$ELSE}
  DMScript.LoadStreamTypeBase(TStream(PtrInt(fs)), TDSTypeBase(typsrc), TDSTypeBase(typdst), addr, nam, TXStateMachine(PtrInt(sm)), useproc, compared);
  {$ENDIF}{$ELSE}
  DMScript.LoadStreamTypeBase(TStream(PtrInt(fs)), TDSTypeBase(typsrc), TDSTypeBase(typdst), addr, nam, TXStateMachine(PtrInt(sm)), useproc, compared);
  {$ENDIF}
end;
{ @end $6C55C8 }

{ @routine $6C55F8 DScriptSeekStreamTypeBase }
procedure DScriptSeekStreamTypeBase(const fs: Integer; const typ: Pointer; const nam: AnsiString; const sm: Integer; useproc: Boolean); stdcall;
{$IFDEF CPUX86_64}{$IFDEF FPC}
var
  Stream: TStream;
{$ENDIF}{$ENDIF}
begin
  {$IFDEF CPUX86_64}{$IFDEF FPC}
  Stream := TStream(ScriptHandleToObj(TScriptHandle(fs), TStream));
  if (Stream = nil) or (typ = nil) then Exit;
  DMScript.SeekStreamTypeBase(Stream, TDSTypeBase(typ), nam, DMScript.GetStateMachineByHandle(sm), useproc);
  {$ELSE}
  DMScript.SeekStreamTypeBase(TStream(PtrInt(fs)), TDSTypeBase(typ), nam, TXStateMachine(PtrInt(sm)), useproc);
  {$ENDIF}{$ELSE}
  DMScript.SeekStreamTypeBase(TStream(PtrInt(fs)), TDSTypeBase(typ), nam, TXStateMachine(PtrInt(sm)), useproc);
  {$ENDIF}
end;
{ @end $6C55F8 }

{ @routine $6C561C DScriptIsSameTypeBase }
function DScriptIsSameTypeBase(const typ1, typ2: Pointer; const compared: Boolean): Boolean; stdcall;
begin
  Result := DMScript.IsSameTypes(typ1, typ2, compared);
end;
{ @end $6C561C }

{ @routine $6C5638 DScriptAssignDataTypeBase }
procedure DScriptAssignDataTypeBase(const typsrc, typdst, addrsrc, addrdst: Pointer; const compared: Boolean); stdcall;
begin
  DMScript.AssignData(typsrc, typdst, addrsrc, addrdst, compared);
end;
{ @end $6C5638 }

{ @routine $6C565C DScriptSaveClassToFile }
procedure DScriptSaveClassToFile(const filename: AnsiString; const classname: AnsiString); stdcall;
var
  ValueType: TDSTypeClass;
  Parser: TOSWParserEx;
  Node: TOSWParserStruct;
begin
  ValueType := TDSTypeClass(TDSBaseObject(DMScript).GetTypeByName(classname));
  if ValueType = nil then
  begin
    Exit;
  end
  else if (ValueType.TypeKind = dstcClass) then
  begin
    Parser := TOSWParserEx.Create;
    Node := Parser.AddSection(nil, '', '', '');
    DMScript.SaveSerialTypeClassToStruct(ValueType, Node);
    Parser.SaveToFile(filename);
    TObject(Parser).Free;
    Exit;
  end
  else
  begin
    Exit;
  end;
end;
{ @end $6C565C }

{ @routine $6C56C0 DScriptMachineLibrarySaveSerialsToFile }
procedure DScriptMachineLibrarySaveSerialsToFile(const filename: AnsiString); stdcall;
begin
  DMScript.GetMachineLibrary.SaveSerialsToFile(filename);
end;
{ @end $6C56C0 }

{ @routine $6C56DC DScriptMachineLibraryToSerialTypes }
procedure DScriptMachineLibraryToSerialTypes(const clean: Boolean); stdcall;
begin
  DMScript.MachineLibraryToSerialTypes(clean);
end;
{ @end $6C56DC }

{ @routine $6C56F0 DScriptSerializedToSerialTypes }
procedure DScriptSerializedToSerialTypes(const clean: Boolean); stdcall;
begin
  DMScript.SerializedToSerialTypes(clean);
end;
{ @end $6C56F0 }

{ @routine $6C5704 DScriptCleanSerialTypes }
procedure DScriptCleanSerialTypes; stdcall;
begin
  DMScript.CleanSerialTypes;
end;
{ @end $6C5704 }

{ @routine $6C5710 DScriptArgumentsToSerialTypes }
procedure DScriptArgumentsToSerialTypes(const smhnd: Integer); stdcall;
var
  Machine: TXStateMachine;
begin
  Machine := DMScript.GetStateMachineByHandle(smhnd);
  if Machine <> nil then
  begin
    DMScript.ArgumentsToSerialTypes(Machine);
    Exit;
  end
  else
  begin
    Exit;
  end;
end;
{ @end $6C5710 }

{ @routine $6C5738 DScriptSaveSerialToParser }
procedure DScriptSaveSerialToParser(const parserhnd: Integer; clean: Boolean); stdcall;
var
  Node: TOSWParserStruct;
begin
  Node := DMScript.GetParserStructByHandle(parserhnd);
  if Node <> nil then
    DMScript.SaveSerialToParser(Node, clean);
end;
{ @end $6C5738 }

{ @routine $6C5764 DScriptLoadSerialFromParser }
procedure DScriptLoadSerialFromParser(const parserhnd: Integer; clean: Boolean); stdcall;
var
  Node: TOSWParserStruct;
begin
  Node := DMScript.GetParserStructByHandle(parserhnd);
  if Node <> nil then
    DMScript.LoadSerialFromParser(Node, clean);
end;
{ @end $6C5764 }

{ @routine $6C5790 DScriptSizeOfSerialTypes }
function DScriptSizeOfSerialTypes: Integer; stdcall;
var
  Index: Integer;
begin
  Result := 0;
  if DMScript.FTypeBaseByTypeName <> nil then
    for Index := 0 to DMScript.FTypeBaseByTypeName.GetTypeCount - 1 do
      Result := (Result + DMScript.GetSerialTypesByIndex(Index).GetSize);
end;
{ @end $6C5790 }

// @unit-initialization $6C57FC
// @unit-finalization $6C57CC
initialization
finalization
end.
