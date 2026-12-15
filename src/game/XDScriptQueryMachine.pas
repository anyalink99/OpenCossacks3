unit XDScriptQueryMachine;

// Registration strings preserve the spelling and parameter names exposed to game scripts.
interface

uses dsUnit, XDMScript, XQueryMachine, OSWSerializer;

function RegisterUnit(ScriptUnit: TDSUnit): Boolean; // @addr $6E0900

procedure DScriptQueryMachineSaveRuntimeToParserFile(const filename: AnsiString; states, variables, queries, custom, quest: Boolean); stdcall; // @addr $6E5DBC
procedure DScriptQueryMachineLoadRuntimeFromParserFile(const filename: AnsiString; states, variables, queries, custom, quest: Boolean); stdcall; // @addr $6E5DE8
procedure DScriptQueryMachineDestroy; stdcall; // @addr $6E5E14
procedure DScriptQueryMachineSaveToParserFile(const filename: AnsiString); stdcall; // @addr $6E5E20
procedure DScriptQueryMachineLoadFromParserFile(const filename: AnsiString); stdcall; // @addr $6E5E3C
procedure DScriptQueryMachineCustomSaveToParserFile(const filename: AnsiString); stdcall; // @addr $6E5E58
procedure DScriptQueryMachineCustomLoadFromParserFile(const filename: AnsiString); stdcall; // @addr $6E5E74
function DScriptQueryMachineCustomQueryLast: Integer; stdcall; // @addr $6E5E90
function DScriptQueryMachineCustomQueryGet(const id: AnsiString): Integer; stdcall; // @addr $6E5EA0
procedure DScriptQueryMachineCustomQueryDelete(const id: AnsiString); stdcall; // @addr $6E5EBC
procedure DScriptQueryMachineCustomQueryDeleteLast; stdcall; // @addr $6E5ED8
function DScriptQueryMachineCustomQueryCreate(const id: AnsiString): Integer; stdcall; // @addr $6E5EE8
procedure DScriptQueryMachineCustomQueriesClear; stdcall; // @addr $6E5F04
function DScriptQueryMachineCustomQueriesCount: Integer; stdcall; // @addr $6E5F14
function DScriptQueryMachineGetStateMachineHandle: Integer; stdcall; // @addr $6E5F24
procedure DScriptQueryMachineExecuteState(const state: AnsiString; const exechandle: Integer; const execevent: AnsiString); stdcall; // @addr $6E5F34
function DScriptQueryMachineIsResultHandle(const handle: Integer): Boolean; stdcall; // @addr $6E5FC0
function DScriptQueryMachineIsQueryHandle(const handle: Integer): Boolean; stdcall; // @addr $6E5FDC
function DScriptQueryMachineIsExecutedEvent: Boolean; stdcall; // @addr $6E5FF8
function DScriptQueryMachineGetExecutedHandle: Integer; stdcall; // @addr $6E600C
function DScriptQueryMachineGetExecutedEvent: AnsiString; stdcall; // @addr $6E6020 @ida "void __stdcall $name(char **a_Result);"
function DScriptQueryMachineGetOnInitial: AnsiString; stdcall; // @addr $6E604C @ida "void __stdcall $name(char **a_Result);"
procedure DScriptQueryMachineSetOnInitial(const val: AnsiString); stdcall; // @addr $6E6068
function DScriptQueryMachineGetOnAfterLoad: AnsiString; stdcall; // @addr $6E6084 @ida "void __stdcall $name(char **a_Result);"
procedure DScriptQueryMachineSetOnAfterLoad(const val: AnsiString); stdcall; // @addr $6E60A0
function DScriptQueryMachineGetOnBeforeSave: AnsiString; stdcall; // @addr $6E60BC @ida "void __stdcall $name(char **a_Result);"
procedure DScriptQueryMachineSetOnBeforeSave(const val: AnsiString); stdcall; // @addr $6E60D8
function DScriptQueryMachineGetCustomOnInitial: AnsiString; stdcall; // @addr $6E60F4 @ida "void __stdcall $name(char **a_Result);"
procedure DScriptQueryMachineSetCustomOnInitial(const val: AnsiString); stdcall; // @addr $6E6110
function DScriptQueryMachineGetCustomOnAfterLoad: AnsiString; stdcall; // @addr $6E612C @ida "void __stdcall $name(char **a_Result);"
procedure DScriptQueryMachineSetCustomOnAfterLoad(const val: AnsiString); stdcall; // @addr $6E6148
function DScriptQueryMachineGetCustomOnBeforeSave: AnsiString; stdcall; // @addr $6E6164 @ida "void __stdcall $name(char **a_Result);"
procedure DScriptQueryMachineSetCustomOnBeforeSave(const val: AnsiString); stdcall; // @addr $6E6180
function DScriptQueryMachineGetQueriesHandle: Integer; stdcall; // @addr $6E619C
function DScriptQueryMachineGetCustomQueriesHandle: Integer; stdcall; // @addr $6E61AC
function DScriptQueryMachineQueriesAdd(const querieshandle: Integer): Integer; stdcall; // @addr $6E61BC
procedure DScriptQueryMachineQueriesDelete(const querieshandle, index: Integer); stdcall; // @addr $6E61E4
function DScriptQueryMachineQueriesInsert(const querieshandle, index: Integer): Integer; stdcall; // @addr $6E6204
function DScriptQueryMachineQueriesRemove(const querieshandle, queryhandle: Integer): Integer; stdcall; // @addr $6E6230
function DScriptQueryMachineQueriesCount(const querieshandle: Integer): Integer; stdcall; // @addr $6E626C
procedure DScriptQueryMachineQueriesClear(const querieshandle: Integer); stdcall; // @addr $6E6290
function DScriptQueryMachineQueriesIndexOfByHandle(const querieshandle, queryhandle: Integer): Integer; stdcall; // @addr $6E62B0
function DScriptQueryMachineQueriesIndexOfByID(const querieshandle: Integer; const cid: AnsiString): Integer; stdcall; // @addr $6E62EC
function DScriptQueryMachineQueriesGetByIndex(const querieshandle, index: Integer): Integer; stdcall; // @addr $6E6314
function DScriptQueryMachineQueriesGetByID(const querieshandle: Integer; const cid: AnsiString): Integer; stdcall; // @addr $6E6340
function DScriptQueryMachineQueriesGetOrAddByID(const querieshandle: Integer; const cid: AnsiString): Integer; stdcall; // @addr $6E636C
function DScriptQueryMachineQueryGetQueries(const queryhandle: Integer): Integer; stdcall; // @addr $6E6398
procedure DScriptQueryMachineQueryAssign(const queryhandle, sourcequeryhandle: Integer); stdcall; // @addr $6E63B8
procedure DScriptQueryMachineQueryExecuteState(const queryhandle: Integer; const state: AnsiString; const execevent: AnsiString); stdcall; // @addr $6E63F0
procedure DScriptQueryMachineQueryDoCreateExecute(const queryhandle: Integer); stdcall; // @addr $6E642C
procedure DScriptQueryMachineQueryDoParserExecute(const queryhandle: Integer); stdcall; // @addr $6E644C
procedure DScriptQueryMachineQueryDoCloseExecute(const queryhandle: Integer); stdcall; // @addr $6E646C
procedure DScriptQueryMachineQueryDoProgressExecute(const queryhandle: Integer); stdcall; // @addr $6E648C
function DScriptQueryMachineQueryGetResults(const queryhandle: Integer): Integer; stdcall; // @addr $6E64AC
function DScriptQueryMachineQueryGetID(const queryhandle: Integer): AnsiString; stdcall; // @addr $6E64CC @ida "void __stdcall $name(char **a_Result, int a_queryhandle);"
procedure DScriptQueryMachineQuerySetID(const queryhandle: Integer; const cid: AnsiString); stdcall; // @addr $6E6500
function DScriptQueryMachineQueryGetTable(const queryhandle: Integer): AnsiString; stdcall; // @addr $6E6528 @ida "void __stdcall $name(char **a_Result, int a_queryhandle);"
procedure DScriptQueryMachineQuerySetTable(const queryhandle: Integer; const table: AnsiString); stdcall; // @addr $6E655C
function DScriptQueryMachineQueryGetKey(const queryhandle: Integer): AnsiString; stdcall; // @addr $6E6584 @ida "void __stdcall $name(char **a_Result, int a_queryhandle);"
function DScriptQueryMachineQueryGetKeyValue(const queryhandle: Integer): AnsiString; stdcall; // @addr $6E65B8 @ida "void __stdcall $name(char **a_Result, int a_queryhandle);"
procedure DScriptQueryMachineQuerySetKey(const queryhandle: Integer; const key: AnsiString); stdcall; // @addr $6E65EC
function DScriptQueryMachineQueryGetClear(const queryhandle: Integer): Boolean; stdcall; // @addr $6E6614
procedure DScriptQueryMachineQuerySetClear(const queryhandle: Integer; const clear: Boolean); stdcall; // @addr $6E6634
function DScriptQueryMachineQueryGetHistory(const queryhandle: Integer): Boolean; stdcall; // @addr $6E6654
procedure DScriptQueryMachineQuerySetHistory(const queryhandle: Integer; const history: Boolean); stdcall; // @addr $6E6674
function DScriptQueryMachineQueryGetIcon(const queryhandle: Integer): AnsiString; stdcall; // @addr $6E6694 @ida "void __stdcall $name(char **a_Result, int a_queryhandle);"
procedure DScriptQueryMachineQuerySetIcon(const queryhandle: Integer; const icon: AnsiString); stdcall; // @addr $6E66C8
function DScriptQueryMachineQueryGetStyle(const queryhandle: Integer): AnsiString; stdcall; // @addr $6E66F0 @ida "void __stdcall $name(char **a_Result, int a_queryhandle);"
procedure DScriptQueryMachineQuerySetStyle(const queryhandle: Integer; const style: AnsiString); stdcall; // @addr $6E6724
function DScriptQueryMachineQueryGetCaption(const queryhandle: Integer): AnsiString; stdcall; // @addr $6E674C @ida "void __stdcall $name(char **a_Result, int a_queryhandle);"
function DScriptQueryMachineQueryGetCaptionValue(const queryhandle: Integer): AnsiString; stdcall; // @addr $6E6780 @ida "void __stdcall $name(char **a_Result, int a_queryhandle);"
procedure DScriptQueryMachineQuerySetCaption(const queryhandle: Integer; const caption: AnsiString); stdcall; // @addr $6E67B4
function DScriptQueryMachineQueryGetBackgroundImage(const queryhandle: Integer): AnsiString; stdcall; // @addr $6E67DC @ida "void __stdcall $name(char **a_Result, int a_queryhandle);"
procedure DScriptQueryMachineQuerySetBackgroundImage(const queryhandle: Integer; const backgroundimage: AnsiString); stdcall; // @addr $6E6810
function DScriptQueryMachineQueryGetPriority(const queryhandle: Integer): Integer; stdcall; // @addr $6E6838
procedure DScriptQueryMachineQuerySetPriority(const queryhandle: Integer; const priority: Integer); stdcall; // @addr $6E6858
function DScriptQueryMachineQueryGetOnCreate(const queryhandle: Integer): AnsiString; stdcall; // @addr $6E6878 @ida "void __stdcall $name(char **a_Result, int a_queryhandle);"
procedure DScriptQueryMachineQuerySetOnCreate(const queryhandle: Integer; const oncreate: AnsiString); stdcall; // @addr $6E68AC
function DScriptQueryMachineQueryGetOnParser(const queryhandle: Integer): AnsiString; stdcall; // @addr $6E68D4 @ida "void __stdcall $name(char **a_Result, int a_queryhandle);"
procedure DScriptQueryMachineQuerySetOnParser(const queryhandle: Integer; const onparser: AnsiString); stdcall; // @addr $6E6908
function DScriptQueryMachineQueryGetOnClose(const queryhandle: Integer): AnsiString; stdcall; // @addr $6E6930 @ida "void __stdcall $name(char **a_Result, int a_queryhandle);"
procedure DScriptQueryMachineQuerySetOnClose(const queryhandle: Integer; const onclose: AnsiString); stdcall; // @addr $6E6964
function DScriptQueryMachineQueryGetOnProgress(const queryhandle: Integer): AnsiString; stdcall; // @addr $6E698C @ida "void __stdcall $name(char **a_Result, int a_queryhandle);"
procedure DScriptQueryMachineQuerySetOnProgress(const queryhandle: Integer; const onprogress: AnsiString); stdcall; // @addr $6E69C0
function DScriptQueryMachineQueryGetEnable(const queryhandle: Integer): Boolean; stdcall; // @addr $6E69E8
procedure DScriptQueryMachineQuerySetEnable(const queryhandle: Integer; const enable: Boolean); stdcall; // @addr $6E6A08
function DScriptQueryMachineQueryGetVisible(const queryhandle: Integer): Boolean; stdcall; // @addr $6E6A28
procedure DScriptQueryMachineQuerySetVisible(const queryhandle: Integer; const visible: Boolean); stdcall; // @addr $6E6A48
function DScriptQueryMachineQueryGetUnique(const queryhandle: Integer): Boolean; stdcall; // @addr $6E6A68
procedure DScriptQueryMachineQuerySetUnique(const queryhandle: Integer; const unique: Boolean); stdcall; // @addr $6E6A88
function DScriptQueryMachineQueryGetUniqueEnable(const queryhandle: Integer): Boolean; stdcall; // @addr $6E6AA8
procedure DScriptQueryMachineQuerySetUniqueEnable(const queryhandle: Integer; const uniqueenable: Boolean); stdcall; // @addr $6E6AC8
function DScriptQueryMachineQueryGetCustomParserHandle(const queryhandle: Integer): Integer; stdcall; // @addr $6E6AE8
function DScriptQueryMachineResultsGetQuery(const resultshandle: Integer): Integer; stdcall; // @addr $6E6B08
procedure DScriptQueryMachineResultsAssign(const resultshandle, sourceresultshandle: Integer); stdcall; // @addr $6E6B28
function DScriptQueryMachineResultsAdd(const resultshandle: Integer): Integer; stdcall; // @addr $6E6B60
procedure DScriptQueryMachineResultsDelete(const resultshandle, index: Integer); stdcall; // @addr $6E6B88
function DScriptQueryMachineResultsInsert(const resultshandle, index: Integer): Integer; stdcall; // @addr $6E6BA8
function DScriptQueryMachineResultsRemove(const resultshandle, resulthandle: Integer): Integer; stdcall; // @addr $6E6BD4
function DScriptQueryMachineResultsCount(const resultshandle: Integer): Integer; stdcall; // @addr $6E6C10
procedure DScriptQueryMachineResultsClear(const resultshandle: Integer); stdcall; // @addr $6E6C34
function DScriptQueryMachineResultsIndexOfByHandle(const resultshandle, resulthandle: Integer): Integer; stdcall; // @addr $6E6C54
function DScriptQueryMachineResultsIndexOfByID(const resultshandle: Integer; const cid: AnsiString): Integer; stdcall; // @addr $6E6C90
function DScriptQueryMachineResultsGetByIndex(const resultshandle, index: Integer): Integer; stdcall; // @addr $6E6CB8
function DScriptQueryMachineResultsGetByID(const resultshandle: Integer; const cid: AnsiString): Integer; stdcall; // @addr $6E6CE4
function DScriptQueryMachineResultsGetOrAddByID(const resultshandle: Integer; const cid: AnsiString): Integer; stdcall; // @addr $6E6D10
function DScriptQueryMachineResultGetResults(const resulthandle: Integer): Integer; stdcall; // @addr $6E6D3C
function DScriptQueryMachineResultGetQuery(const resulthandle: Integer): Integer; stdcall; // @addr $6E6D5C
procedure DScriptQueryMachineResultAssign(const resulthandle, sourceresulthandle: Integer); stdcall; // @addr $6E6D84
procedure DScriptQueryMachineResultExecuteState(const resulthandle: Integer; const state: AnsiString; const execevent: AnsiString); stdcall; // @addr $6E6DBC
procedure DScriptQueryMachineResultDoParserExecute(const resulthandle: Integer); stdcall; // @addr $6E6DF8
procedure DScriptQueryMachineResultDoCreateExecute(const resulthandle: Integer); stdcall; // @addr $6E6E18
procedure DScriptQueryMachineResultDoSelectExecute(const resulthandle: Integer); stdcall; // @addr $6E6E38
procedure DScriptQueryMachineResultDoTargetCollideExecute(const resulthandle: Integer); stdcall; // @addr $6E6E58
procedure DScriptQueryMachineResultDoTargetUncollideExecute(const resulthandle: Integer); stdcall; // @addr $6E6E78
function DScriptQueryMachineResultGetID(const resulthandle: Integer): AnsiString; stdcall; // @addr $6E6E98 @ida "void __stdcall $name(char **a_Result, int a_resulthandle);"
procedure DScriptQueryMachineResultSetID(const resulthandle: Integer; const cid: AnsiString); stdcall; // @addr $6E6ECC
function DScriptQueryMachineResultGetTable(const resulthandle: Integer): AnsiString; stdcall; // @addr $6E6EF4 @ida "void __stdcall $name(char **a_Result, int a_resulthandle);"
procedure DScriptQueryMachineResultSetTable(const resulthandle: Integer; const table: AnsiString); stdcall; // @addr $6E6F28
function DScriptQueryMachineResultGetKey(const resulthandle: Integer): AnsiString; stdcall; // @addr $6E6F50 @ida "void __stdcall $name(char **a_Result, int a_resulthandle);"
function DScriptQueryMachineResultGetKeyValue(const resulthandle: Integer): AnsiString; stdcall; // @addr $6E6F84 @ida "void __stdcall $name(char **a_Result, int a_resulthandle);"
procedure DScriptQueryMachineResultSetKey(const resulthandle: Integer; const key: AnsiString); stdcall; // @addr $6E6FB8
function DScriptQueryMachineResultGetEnable(const resulthandle: Integer): Boolean; stdcall; // @addr $6E6FE0
procedure DScriptQueryMachineResultSetEnable(const resulthandle: Integer; const enable: Boolean); stdcall; // @addr $6E7000
function DScriptQueryMachineResultGetVisible(const resulthandle: Integer): Boolean; stdcall; // @addr $6E7020
procedure DScriptQueryMachineResultSetVisible(const resulthandle: Integer; const visible: Boolean); stdcall; // @addr $6E7040
function DScriptQueryMachineResultGetNextQuery(const resulthandle: Integer): AnsiString; stdcall; // @addr $6E7060 @ida "void __stdcall $name(char **a_Result, int a_resulthandle);"
procedure DScriptQueryMachineResultSetNextQuery(const resulthandle: Integer; const nextQuery: AnsiString); stdcall; // @addr $6E7094
function DScriptQueryMachineResultGetIcon(const resulthandle: Integer): AnsiString; stdcall; // @addr $6E70BC @ida "void __stdcall $name(char **a_Result, int a_resulthandle);"
procedure DScriptQueryMachineResultSetIcon(const resulthandle: Integer; const icon: AnsiString); stdcall; // @addr $6E70F0
function DScriptQueryMachineResultGetStyle(const resulthandle: Integer): AnsiString; stdcall; // @addr $6E7118 @ida "void __stdcall $name(char **a_Result, int a_resulthandle);"
procedure DScriptQueryMachineResultSetStyle(const resulthandle: Integer; const style: AnsiString); stdcall; // @addr $6E714C
function DScriptQueryMachineResultGetOnParser(const resulthandle: Integer): AnsiString; stdcall; // @addr $6E7174 @ida "void __stdcall $name(char **a_Result, int a_resulthandle);"
procedure DScriptQueryMachineResultSetOnParser(const resulthandle: Integer; const onparser: AnsiString); stdcall; // @addr $6E71A8
function DScriptQueryMachineResultGetOnCreate(const resulthandle: Integer): AnsiString; stdcall; // @addr $6E71D0 @ida "void __stdcall $name(char **a_Result, int a_resulthandle);"
procedure DScriptQueryMachineResultSetOnCreate(const resulthandle: Integer; const oncreate: AnsiString); stdcall; // @addr $6E7204
function DScriptQueryMachineResultGetOnSelect(const resulthandle: Integer): AnsiString; stdcall; // @addr $6E722C @ida "void __stdcall $name(char **a_Result, int a_resulthandle);"
procedure DScriptQueryMachineResultSetOnSelect(const resulthandle: Integer; const onselect: AnsiString); stdcall; // @addr $6E7260
function DScriptQueryMachineResultGetTagInteger(const resulthandle: Integer): Integer; stdcall; // @addr $6E7288
procedure DScriptQueryMachineResultSetTagInteger(const resulthandle: Integer; const taginteger: Integer); stdcall; // @addr $6E72A8
function DScriptQueryMachineResultGetTagString(const resulthandle: Integer): AnsiString; stdcall; // @addr $6E72C8 @ida "void __stdcall $name(char **a_Result, int a_resulthandle);"
procedure DScriptQueryMachineResultSetTagString(const resulthandle: Integer; const tagstring: AnsiString); stdcall; // @addr $6E72FC
function DScriptQueryMachineResultGetTagFloat(const resulthandle: Integer): Single; stdcall; // @addr $6E7324
procedure DScriptQueryMachineResultSetTagFloat(const resulthandle: Integer; const tagfloat: Single); stdcall; // @addr $6E7350
function DScriptQueryMachineResultGetTargetObject(const resulthandle: Integer): AnsiString; stdcall; // @addr $6E7370 @ida "void __stdcall $name(char **a_Result, int a_resulthandle);"
procedure DScriptQueryMachineResultSetTargetObject(const resulthandle: Integer; const targetobject: AnsiString); stdcall; // @addr $6E73A4
function DScriptQueryMachineResultGetTargetUniqID(const resulthandle: Integer): Integer; stdcall; // @addr $6E73CC
procedure DScriptQueryMachineResultSetTargetUniqID(const resulthandle: Integer; const targetuniqid: Integer); stdcall; // @addr $6E73EC
function DScriptQueryMachineResultGetTargetPlayerName(const resulthandle: Integer): AnsiString; stdcall; // @addr $6E740C @ida "void __stdcall $name(char **a_Result, int a_resulthandle);"
procedure DScriptQueryMachineResultSetTargetPlayerName(const resulthandle: Integer; const targetplayername: AnsiString); stdcall; // @addr $6E7440
function DScriptQueryMachineResultGetTargetCustomName(const resulthandle: Integer): AnsiString; stdcall; // @addr $6E7468 @ida "void __stdcall $name(char **a_Result, int a_resulthandle);"
procedure DScriptQueryMachineResultSetTargetCustomName(const resulthandle: Integer; const targetcustomname: AnsiString); stdcall; // @addr $6E749C
function DScriptQueryMachineResultGetTargetQueryID(const resulthandle: Integer): AnsiString; stdcall; // @addr $6E74C4 @ida "void __stdcall $name(char **a_Result, int a_resulthandle);"
procedure DScriptQueryMachineResultSetTargetQueryID(const resulthandle: Integer; const targetqueryid: AnsiString); stdcall; // @addr $6E74F8
function DScriptQueryMachineResultGetTargetMarkerID(const resulthandle: Integer): Integer; stdcall; // @addr $6E7520
procedure DScriptQueryMachineResultSetTargetMarkerID(const resulthandle: Integer; const targetmarkerid: Integer); stdcall; // @addr $6E7540
function DScriptQueryMachineResultGetTargetDoCollide(const resulthandle: Integer): Boolean; stdcall; // @addr $6E7560
procedure DScriptQueryMachineResultSetTargetDoCollide(const resulthandle: Integer; const targetdocollide: Boolean); stdcall; // @addr $6E7580
function DScriptQueryMachineResultGetTargetDoUncollide(const resulthandle: Integer): Boolean; stdcall; // @addr $6E75A0
procedure DScriptQueryMachineResultSetTargetDoUncollide(const resulthandle: Integer; const targetdouncollide: Boolean); stdcall; // @addr $6E75C0
function DScriptQueryMachineResultGetTargetOnCollide(const resulthandle: Integer): AnsiString; stdcall; // @addr $6E75E0 @ida "void __stdcall $name(char **a_Result, int a_resulthandle);"
procedure DScriptQueryMachineResultSetTargetOnCollide(const resulthandle: Integer; const targetoncollide: AnsiString); stdcall; // @addr $6E7614
function DScriptQueryMachineResultGetTargetOnUncollide(const resulthandle: Integer): AnsiString; stdcall; // @addr $6E763C @ida "void __stdcall $name(char **a_Result, int a_resulthandle);"
procedure DScriptQueryMachineResultSetTargetOnUncollide(const resulthandle: Integer; const targetonuncollide: AnsiString); stdcall; // @addr $6E7670
function DScriptQueryMachineResultGetDisableQueryID(const resulthandle: Integer): AnsiString; stdcall; // @addr $6E7698 @ida "void __stdcall $name(char **a_Result, int a_resulthandle);"
procedure DScriptQueryMachineResultSetDisableQueryID(const resulthandle: Integer; const val: AnsiString); stdcall; // @addr $6E76CC
function DScriptQueryMachineResultGetDisableResultID(const resulthandle: Integer): AnsiString; stdcall; // @addr $6E76F4 @ida "void __stdcall $name(char **a_Result, int a_resulthandle);"
procedure DScriptQueryMachineResultSetDisableResultID(const resulthandle: Integer; const val: AnsiString); stdcall; // @addr $6E7728
function DScriptQueryMachineResultGetNextResultID(const resulthandle: Integer): AnsiString; stdcall; // @addr $6E7750 @ida "void __stdcall $name(char **a_Result, int a_resulthandle);"
procedure DScriptQueryMachineResultSetNextResultID(const resulthandle: Integer; const val: AnsiString); stdcall; // @addr $6E7784
function DScriptQueryMachineResultGetCustomParserHandle(const resulthandle: Integer): Integer; stdcall; // @addr $6E77AC
procedure DScriptQueryMachineQuestSaveToParserFile(const filename: AnsiString); stdcall; // @addr $6E77CC
procedure DScriptQueryMachineQuestLoadFromParserFile(const filename: AnsiString); stdcall; // @addr $6E77E8
function DScriptQueryMachineQuestQueryLast: Integer; stdcall; // @addr $6E7804
function DScriptQueryMachineQuestQueryGet(const id: AnsiString): Integer; stdcall; // @addr $6E7814
procedure DScriptQueryMachineQuestQueryDelete(const id: AnsiString); stdcall; // @addr $6E7830
procedure DScriptQueryMachineQuestQueryDeleteLast; stdcall; // @addr $6E784C
function DScriptQueryMachineQuestQueryCreate(const id: AnsiString): Integer; stdcall; // @addr $6E785C
function DScriptQueryMachineQuestQueryAddNew(const id: AnsiString): Integer; stdcall; // @addr $6E7878
procedure DScriptQueryMachineQuestQueriesClear; stdcall; // @addr $6E7894
function DScriptQueryMachineQuestQueriesCount: Integer; stdcall; // @addr $6E78A4
function DScriptQueryMachineGetQuestOnInitial: AnsiString; stdcall; // @addr $6E78B4 @ida "void __stdcall $name(char **a_Result);"
procedure DScriptQueryMachineSetQuestOnInitial(const val: AnsiString); stdcall; // @addr $6E78D0
function DScriptQueryMachineGetQuestOnAfterLoad: AnsiString; stdcall; // @addr $6E78EC @ida "void __stdcall $name(char **a_Result);"
procedure DScriptQueryMachineSetQuestOnAfterLoad(const val: AnsiString); stdcall; // @addr $6E7908
function DScriptQueryMachineGetQuestOnBeforeSave: AnsiString; stdcall; // @addr $6E7924 @ida "void __stdcall $name(char **a_Result);"
procedure DScriptQueryMachineSetQuestOnBeforeSave(const val: AnsiString); stdcall; // @addr $6E7940
function DScriptQueryMachineGetQuestQueriesHandle: Integer; stdcall; // @addr $6E795C
function DScriptQueryMachineGetQuestOnProgress: AnsiString; stdcall; // @addr $6E796C @ida "void __stdcall $name(char **a_Result);"
procedure DScriptQueryMachineSetQuestOnProgress(const val: AnsiString); stdcall; // @addr $6E7988
function DScriptQueryMachineGetQuestProgressInterval: Integer; stdcall; // @addr $6E79A4
procedure DScriptQueryMachineSetQuestProgressInterval(const val: Integer); stdcall; // @addr $6E79B4
function DScriptQueryMachineGetQuestOnAfterBattle: AnsiString; stdcall; // @addr $6E79CC @ida "void __stdcall $name(char **a_Result);"
procedure DScriptQueryMachineSetQuestOnAfterBattle(const val: AnsiString); stdcall; // @addr $6E79EC
function DScriptQueryMachineGetQuestOnBeforeBattle: AnsiString; stdcall; // @addr $6E7A0C @ida "void __stdcall $name(char **a_Result);"
procedure DScriptQueryMachineSetQuestOnBeforeBattle(const val: AnsiString); stdcall; // @addr $6E7A2C
function DScriptQueryMachineGetQuestOnChangeArmy: AnsiString; stdcall; // @addr $6E7A4C @ida "void __stdcall $name(char **a_Result);"
procedure DScriptQueryMachineSetQuestOnChangeArmy(const val: AnsiString); stdcall; // @addr $6E7A6C
function DScriptQueryMachineGetQuestOnChangeInventory: AnsiString; stdcall; // @addr $6E7A8C @ida "void __stdcall $name(char **a_Result);"
procedure DScriptQueryMachineSetQuestOnChangeInventory(const val: AnsiString); stdcall; // @addr $6E7AAC
function DScriptQueryMachineGetQuestOnCollideObject: AnsiString; stdcall; // @addr $6E7ACC @ida "void __stdcall $name(char **a_Result);"
procedure DScriptQueryMachineSetQuestOnCollideObject(const val: AnsiString); stdcall; // @addr $6E7AEC
function DScriptQueryMachineGetQuestOnUncollideObject: AnsiString; stdcall; // @addr $6E7B0C @ida "void __stdcall $name(char **a_Result);"
procedure DScriptQueryMachineSetQuestOnUncollideObject(const val: AnsiString); stdcall; // @addr $6E7B2C
procedure DScriptQueryMachineExecuteQuestOnAfterBattle; stdcall; // @addr $6E7B4C
procedure DScriptQueryMachineExecuteQuestOnBeforeBattle; stdcall; // @addr $6E7B88
procedure DScriptQueryMachineExecuteQuestOnChangeArmy; stdcall; // @addr $6E7BC4
procedure DScriptQueryMachineExecuteQuestOnChangeInventory; stdcall; // @addr $6E7C00
procedure DScriptQueryMachineExecuteQuestOnCollideObject; stdcall; // @addr $6E7C3C
procedure DScriptQueryMachineExecuteQuestOnUncollideObject; stdcall; // @addr $6E7C78

implementation

{$IFDEF CPUX86_64}
{$IFDEF FPC}
uses XScriptHandleTable;
{$ENDIF}
{$ENDIF}

function QueryObjToScriptHandle(Obj: TObject): Integer; {$IFDEF FPC}inline;{$ENDIF}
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
procedure UnregisterQueryResultObj(R: TXResult);
begin
  if R = nil then Exit;
  ScriptUnregisterObj(R.FCustomParser);
  ScriptUnregisterObj(R);
end;

procedure UnregisterQueryResultsTree(Rs: TXResults);
var
  I: Integer;
begin
  if Rs = nil then Exit;
  for I := Rs.Count - 1 downto 0 do
    UnregisterQueryResultObj(Rs.Get(I));
  ScriptUnregisterObj(Rs);
end;

procedure UnregisterQueryObj(Q: TXQuery);
begin
  if Q = nil then Exit;
  UnregisterQueryResultsTree(Q.FResults);
  ScriptUnregisterObj(Q.FCustomParser);
  ScriptUnregisterObj(Q);
end;

procedure UnregisterQueriesTree(Qs: TXQueries);
var
  I: Integer;
begin
  if Qs = nil then Exit;
  for I := Qs.Count - 1 downto 0 do
    UnregisterQueryObj(Qs.Get(I));
  ScriptUnregisterObj(Qs);
end;
{$ENDIF}
{$ENDIF}

{ @routine $6E0900 RegisterUnit }
function RegisterUnit(ScriptUnit: TDSUnit): Boolean;
begin
  Result := False;
  ScriptUnit.CreateFunction('procedure QueryMachineSaveRuntimeToParserFile(const filename : String; states, variables, queries, custom, quest : Boolean)', @DScriptQueryMachineSaveRuntimeToParserFile);
  ScriptUnit.CreateFunction('procedure QueryMachineLoadRuntimeFromParserFile(const filename : String; states, variables, queries, custom, quest : Boolean)', @DScriptQueryMachineLoadRuntimeFromParserFile);
  ScriptUnit.CreateFunction('procedure QueryMachineDestroy', @DScriptQueryMachineDestroy);
  ScriptUnit.CreateFunction('procedure QueryMachineSaveToParserFile(const filename : String)', @DScriptQueryMachineSaveToParserFile);
  ScriptUnit.CreateFunction('procedure QueryMachineLoadFromParserFile(const filename : String)', @DScriptQueryMachineLoadFromParserFile);
  ScriptUnit.CreateFunction('procedure QueryMachineCustomSaveToParserFile(const filename : String)', @DScriptQueryMachineCustomSaveToParserFile);
  ScriptUnit.CreateFunction('procedure QueryMachineCustomLoadFromParserFile(const filename : String)', @DScriptQueryMachineCustomLoadFromParserFile);
  ScriptUnit.CreateFunction(' function QueryMachineCustomQueryLast : Integer', @DScriptQueryMachineCustomQueryLast);
  ScriptUnit.CreateFunction(' function QueryMachineCustomQueryGet(const id : String) : Integer', @DScriptQueryMachineCustomQueryGet);
  ScriptUnit.CreateFunction('procedure QueryMachineCustomQueryDelete(const id : String)', @DScriptQueryMachineCustomQueryDelete);
  ScriptUnit.CreateFunction('procedure QueryMachineCustomQueryDeleteLast', @DScriptQueryMachineCustomQueryDeleteLast);
  ScriptUnit.CreateFunction(' function QueryMachineCustomQueryCreate(const id : String) : Integer', @DScriptQueryMachineCustomQueryCreate);
  ScriptUnit.CreateFunction('procedure QueryMachineCustomQueriesClear', @DScriptQueryMachineCustomQueriesClear);
  ScriptUnit.CreateFunction(' function QueryMachineCustomQueriesCount : Integer', @DScriptQueryMachineCustomQueriesCount);
  ScriptUnit.CreateFunction(' function QueryMachineGetStateMachineHandle : Integer', @DScriptQueryMachineGetStateMachineHandle);
  ScriptUnit.CreateFunction('procedure QueryMachineExecuteState(const state : String; const exechandle : Integer; const execevent : String)', @DScriptQueryMachineExecuteState);
  ScriptUnit.CreateFunction(' function QueryMachineIsResultHandle(const handle : Integer) : Boolean', @DScriptQueryMachineIsResultHandle);
  ScriptUnit.CreateFunction(' function QueryMachineIsQueryHandle(const handle : Integer) : Boolean', @DScriptQueryMachineIsQueryHandle);
  ScriptUnit.CreateFunction(' function QueryMachineIsExecutedEvent : Boolean', @DScriptQueryMachineIsExecutedEvent);
  ScriptUnit.CreateFunction(' function QueryMachineGetExecutedHandle : Integer', @DScriptQueryMachineGetExecutedHandle);
  ScriptUnit.CreateFunction(' function QueryMachineGetExecutedEvent : String', @DScriptQueryMachineGetExecutedEvent);
  ScriptUnit.CreateFunction(' function QueryMachineGetOnInitial : String', @DScriptQueryMachineGetOnInitial);
  ScriptUnit.CreateFunction('procedure QueryMachineSetOnInitial(const val : String)', @DScriptQueryMachineSetOnInitial);
  ScriptUnit.CreateFunction(' function QueryMachineGetOnAfterLoad : String', @DScriptQueryMachineGetOnAfterLoad);
  ScriptUnit.CreateFunction('procedure QueryMachineSetOnAfterLoad(const val : String)', @DScriptQueryMachineSetOnAfterLoad);
  ScriptUnit.CreateFunction(' function QueryMachineGetOnBeforeSave : String', @DScriptQueryMachineGetOnBeforeSave);
  ScriptUnit.CreateFunction('procedure QueryMachineSetOnBeforeSave(const val : String)', @DScriptQueryMachineSetOnBeforeSave);
  ScriptUnit.CreateFunction(' function QueryMachineGetCustomOnInitial : String', @DScriptQueryMachineGetCustomOnInitial);
  ScriptUnit.CreateFunction('procedure QueryMachineSetCustomOnInitial(const val : String)', @DScriptQueryMachineSetCustomOnInitial);
  ScriptUnit.CreateFunction(' function QueryMachineGetCustomOnAfterLoad : String', @DScriptQueryMachineGetCustomOnAfterLoad);
  ScriptUnit.CreateFunction('procedure QueryMachineSetCustomOnAfterLoad(const val : String)', @DScriptQueryMachineSetCustomOnAfterLoad);
  ScriptUnit.CreateFunction(' function QueryMachineGetCustomOnBeforeSave : String', @DScriptQueryMachineGetCustomOnBeforeSave);
  ScriptUnit.CreateFunction('procedure QueryMachineSetCustomOnBeforeSave(const val : String)', @DScriptQueryMachineSetCustomOnBeforeSave);
  ScriptUnit.CreateFunction(' function QueryMachineGetQueriesHandle : Integer', @DScriptQueryMachineGetQueriesHandle);
  ScriptUnit.CreateFunction(' function QueryMachineGetCustomQueriesHandle : Integer', @DScriptQueryMachineGetCustomQueriesHandle);
  ScriptUnit.CreateFunction(' function QueryMachineQueriesAdd(const querieshandle : Integer) : Integer', @DScriptQueryMachineQueriesAdd);
  ScriptUnit.CreateFunction('procedure QueryMachineQueriesDelete(const querieshandle, index : Integer)', @DScriptQueryMachineQueriesDelete);
  ScriptUnit.CreateFunction(' function QueryMachineQueriesInsert(const querieshandle, index : Integer) : Integer', @DScriptQueryMachineQueriesInsert);
  ScriptUnit.CreateFunction(' function QueryMachineQueriesRemove(const querieshandle, queryhandle : Integer) : Integer', @DScriptQueryMachineQueriesRemove);
  ScriptUnit.CreateFunction(' function QueryMachineQueriesCount(const querieshandle : Integer) : Integer', @DScriptQueryMachineQueriesCount);
  ScriptUnit.CreateFunction('procedure QueryMachineQueriesClear(const querieshandle : Integer)', @DScriptQueryMachineQueriesClear);
  ScriptUnit.CreateFunction(' function QueryMachineQueriesIndexOfByHandle(const querieshandle, queryhandle : Integer) : Integer', @DScriptQueryMachineQueriesIndexOfByHandle);
  ScriptUnit.CreateFunction(' function QueryMachineQueriesIndexOfByID(const querieshandle : Integer; const cid : String) : Integer', @DScriptQueryMachineQueriesIndexOfByID);
  ScriptUnit.CreateFunction(' function QueryMachineQueriesGetByIndex(const querieshandle, index : Integer) : Integer', @DScriptQueryMachineQueriesGetByIndex);
  ScriptUnit.CreateFunction(' function QueryMachineQueriesGetByID(const querieshandle : Integer; const cid : String) : Integer', @DScriptQueryMachineQueriesGetByID);
  ScriptUnit.CreateFunction(' function QueryMachineQueriesGetOrAddByID(const querieshandle : Integer; const cid : String) : Integer', @DScriptQueryMachineQueriesGetOrAddByID);
  ScriptUnit.CreateFunction(' function QueryMachineQueryGetQueries(const queryhandle : Integer) : Integer', @DScriptQueryMachineQueryGetQueries);
  ScriptUnit.CreateFunction('procedure QueryMachineQueryAssign(const queryhandle, sourcequeryhandle : Integer)', @DScriptQueryMachineQueryAssign);
  ScriptUnit.CreateFunction('procedure QueryMachineQueryExecuteState(const queryhandle : Integer; const state : String; const execevent : String)', @DScriptQueryMachineQueryExecuteState);
  ScriptUnit.CreateFunction('procedure QueryMachineQueryDoCreateExecute(const queryhandle : Integer)', @DScriptQueryMachineQueryDoCreateExecute);
  ScriptUnit.CreateFunction('procedure QueryMachineQueryDoParserExecute(const queryhandle : Integer)', @DScriptQueryMachineQueryDoParserExecute);
  ScriptUnit.CreateFunction('procedure QueryMachineQueryDoCloseExecute(const queryhandle : Integer)', @DScriptQueryMachineQueryDoCloseExecute);
  ScriptUnit.CreateFunction('procedure QueryMachineQueryDoProgressExecute(const queryhandle : Integer)', @DScriptQueryMachineQueryDoProgressExecute);
  ScriptUnit.CreateFunction(' function QueryMachineQueryGetResults(const queryhandle : Integer) : Integer', @DScriptQueryMachineQueryGetResults);
  ScriptUnit.CreateFunction(' function QueryMachineQueryGetID(const queryhandle : Integer) : String', @DScriptQueryMachineQueryGetID);
  ScriptUnit.CreateFunction('procedure QueryMachineQuerySetID(const queryhandle : Integer; const cid : String)', @DScriptQueryMachineQuerySetID);
  ScriptUnit.CreateFunction(' function QueryMachineQueryGetTable(const queryhandle : Integer) : String', @DScriptQueryMachineQueryGetTable);
  ScriptUnit.CreateFunction('procedure QueryMachineQuerySetTable(const queryhandle : Integer; const table : String)', @DScriptQueryMachineQuerySetTable);
  ScriptUnit.CreateFunction(' function QueryMachineQueryGetKey(const queryhandle : Integer) : String', @DScriptQueryMachineQueryGetKey);
  ScriptUnit.CreateFunction(' function QueryMachineQueryGetKeyValue(const queryhandle : Integer) : String', @DScriptQueryMachineQueryGetKeyValue);
  ScriptUnit.CreateFunction('procedure QueryMachineQuerySetKey(const queryhandle : Integer; const key : String)', @DScriptQueryMachineQuerySetKey);
  ScriptUnit.CreateFunction(' function QueryMachineQueryGetClear(const queryhandle : Integer) : Boolean)', @DScriptQueryMachineQueryGetClear);
  ScriptUnit.CreateFunction('procedure QueryMachineQuerySetClear(const queryhandle : Integer; const clear : Boolean)', @DScriptQueryMachineQuerySetClear);
  ScriptUnit.CreateFunction(' function QueryMachineQueryGetHistory(const queryhandle : Integer) : Boolean)', @DScriptQueryMachineQueryGetHistory);
  ScriptUnit.CreateFunction('procedure QueryMachineQuerySetHistory(const queryhandle : Integer; const history : Boolean)', @DScriptQueryMachineQuerySetHistory);
  ScriptUnit.CreateFunction(' function QueryMachineQueryGetIcon(const queryhandle : Integer) : String', @DScriptQueryMachineQueryGetIcon);
  ScriptUnit.CreateFunction('procedure QueryMachineQuerySetIcon(const queryhandle : Integer; const icon : String)', @DScriptQueryMachineQuerySetIcon);
  ScriptUnit.CreateFunction(' function QueryMachineQueryGetStyle(const queryhandle : Integer) : String', @DScriptQueryMachineQueryGetStyle);
  ScriptUnit.CreateFunction('procedure QueryMachineQuerySetStyle(const queryhandle : Integer; const style : String)', @DScriptQueryMachineQuerySetStyle);
  ScriptUnit.CreateFunction(' function QueryMachineQueryGetCaption(const queryhandle : Integer) : String', @DScriptQueryMachineQueryGetCaption);
  ScriptUnit.CreateFunction(' function QueryMachineQueryGetCaptionValue(const queryhandle : Integer) : String', @DScriptQueryMachineQueryGetCaptionValue);
  ScriptUnit.CreateFunction('procedure QueryMachineQuerySetCaption(const queryhandle : Integer; const caption : String)', @DScriptQueryMachineQuerySetCaption);
  ScriptUnit.CreateFunction(' function QueryMachineQueryGetBackgroundImage(const queryhandle : Integer) : String', @DScriptQueryMachineQueryGetBackgroundImage);
  ScriptUnit.CreateFunction('procedure QueryMachineQuerySetBackgroundImage(const queryhandle : Integer; const backgroundimage : String)', @DScriptQueryMachineQuerySetBackgroundImage);
  ScriptUnit.CreateFunction(' function QueryMachineQueryGetPriority(const queryhandle : Integer) : Integer', @DScriptQueryMachineQueryGetPriority);
  ScriptUnit.CreateFunction('procedure QueryMachineQuerySetPriority(const queryhandle : Integer; const priority : Integer)', @DScriptQueryMachineQuerySetPriority);
  ScriptUnit.CreateFunction(' function QueryMachineQueryGetOnCreate(const queryhandle : Integer) : String', @DScriptQueryMachineQueryGetOnCreate);
  ScriptUnit.CreateFunction('procedure QueryMachineQuerySetOnCreate(const queryhandle : Integer; const oncreate : String)', @DScriptQueryMachineQuerySetOnCreate);
  ScriptUnit.CreateFunction(' function QueryMachineQueryGetOnParser(const queryhandle : Integer) : String', @DScriptQueryMachineQueryGetOnParser);
  ScriptUnit.CreateFunction('procedure QueryMachineQuerySetOnParser(const queryhandle : Integer; const onparser : String)', @DScriptQueryMachineQuerySetOnParser);
  ScriptUnit.CreateFunction(' function QueryMachineQueryGetOnClose(const queryhandle : Integer) : String', @DScriptQueryMachineQueryGetOnClose);
  ScriptUnit.CreateFunction('procedure QueryMachineQuerySetOnClose(const queryhandle : Integer; const onclose : String)', @DScriptQueryMachineQuerySetOnClose);
  ScriptUnit.CreateFunction(' function QueryMachineQueryGetOnProgress(const queryhandle : Integer) : String', @DScriptQueryMachineQueryGetOnProgress);
  ScriptUnit.CreateFunction('procedure QueryMachineQuerySetOnProgress(const queryhandle : Integer; const onprogress : String)', @DScriptQueryMachineQuerySetOnProgress);
  ScriptUnit.CreateFunction(' function QueryMachineQueryGetEnable(const queryhandle : Integer) : Boolean', @DScriptQueryMachineQueryGetEnable);
  ScriptUnit.CreateFunction('procedure QueryMachineQuerySetEnable(const queryhandle : Integer; const enable : Boolean)', @DScriptQueryMachineQuerySetEnable);
  ScriptUnit.CreateFunction(' function QueryMachineQueryGetVisible(const queryhandle : Integer) : Boolean', @DScriptQueryMachineQueryGetVisible);
  ScriptUnit.CreateFunction('procedure QueryMachineQuerySetVisible(const queryhandle : Integer; const visible : Boolean)', @DScriptQueryMachineQuerySetVisible);
  ScriptUnit.CreateFunction(' function QueryMachineQueryGetUnique(const queryhandle : Integer) : Boolean', @DScriptQueryMachineQueryGetUnique);
  ScriptUnit.CreateFunction('procedure QueryMachineQuerySetUnique(const queryhandle : Integer; const unique : Boolean)', @DScriptQueryMachineQuerySetUnique);
  ScriptUnit.CreateFunction(' function QueryMachineQueryGetUniqueEnable(const queryhandle : Integer) : Boolean', @DScriptQueryMachineQueryGetUniqueEnable);
  ScriptUnit.CreateFunction('procedure QueryMachineQuerySetUniqueEnable(const queryhandle : Integer; const uniqueenable : Boolean)', @DScriptQueryMachineQuerySetUniqueEnable);
  ScriptUnit.CreateFunction(' function QueryMachineQueryGetCustomParserHandle(const queryhandle : Integer) : Integer', @DScriptQueryMachineQueryGetCustomParserHandle);
  ScriptUnit.CreateFunction(' function QueryMachineResultsGetQuery(const resultshandle : Integer) : Integer', @DScriptQueryMachineResultsGetQuery);
  ScriptUnit.CreateFunction('procedure QueryMachineResultsAssign(const resultshandle, sourceresultshandle : Integer)', @DScriptQueryMachineResultsAssign);
  ScriptUnit.CreateFunction(' function QueryMachineResultsAdd(const resultshandle : Integer) : Integer', @DScriptQueryMachineResultsAdd);
  ScriptUnit.CreateFunction('procedure QueryMachineResultsDelete(const resultshandle, index : Integer)', @DScriptQueryMachineResultsDelete);
  ScriptUnit.CreateFunction(' function QueryMachineResultsInsert(const resultshandle, index : Integer) : Integer', @DScriptQueryMachineResultsInsert);
  ScriptUnit.CreateFunction(' function QueryMachineResultsRemove(const resultshandle, resulthandle : Integer) : Integer', @DScriptQueryMachineResultsRemove);
  ScriptUnit.CreateFunction(' function QueryMachineResultsCount(const resultshandle : Integer) : Integer', @DScriptQueryMachineResultsCount);
  ScriptUnit.CreateFunction('procedure QueryMachineResultsClear(const resultshandle : Integer)', @DScriptQueryMachineResultsClear);
  ScriptUnit.CreateFunction(' function QueryMachineResultsIndexOfByHandle(const resultshandle, resulthandle : Integer) : Integer', @DScriptQueryMachineResultsIndexOfByHandle);
  ScriptUnit.CreateFunction(' function QueryMachineResultsIndexOfByID(const resultshandle : Integer; const cid : String) : Integer', @DScriptQueryMachineResultsIndexOfByID);
  ScriptUnit.CreateFunction(' function QueryMachineResultsGetByIndex(const resultshandle, index : Integer) : Integer', @DScriptQueryMachineResultsGetByIndex);
  ScriptUnit.CreateFunction(' function QueryMachineResultsGetByID(const resultshandle : Integer; const cid : String) : Integer', @DScriptQueryMachineResultsGetByID);
  ScriptUnit.CreateFunction(' function QueryMachineResultsGetOrAddByID(const resultshandle : Integer; const cid : String) : Integer', @DScriptQueryMachineResultsGetOrAddByID);
  ScriptUnit.CreateFunction(' function QueryMachineResultGetResults(const resulthandle : Integer) : Integer', @DScriptQueryMachineResultGetResults);
  ScriptUnit.CreateFunction(' function QueryMachineResultGetQuery(const resulthandle : Integer) : Integer', @DScriptQueryMachineResultGetQuery);
  ScriptUnit.CreateFunction('procedure QueryMachineResultAssign(const resulthandle, sourceresulthandle : Integer)', @DScriptQueryMachineResultAssign);
  ScriptUnit.CreateFunction('procedure QueryMachineResultExecuteState(const resulthandle : Integer; const state : String; const execevent : String)', @DScriptQueryMachineResultExecuteState);
  ScriptUnit.CreateFunction('procedure QueryMachineResultDoParserExecute(const resulthandle : Integer)', @DScriptQueryMachineResultDoParserExecute);
  ScriptUnit.CreateFunction('procedure QueryMachineResultDoCreateExecute(const resulthandle : Integer)', @DScriptQueryMachineResultDoCreateExecute);
  ScriptUnit.CreateFunction('procedure QueryMachineResultDoSelectExecute(const resulthandle : Integer)', @DScriptQueryMachineResultDoSelectExecute);
  ScriptUnit.CreateFunction('procedure QueryMachineResultDoTargetCollideExecute(const resulthandle : Integer)', @DScriptQueryMachineResultDoTargetCollideExecute);
  ScriptUnit.CreateFunction('procedure QueryMachineResultDoTargetUncollideExecute(const resulthandle : Integer)', @DScriptQueryMachineResultDoTargetUncollideExecute);
  ScriptUnit.CreateFunction(' function QueryMachineResultGetID(const resulthandle : Integer) : String', @DScriptQueryMachineResultGetID);
  ScriptUnit.CreateFunction('procedure QueryMachineResultSetID(const resulthandle : Integer; const cid : String)', @DScriptQueryMachineResultSetID);
  ScriptUnit.CreateFunction(' function QueryMachineResultGetTable(const resulthandle : Integer) : String', @DScriptQueryMachineResultGetTable);
  ScriptUnit.CreateFunction('procedure QueryMachineResultSetTable(const resulthandle : Integer; const table : String)', @DScriptQueryMachineResultSetTable);
  ScriptUnit.CreateFunction(' function QueryMachineResultGetKey(const resulthandle : Integer) : String', @DScriptQueryMachineResultGetKey);
  ScriptUnit.CreateFunction(' function QueryMachineResultGetKeyValue(const resulthandle : Integer) : String', @DScriptQueryMachineResultGetKeyValue);
  ScriptUnit.CreateFunction('procedure QueryMachineResultSetKey(const resulthandle : Integer; const key : String)', @DScriptQueryMachineResultSetKey);
  ScriptUnit.CreateFunction(' function QueryMachineResultGetEnable(const resulthandle : Integer) : Boolean', @DScriptQueryMachineResultGetEnable);
  ScriptUnit.CreateFunction('procedure QueryMachineResultSetEnable(const resulthandle : Integer; const enable : Boolean)', @DScriptQueryMachineResultSetEnable);
  ScriptUnit.CreateFunction(' function QueryMachineResultGetVisible(const resulthandle : Integer) : Boolean', @DScriptQueryMachineResultGetVisible);
  ScriptUnit.CreateFunction('procedure QueryMachineResultSetVisible(const resulthandle : Integer; const visible : Boolean)', @DScriptQueryMachineResultSetVisible);
  ScriptUnit.CreateFunction(' function QueryMachineResultGetNextQuery(const resulthandle : Integer) : String', @DScriptQueryMachineResultGetNextQuery);
  ScriptUnit.CreateFunction('procedure QueryMachineResultSetNextQuery(const resulthandle : Integer; const nextQuery : String)', @DScriptQueryMachineResultSetNextQuery);
  ScriptUnit.CreateFunction(' function QueryMachineResultGetIcon(const resulthandle : Integer) : String', @DScriptQueryMachineResultGetIcon);
  ScriptUnit.CreateFunction('procedure QueryMachineResultSetIcon(const resulthandle : Integer; const icon : String)', @DScriptQueryMachineResultSetIcon);
  ScriptUnit.CreateFunction(' function QueryMachineResultGetStyle(const resulthandle : Integer) : String', @DScriptQueryMachineResultGetStyle);
  ScriptUnit.CreateFunction('procedure QueryMachineResultSetStyle(const resulthandle : Integer; const style : String)', @DScriptQueryMachineResultSetStyle);
  ScriptUnit.CreateFunction(' function QueryMachineResultGetOnParser(const resulthandle : Integer) : String', @DScriptQueryMachineResultGetOnParser);
  ScriptUnit.CreateFunction('procedure QueryMachineResultSetOnParser(const resulthandle : Integer; const onparser : String)', @DScriptQueryMachineResultSetOnParser);
  ScriptUnit.CreateFunction(' function QueryMachineResultGetOnCreate(const resulthandle : Integer) : String', @DScriptQueryMachineResultGetOnCreate);
  ScriptUnit.CreateFunction('procedure QueryMachineResultSetOnCreate(const resulthandle : Integer; const oncreate : String)', @DScriptQueryMachineResultSetOnCreate);
  ScriptUnit.CreateFunction(' function QueryMachineResultGetOnSelect(const resulthandle : Integer) : String', @DScriptQueryMachineResultGetOnSelect);
  ScriptUnit.CreateFunction('procedure QueryMachineResultSetOnSelect(const resulthandle : Integer; const onselect : String)', @DScriptQueryMachineResultSetOnSelect);
  ScriptUnit.CreateFunction(' function QueryMachineResultGetTagInteger(const resulthandle : Integer) : Integer', @DScriptQueryMachineResultGetTagInteger);
  ScriptUnit.CreateFunction('procedure QueryMachineResultSetTagInteger(const resulthandle : Integer; const taginteger : Integer)', @DScriptQueryMachineResultSetTagInteger);
  ScriptUnit.CreateFunction(' function QueryMachineResultGetTagString(const resulthandle : Integer) : String', @DScriptQueryMachineResultGetTagString);
  ScriptUnit.CreateFunction('procedure QueryMachineResultSetTagString(const resulthandle : Integer; const tagstring : String)', @DScriptQueryMachineResultSetTagString);
  ScriptUnit.CreateFunction(' function QueryMachineResultGetTagFloat(const resulthandle : Integer) : Float', @DScriptQueryMachineResultGetTagFloat);
  ScriptUnit.CreateFunction('procedure QueryMachineResultSetTagFloat(const resulthandle : Integer; const tagfloat : Float)', @DScriptQueryMachineResultSetTagFloat);
  ScriptUnit.CreateFunction(' function QueryMachineResultGetTargetObject(const resulthandle : Integer) : String', @DScriptQueryMachineResultGetTargetObject);
  ScriptUnit.CreateFunction('procedure QueryMachineResultSetTargetObject(const resulthandle : Integer; const targetobject : String)', @DScriptQueryMachineResultSetTargetObject);
  ScriptUnit.CreateFunction(' function QueryMachineResultGetTargetUniqID(const resulthandle : Integer) : Integer', @DScriptQueryMachineResultGetTargetUniqID);
  ScriptUnit.CreateFunction('procedure QueryMachineResultSetTargetUniqID(const resulthandle : Integer; const targetuniqid : Integer)', @DScriptQueryMachineResultSetTargetUniqID);
  ScriptUnit.CreateFunction(' function QueryMachineResultGetTargetPlayerName(const resulthandle : Integer) : String', @DScriptQueryMachineResultGetTargetPlayerName);
  ScriptUnit.CreateFunction('procedure QueryMachineResultSetTargetPlayerName(const resulthandle : Integer; const targetplayername : String)', @DScriptQueryMachineResultSetTargetPlayerName);
  ScriptUnit.CreateFunction(' function QueryMachineResultGetTargetCustomName(const resulthandle : Integer) : String', @DScriptQueryMachineResultGetTargetCustomName);
  ScriptUnit.CreateFunction('procedure QueryMachineResultSetTargetCustomName(const resulthandle : Integer; const targetcustomname : String)', @DScriptQueryMachineResultSetTargetCustomName);
  ScriptUnit.CreateFunction(' function QueryMachineResultGetTargetQueryID(const resulthandle : Integer) : String', @DScriptQueryMachineResultGetTargetQueryID);
  ScriptUnit.CreateFunction('procedure QueryMachineResultSetTargetQueryID(const resulthandle : Integer; const targetqueryid : String)', @DScriptQueryMachineResultSetTargetQueryID);
  ScriptUnit.CreateFunction(' function QueryMachineResultGetTargetMarkerID(const resulthandle : Integer) : Integer', @DScriptQueryMachineResultGetTargetMarkerID);
  ScriptUnit.CreateFunction('procedure QueryMachineResultSetTargetMarkerID(const resulthandle : Integer; const targetmarkerid : Integer)', @DScriptQueryMachineResultSetTargetMarkerID);
  ScriptUnit.CreateFunction(' function QueryMachineResultGetTargetDoCollide(const resulthandle : Integer) : Boolean', @DScriptQueryMachineResultGetTargetDoCollide);
  ScriptUnit.CreateFunction('procedure QueryMachineResultSetTargetDoCollide(const resulthandle : Integer; const targetdocollide : Boolean)', @DScriptQueryMachineResultSetTargetDoCollide);
  ScriptUnit.CreateFunction(' function QueryMachineResultGetTargetDoUncollide(const resulthandle : Integer) : Boolean', @DScriptQueryMachineResultGetTargetDoUncollide);
  ScriptUnit.CreateFunction('procedure QueryMachineResultSetTargetDoUncollide(const resulthandle : Integer; const targetdouncollide : Boolean)', @DScriptQueryMachineResultSetTargetDoUncollide);
  ScriptUnit.CreateFunction(' function QueryMachineResultGetTargetOnCollide(const resulthandle : Integer) : String', @DScriptQueryMachineResultGetTargetOnCollide);
  ScriptUnit.CreateFunction('procedure QueryMachineResultSetTargetOnCollide(const resulthandle : Integer; const targetoncollide : String)', @DScriptQueryMachineResultSetTargetOnCollide);
  ScriptUnit.CreateFunction(' function QueryMachineResultGetTargetOnUncollide(const resulthandle : Integer) : String', @DScriptQueryMachineResultGetTargetOnUncollide);
  ScriptUnit.CreateFunction('procedure QueryMachineResultSetTargetOnUncollide(const resulthandle : Integer; const targetonuncollide : String)', @DScriptQueryMachineResultSetTargetOnUncollide);
  ScriptUnit.CreateFunction(' function QueryMachineResultGetDisableQueryID(const resulthandle : Integer) : String', @DScriptQueryMachineResultGetDisableQueryID);
  ScriptUnit.CreateFunction('procedure QueryMachineResultSetDisableQueryID(const resulthandle : Integer; const val : String)', @DScriptQueryMachineResultSetDisableQueryID);
  ScriptUnit.CreateFunction(' function QueryMachineResultGetDisableResultID(const resulthandle : Integer) : String', @DScriptQueryMachineResultGetDisableResultID);
  ScriptUnit.CreateFunction('procedure QueryMachineResultSetDisableResultID(const resulthandle : Integer; const val : String)', @DScriptQueryMachineResultSetDisableResultID);
  ScriptUnit.CreateFunction(' function QueryMachineResultGetNextResultID(const resulthandle : Integer) : String', @DScriptQueryMachineResultGetNextResultID);
  ScriptUnit.CreateFunction('procedure QueryMachineResultSetNextResultID(const resulthandle : Integer; const val : String)', @DScriptQueryMachineResultSetNextResultID);
  ScriptUnit.CreateFunction(' function QueryMachineResultGetCustomParserHandle(const resulthandle : Integer) : Integer', @DScriptQueryMachineResultGetCustomParserHandle);
  ScriptUnit.CreateFunction('procedure QueryMachineQuestSaveToParserFile(const filename : String)', @DScriptQueryMachineQuestSaveToParserFile);
  ScriptUnit.CreateFunction('procedure QueryMachineQuestLoadFromParserFile(const filename : String)', @DScriptQueryMachineQuestLoadFromParserFile);
  ScriptUnit.CreateFunction(' function QueryMachineQuestQueryLast : Integer', @DScriptQueryMachineQuestQueryLast);
  ScriptUnit.CreateFunction(' function QueryMachineQuestQueryGet(const id : String) : Integer', @DScriptQueryMachineQuestQueryGet);
  ScriptUnit.CreateFunction('procedure QueryMachineQuestQueryDelete(const id : String)', @DScriptQueryMachineQuestQueryDelete);
  ScriptUnit.CreateFunction('procedure QueryMachineQuestQueryDeleteLast', @DScriptQueryMachineQuestQueryDeleteLast);
  ScriptUnit.CreateFunction(' function QueryMachineQuestQueryCreate(const id : String) : Integer', @DScriptQueryMachineQuestQueryCreate);
  ScriptUnit.CreateFunction(' function QueryMachineQuestQueryAddNew(const id : String) : Integer', @DScriptQueryMachineQuestQueryAddNew);
  ScriptUnit.CreateFunction('procedure QueryMachineQuestQueriesClear', @DScriptQueryMachineQuestQueriesClear);
  ScriptUnit.CreateFunction(' function QueryMachineQuestQueriesCount : Integer', @DScriptQueryMachineQuestQueriesCount);
  ScriptUnit.CreateFunction(' function QueryMachineGetQuestOnInitial : String', @DScriptQueryMachineGetQuestOnInitial);
  ScriptUnit.CreateFunction('procedure QueryMachineSetQuestOnInitial(const val : String)', @DScriptQueryMachineSetQuestOnInitial);
  ScriptUnit.CreateFunction(' function QueryMachineGetQuestOnAfterLoad : String', @DScriptQueryMachineGetQuestOnAfterLoad);
  ScriptUnit.CreateFunction('procedure QueryMachineSetQuestOnAfterLoad(const val : String)', @DScriptQueryMachineSetQuestOnAfterLoad);
  ScriptUnit.CreateFunction(' function QueryMachineGetQuestOnBeforeSave : String', @DScriptQueryMachineGetQuestOnBeforeSave);
  ScriptUnit.CreateFunction('procedure QueryMachineSetQuestOnBeforeSave(const val : String)', @DScriptQueryMachineSetQuestOnBeforeSave);
  ScriptUnit.CreateFunction(' function QueryMachineGetQuestQueriesHandle : Integer', @DScriptQueryMachineGetQuestQueriesHandle);
  ScriptUnit.CreateFunction(' function QueryMachineGetQuestOnProgress : String', @DScriptQueryMachineGetQuestOnProgress);
  ScriptUnit.CreateFunction('procedure QueryMachineSetQuestOnProgress(const val : String)', @DScriptQueryMachineSetQuestOnProgress);
  ScriptUnit.CreateFunction(' function QueryMachineGetQuestProgressInterval : Integer', @DScriptQueryMachineGetQuestProgressInterval);
  ScriptUnit.CreateFunction('procedure QueryMachineSetQuestProgressInterval(const val : Integer)', @DScriptQueryMachineSetQuestProgressInterval);
  ScriptUnit.CreateFunction(' function QueryMachineGetQuestOnAfterBattle : String', @DScriptQueryMachineGetQuestOnAfterBattle);
  ScriptUnit.CreateFunction('procedure QueryMachineSetQuestOnAfterBattle(const val : String)', @DScriptQueryMachineSetQuestOnAfterBattle);
  ScriptUnit.CreateFunction(' function QueryMachineGetQuestOnBeforeBattle : String', @DScriptQueryMachineGetQuestOnBeforeBattle);
  ScriptUnit.CreateFunction('procedure QueryMachineSetQuestOnBeforeBattle(const val : String)', @DScriptQueryMachineSetQuestOnBeforeBattle);
  ScriptUnit.CreateFunction(' function QueryMachineGetQuestOnChangeArmy : String', @DScriptQueryMachineGetQuestOnChangeArmy);
  ScriptUnit.CreateFunction('procedure QueryMachineSetQuestOnChangeArmy(const val : String)', @DScriptQueryMachineSetQuestOnChangeArmy);
  ScriptUnit.CreateFunction(' function QueryMachineGetQuestOnChangeInventory : String', @DScriptQueryMachineGetQuestOnChangeInventory);
  ScriptUnit.CreateFunction('procedure QueryMachineSetQuestOnChangeInventory(const val : String)', @DScriptQueryMachineSetQuestOnChangeInventory);
  ScriptUnit.CreateFunction(' function QueryMachineGetQuestOnCollideObject : String', @DScriptQueryMachineGetQuestOnCollideObject);
  ScriptUnit.CreateFunction('procedure QueryMachineSetQuestOnCollideObject(const val : String)', @DScriptQueryMachineSetQuestOnCollideObject);
  ScriptUnit.CreateFunction(' function QueryMachineGetQuestOnUncollideObject : String', @DScriptQueryMachineGetQuestOnUncollideObject);
  ScriptUnit.CreateFunction('procedure QueryMachineSetQuestOnUncollideObject(const val : String)', @DScriptQueryMachineSetQuestOnUncollideObject);
  ScriptUnit.CreateFunction('procedure QueryMachineExecuteQuestOnAfterBattle', @DScriptQueryMachineExecuteQuestOnAfterBattle);
  ScriptUnit.CreateFunction('procedure QueryMachineExecuteQuestOnBeforeBattle', @DScriptQueryMachineExecuteQuestOnBeforeBattle);
  ScriptUnit.CreateFunction('procedure QueryMachineExecuteQuestOnChangeArmy', @DScriptQueryMachineExecuteQuestOnChangeArmy);
  ScriptUnit.CreateFunction('procedure QueryMachineExecuteQuestOnChangeInventory', @DScriptQueryMachineExecuteQuestOnChangeInventory);
  ScriptUnit.CreateFunction('procedure QueryMachineExecuteQuestOnCollideObject', @DScriptQueryMachineExecuteQuestOnCollideObject);
  ScriptUnit.CreateFunction('procedure QueryMachineExecuteQuestOnUncollideObject', @DScriptQueryMachineExecuteQuestOnUncollideObject);
  Result := True;
end;
{ @end $6E0900 }

{ @routine $6E5DBC DScriptQueryMachineSaveRuntimeToParserFile }
procedure DScriptQueryMachineSaveRuntimeToParserFile(const filename: AnsiString; states, variables, queries, custom, quest: Boolean); stdcall;
begin
  DMScript.GetQueryMachine.SaveRuntimeToParserFile(filename, states, variables, queries, custom, quest);
end;
{ @end $6E5DBC }

{ @routine $6E5DE8 DScriptQueryMachineLoadRuntimeFromParserFile }
procedure DScriptQueryMachineLoadRuntimeFromParserFile(const filename: AnsiString; states, variables, queries, custom, quest: Boolean); stdcall;
begin
  DMScript.GetQueryMachine.LoadRuntimeFromParserFile(filename, states, variables, queries, custom, quest);
end;
{ @end $6E5DE8 }

{ @routine $6E5E14 DScriptQueryMachineDestroy }
procedure DScriptQueryMachineDestroy; stdcall;
{$IFDEF CPUX86_64}{$IFDEF FPC}
var
  QM: TXQueryMachine;
{$ENDIF}{$ENDIF}
begin
  {$IFDEF CPUX86_64}{$IFDEF FPC}
  QM := DMScript.FQueryMachine;
  if QM <> nil then
  begin
    UnregisterQueriesTree(QM.FQueries);
    UnregisterQueriesTree(QM.FCustomQueries);
    UnregisterQueriesTree(QM.FQuestQueries);
    ScriptUnregisterObj(QM.FStateMachine);
    ScriptUnregisterObj(QM);
  end;
  {$ENDIF}{$ENDIF}
  DMScript.DestroyQueryMachine;
end;
{ @end $6E5E14 }

{ @routine $6E5E20 DScriptQueryMachineSaveToParserFile }
procedure DScriptQueryMachineSaveToParserFile(const filename: AnsiString); stdcall;
begin
  DMScript.GetQueryMachine.SaveToParserFile(filename);
end;
{ @end $6E5E20 }

{ @routine $6E5E3C DScriptQueryMachineLoadFromParserFile }
procedure DScriptQueryMachineLoadFromParserFile(const filename: AnsiString); stdcall;
begin
  DMScript.GetQueryMachine.LoadFromParserFile(filename);
end;
{ @end $6E5E3C }

{ @routine $6E5E58 DScriptQueryMachineCustomSaveToParserFile }
procedure DScriptQueryMachineCustomSaveToParserFile(const filename: AnsiString); stdcall;
begin
  DMScript.GetQueryMachine.CustomSaveToParserFile(filename);
end;
{ @end $6E5E58 }

{ @routine $6E5E74 DScriptQueryMachineCustomLoadFromParserFile }
procedure DScriptQueryMachineCustomLoadFromParserFile(const filename: AnsiString); stdcall;
begin
  DMScript.GetQueryMachine.CustomLoadFromParserFile(filename);
end;
{ @end $6E5E74 }

{ @routine $6E5E90 DScriptQueryMachineCustomQueryLast }
function DScriptQueryMachineCustomQueryLast: Integer; stdcall;
begin
  Result := QueryObjToScriptHandle(DMScript.GetQueryMachine.CustomQueryLast);
end;
{ @end $6E5E90 }

{ @routine $6E5EA0 DScriptQueryMachineCustomQueryGet }
function DScriptQueryMachineCustomQueryGet(const id: AnsiString): Integer; stdcall;
begin
  Result := QueryObjToScriptHandle(DMScript.GetQueryMachine.CustomQueryGet(id));
end;
{ @end $6E5EA0 }

{ @routine $6E5EBC DScriptQueryMachineCustomQueryDelete }
procedure DScriptQueryMachineCustomQueryDelete(const id: AnsiString); stdcall;
begin
  {$IFDEF CPUX86_64}{$IFDEF FPC}
  UnregisterQueryObj(DMScript.GetQueryMachine.CustomQueryGet(id));
  {$ENDIF}{$ENDIF}
  DMScript.GetQueryMachine.CustomQueryDelete(id);
end;
{ @end $6E5EBC }

{ @routine $6E5ED8 DScriptQueryMachineCustomQueryDeleteLast }
procedure DScriptQueryMachineCustomQueryDeleteLast; stdcall;
begin
  {$IFDEF CPUX86_64}{$IFDEF FPC}
  UnregisterQueryObj(DMScript.GetQueryMachine.CustomQueryLast);
  {$ENDIF}{$ENDIF}
  DMScript.GetQueryMachine.CustomQueryDeleteLast;
end;
{ @end $6E5ED8 }

{ @routine $6E5EE8 DScriptQueryMachineCustomQueryCreate }
function DScriptQueryMachineCustomQueryCreate(const id: AnsiString): Integer; stdcall;
begin
  Result := QueryObjToScriptHandle(DMScript.GetQueryMachine.CustomQueryCreate(id));
end;
{ @end $6E5EE8 }

{ @routine $6E5F04 DScriptQueryMachineCustomQueriesClear }
procedure DScriptQueryMachineCustomQueriesClear; stdcall;
{$IFDEF CPUX86_64}{$IFDEF FPC}
var
  I: Integer;
  Qs: TXQueries;
{$ENDIF}{$ENDIF}
begin
  {$IFDEF CPUX86_64}{$IFDEF FPC}
  Qs := DMScript.GetQueryMachine.FCustomQueries;
  if Qs <> nil then
    for I := Qs.Count - 1 downto 0 do
      UnregisterQueryObj(Qs.Get(I));
  {$ENDIF}{$ENDIF}
  DMScript.GetQueryMachine.CustomQueriesClear;
end;
{ @end $6E5F04 }

{ @routine $6E5F14 DScriptQueryMachineCustomQueriesCount }
function DScriptQueryMachineCustomQueriesCount: Integer; stdcall;
begin
  Result := DMScript.GetQueryMachine.CustomQueriesCount;
end;
{ @end $6E5F14 }

{ @routine $6E5F24 DScriptQueryMachineGetStateMachineHandle }
function DScriptQueryMachineGetStateMachineHandle: Integer; stdcall;
begin
  Result := QueryObjToScriptHandle(DMScript.GetQueryMachine.FStateMachine);
end;
{ @end $6E5F24 }

{ @routine $6E5F34 DScriptQueryMachineExecuteState }
procedure DScriptQueryMachineExecuteState(const state: AnsiString; const exechandle: Integer; const execevent: AnsiString); stdcall;
var
  EventKind: TQueryOnEvent;
  {$IFDEF CPUX86_64}{$IFDEF FPC}
  ExecObj: TObject;
  {$ENDIF}{$ENDIF}
begin
  EventKind := TQueryOnEvent(GetEnumByName(cTQueryOnEvent, execevent, Ord(qoeNone)));
  {$IFDEF CPUX86_64}{$IFDEF FPC}
  ExecObj := DMScript.GetQueryMachineQueryByHandle(exechandle);
  if ExecObj = nil then
    ExecObj := DMScript.GetQueryMachineResultByHandle(exechandle);
  DMScript.GetQueryMachine.ExecuteState(state, ExecObj, EventKind);
  {$ELSE}
  if DMScript.GetQueryMachineQueryByHandle(exechandle) <> nil then
    DMScript.GetQueryMachine.ExecuteState(state, TObject(PtrInt(exechandle)), EventKind)
  else
    if DMScript.GetQueryMachineResultByHandle(exechandle) <> nil then
      DMScript.GetQueryMachine.ExecuteState(state, TObject(PtrInt(exechandle)), EventKind)
    else
      DMScript.GetQueryMachine.ExecuteState(state, nil, EventKind);
  {$ENDIF}{$ELSE}
  if DMScript.GetQueryMachineQueryByHandle(exechandle) <> nil then
    DMScript.GetQueryMachine.ExecuteState(state, TObject(PtrInt(exechandle)), EventKind)
  else
    if DMScript.GetQueryMachineResultByHandle(exechandle) <> nil then
      DMScript.GetQueryMachine.ExecuteState(state, TObject(PtrInt(exechandle)), EventKind)
    else
      DMScript.GetQueryMachine.ExecuteState(state, nil, EventKind);
  {$ENDIF}
end;
{ @end $6E5F34 }

{ @routine $6E5FC0 DScriptQueryMachineIsResultHandle }
function DScriptQueryMachineIsResultHandle(const handle: Integer): Boolean; stdcall;
begin
  Result := DMScript.GetQueryMachineResultByHandle(handle) <> nil;
end;
{ @end $6E5FC0 }

{ @routine $6E5FDC DScriptQueryMachineIsQueryHandle }
function DScriptQueryMachineIsQueryHandle(const handle: Integer): Boolean; stdcall;
begin
  Result := DMScript.GetQueryMachineQueryByHandle(handle) <> nil;
end;
{ @end $6E5FDC }

{ @routine $6E5FF8 DScriptQueryMachineIsExecutedEvent }
function DScriptQueryMachineIsExecutedEvent: Boolean; stdcall;
begin
  Result := DMScript.GetQueryMachine.FExecutedEvent <> nil;
end;
{ @end $6E5FF8 }

{ @routine $6E600C DScriptQueryMachineGetExecutedHandle }
function DScriptQueryMachineGetExecutedHandle: Integer; stdcall;
begin
  Result := QueryObjToScriptHandle(DMScript.GetQueryMachine.FExecutedEvent.FOwner);
end;
{ @end $6E600C }

{ @routine $6E6020 DScriptQueryMachineGetExecutedEvent }
function DScriptQueryMachineGetExecutedEvent: AnsiString; stdcall;
begin
  Result := cTQueryOnEvent[DMScript.GetQueryMachine.FExecutedEvent.FEventKind];
end;
{ @end $6E6020 }

{ @routine $6E604C DScriptQueryMachineGetOnInitial }
function DScriptQueryMachineGetOnInitial: AnsiString; stdcall;
begin
  Result := DMScript.GetQueryMachine.FOnInitial;
end;
{ @end $6E604C }

{ @routine $6E6068 DScriptQueryMachineSetOnInitial }
procedure DScriptQueryMachineSetOnInitial(const val: AnsiString); stdcall;
begin
  DMScript.GetQueryMachine.FOnInitial := val;
end;
{ @end $6E6068 }

{ @routine $6E6084 DScriptQueryMachineGetOnAfterLoad }
function DScriptQueryMachineGetOnAfterLoad: AnsiString; stdcall;
begin
  Result := DMScript.GetQueryMachine.FOnAfterLoad;
end;
{ @end $6E6084 }

{ @routine $6E60A0 DScriptQueryMachineSetOnAfterLoad }
procedure DScriptQueryMachineSetOnAfterLoad(const val: AnsiString); stdcall;
begin
  DMScript.GetQueryMachine.FOnAfterLoad := val;
end;
{ @end $6E60A0 }

{ @routine $6E60BC DScriptQueryMachineGetOnBeforeSave }
function DScriptQueryMachineGetOnBeforeSave: AnsiString; stdcall;
begin
  Result := DMScript.GetQueryMachine.FOnBeforeSave;
end;
{ @end $6E60BC }

{ @routine $6E60D8 DScriptQueryMachineSetOnBeforeSave }
procedure DScriptQueryMachineSetOnBeforeSave(const val: AnsiString); stdcall;
begin
  DMScript.GetQueryMachine.FOnBeforeSave := val;
end;
{ @end $6E60D8 }

{ @routine $6E60F4 DScriptQueryMachineGetCustomOnInitial }
function DScriptQueryMachineGetCustomOnInitial: AnsiString; stdcall;
begin
  Result := DMScript.GetQueryMachine.FCustomOnInitial;
end;
{ @end $6E60F4 }

{ @routine $6E6110 DScriptQueryMachineSetCustomOnInitial }
procedure DScriptQueryMachineSetCustomOnInitial(const val: AnsiString); stdcall;
begin
  DMScript.GetQueryMachine.FCustomOnInitial := val;
end;
{ @end $6E6110 }

{ @routine $6E612C DScriptQueryMachineGetCustomOnAfterLoad }
function DScriptQueryMachineGetCustomOnAfterLoad: AnsiString; stdcall;
begin
  Result := DMScript.GetQueryMachine.FCustomOnAfterLoad;
end;
{ @end $6E612C }

{ @routine $6E6148 DScriptQueryMachineSetCustomOnAfterLoad }
procedure DScriptQueryMachineSetCustomOnAfterLoad(const val: AnsiString); stdcall;
begin
  DMScript.GetQueryMachine.FCustomOnAfterLoad := val;
end;
{ @end $6E6148 }

{ @routine $6E6164 DScriptQueryMachineGetCustomOnBeforeSave }
function DScriptQueryMachineGetCustomOnBeforeSave: AnsiString; stdcall;
begin
  Result := DMScript.GetQueryMachine.FCustomOnBeforeSave;
end;
{ @end $6E6164 }

{ @routine $6E6180 DScriptQueryMachineSetCustomOnBeforeSave }
procedure DScriptQueryMachineSetCustomOnBeforeSave(const val: AnsiString); stdcall;
begin
  DMScript.GetQueryMachine.FCustomOnBeforeSave := val;
end;
{ @end $6E6180 }

{ @routine $6E619C DScriptQueryMachineGetQueriesHandle }
function DScriptQueryMachineGetQueriesHandle: Integer; stdcall;
begin
  Result := QueryObjToScriptHandle(DMScript.GetQueryMachine.FQueries);
end;
{ @end $6E619C }

{ @routine $6E61AC DScriptQueryMachineGetCustomQueriesHandle }
function DScriptQueryMachineGetCustomQueriesHandle: Integer; stdcall;
begin
  Result := QueryObjToScriptHandle(DMScript.GetQueryMachine.FCustomQueries);
end;
{ @end $6E61AC }

{ @routine $6E61BC DScriptQueryMachineQueriesAdd }
function DScriptQueryMachineQueriesAdd(const querieshandle: Integer): Integer; stdcall;
var
  Queries: TXQueries;
begin
  Queries := DMScript.GetQueryMachineQueriesByHandle(querieshandle);
  if Queries <> nil then
    Result := QueryObjToScriptHandle(Queries.Add)
  else
    Result := 0;
end;
{ @end $6E61BC }

{ @routine $6E61E4 DScriptQueryMachineQueriesDelete }
procedure DScriptQueryMachineQueriesDelete(const querieshandle, index: Integer); stdcall;
var
  Queries: TXQueries;
begin
  Queries := DMScript.GetQueryMachineQueriesByHandle(querieshandle);
  if Queries <> nil then
  begin
    {$IFDEF CPUX86_64}{$IFDEF FPC}
    UnregisterQueryObj(Queries.Get(index));
    {$ENDIF}{$ENDIF}
    Queries.Delete(index);
  end;
end;
{ @end $6E61E4 }

{ @routine $6E6204 DScriptQueryMachineQueriesInsert }
function DScriptQueryMachineQueriesInsert(const querieshandle, index: Integer): Integer; stdcall;
var
  Queries: TXQueries;
begin
  Queries := DMScript.GetQueryMachineQueriesByHandle(querieshandle);
  if Queries <> nil then
    Result := QueryObjToScriptHandle(Queries.Insert(index))
  else
    Result := 0;
end;
{ @end $6E6204 }

{ @routine $6E6230 DScriptQueryMachineQueriesRemove }
function DScriptQueryMachineQueriesRemove(const querieshandle, queryhandle: Integer): Integer; stdcall;
var
  Queries: TXQueries;
  Query: TXQuery;
begin
  Queries := DMScript.GetQueryMachineQueriesByHandle(querieshandle);
  Query := DMScript.GetQueryMachineQueryByHandle(queryhandle);
  if (Queries <> nil) and (Query <> nil) then
  begin
    {$IFDEF CPUX86_64}{$IFDEF FPC}
    UnregisterQueryObj(Query);
    {$ENDIF}{$ENDIF}
    Result := Queries.Remove(Query);
  end
  else
    Result := -1;
end;
{ @end $6E6230 }

{ @routine $6E626C DScriptQueryMachineQueriesCount }
function DScriptQueryMachineQueriesCount(const querieshandle: Integer): Integer; stdcall;
var
  Queries: TXQueries;
begin
  Queries := DMScript.GetQueryMachineQueriesByHandle(querieshandle);
  if Queries <> nil then
    Result := Queries.Count
  else
    Result := 0;
end;
{ @end $6E626C }

{ @routine $6E6290 DScriptQueryMachineQueriesClear }
procedure DScriptQueryMachineQueriesClear(const querieshandle: Integer); stdcall;
var
  Queries: TXQueries;
  {$IFDEF CPUX86_64}{$IFDEF FPC}
  I: Integer;
  {$ENDIF}{$ENDIF}
begin
  Queries := DMScript.GetQueryMachineQueriesByHandle(querieshandle);
  if Queries <> nil then
  begin
    {$IFDEF CPUX86_64}{$IFDEF FPC}
    for I := Queries.Count - 1 downto 0 do
      UnregisterQueryObj(Queries.Get(I));
    {$ENDIF}{$ENDIF}
    Queries.Clear;
  end;
end;
{ @end $6E6290 }

{ @routine $6E62B0 DScriptQueryMachineQueriesIndexOfByHandle }
function DScriptQueryMachineQueriesIndexOfByHandle(const querieshandle, queryhandle: Integer): Integer; stdcall;
var
  Queries: TXQueries;
  Query: TXQuery;
begin
  Queries := DMScript.GetQueryMachineQueriesByHandle(querieshandle);
  Query := DMScript.GetQueryMachineQueryByHandle(queryhandle);
  if (Queries <> nil) and (Query <> nil) then
    Result := Queries.IndexOf(Query)
  else
    Result := -1;
end;
{ @end $6E62B0 }

{ @routine $6E62EC DScriptQueryMachineQueriesIndexOfByID }
function DScriptQueryMachineQueriesIndexOfByID(const querieshandle: Integer; const cid: AnsiString): Integer; stdcall;
var
  Queries: TXQueries;
begin
  Queries := DMScript.GetQueryMachineQueriesByHandle(querieshandle);
  if Queries <> nil then
    Result := Queries.IndexOf(cid)
  else
    Result := -1;
end;
{ @end $6E62EC }

{ @routine $6E6314 DScriptQueryMachineQueriesGetByIndex }
function DScriptQueryMachineQueriesGetByIndex(const querieshandle, index: Integer): Integer; stdcall;
var
  Queries: TXQueries;
begin
  Queries := DMScript.GetQueryMachineQueriesByHandle(querieshandle);
  if Queries <> nil then
    Result := QueryObjToScriptHandle(Queries.Get(index))
  else
    Result := 0;
end;
{ @end $6E6314 }

{ @routine $6E6340 DScriptQueryMachineQueriesGetByID }
function DScriptQueryMachineQueriesGetByID(const querieshandle: Integer; const cid: AnsiString): Integer; stdcall;
var
  Queries: TXQueries;
begin
  Queries := DMScript.GetQueryMachineQueriesByHandle(querieshandle);
  if Queries <> nil then
    Result := QueryObjToScriptHandle(Queries.Get(cid))
  else
    Result := 0;
end;
{ @end $6E6340 }

{ @routine $6E636C DScriptQueryMachineQueriesGetOrAddByID }
function DScriptQueryMachineQueriesGetOrAddByID(const querieshandle: Integer; const cid: AnsiString): Integer; stdcall;
var
  Queries: TXQueries;
begin
  Queries := DMScript.GetQueryMachineQueriesByHandle(querieshandle);
  if Queries <> nil then
    Result := QueryObjToScriptHandle(Queries.GetOrAdd(cid))
  else
    Result := 0;
end;
{ @end $6E636C }

{ @routine $6E6398 DScriptQueryMachineQueryGetQueries }
function DScriptQueryMachineQueryGetQueries(const queryhandle: Integer): Integer; stdcall;
var
  Query: TXQuery;
begin
  Query := DMScript.GetQueryMachineQueryByHandle(queryhandle);
  if Query <> nil then
    Result := QueryObjToScriptHandle(Query.FQueries)
  else
    Result := 0;
end;
{ @end $6E6398 }

{ @routine $6E63B8 DScriptQueryMachineQueryAssign }
procedure DScriptQueryMachineQueryAssign(const queryhandle, sourcequeryhandle: Integer); stdcall;
var
  Query: TXQuery;
  Source: TXQuery;
begin
  Query := DMScript.GetQueryMachineQueryByHandle(queryhandle);
  Source := DMScript.GetQueryMachineQueryByHandle(sourcequeryhandle);
  if (Query <> nil) and (Source <> nil) then
    Query.Assign(Source);
end;
{ @end $6E63B8 }

{ @routine $6E63F0 DScriptQueryMachineQueryExecuteState }
procedure DScriptQueryMachineQueryExecuteState(const queryhandle: Integer; const state: AnsiString; const execevent: AnsiString); stdcall;
var
  EventKind: TQueryOnEvent;
  Query: TXQuery;
begin
  EventKind := TQueryOnEvent(GetEnumByName(cTQueryOnEvent, execevent, Ord(qoeNone)));
  Query := DMScript.GetQueryMachineQueryByHandle(queryhandle);
  if Query <> nil then
    Query.ExecuteState(state, EventKind);
end;
{ @end $6E63F0 }

{ @routine $6E642C DScriptQueryMachineQueryDoCreateExecute }
procedure DScriptQueryMachineQueryDoCreateExecute(const queryhandle: Integer); stdcall;
var
  Query: TXQuery;
begin
  Query := DMScript.GetQueryMachineQueryByHandle(queryhandle);
  if Query <> nil then
    Query.DoCreateExecute;
end;
{ @end $6E642C }

{ @routine $6E644C DScriptQueryMachineQueryDoParserExecute }
procedure DScriptQueryMachineQueryDoParserExecute(const queryhandle: Integer); stdcall;
var
  Query: TXQuery;
begin
  Query := DMScript.GetQueryMachineQueryByHandle(queryhandle);
  if Query <> nil then
    Query.DoParserExecute;
end;
{ @end $6E644C }

{ @routine $6E646C DScriptQueryMachineQueryDoCloseExecute }
procedure DScriptQueryMachineQueryDoCloseExecute(const queryhandle: Integer); stdcall;
var
  Query: TXQuery;
begin
  Query := DMScript.GetQueryMachineQueryByHandle(queryhandle);
  if Query <> nil then
    Query.DoCloseExecute;
end;
{ @end $6E646C }

{ @routine $6E648C DScriptQueryMachineQueryDoProgressExecute }
procedure DScriptQueryMachineQueryDoProgressExecute(const queryhandle: Integer); stdcall;
var
  Query: TXQuery;
begin
  Query := DMScript.GetQueryMachineQueryByHandle(queryhandle);
  if Query <> nil then
    Query.DoProgressExecute;
end;
{ @end $6E648C }

{ @routine $6E64AC DScriptQueryMachineQueryGetResults }
function DScriptQueryMachineQueryGetResults(const queryhandle: Integer): Integer; stdcall;
var
  Query: TXQuery;
begin
  Query := DMScript.GetQueryMachineQueryByHandle(queryhandle);
  if Query <> nil then
    Result := QueryObjToScriptHandle(Query.FResults)
  else
    Result := 0;
end;
{ @end $6E64AC }

{ @routine $6E64CC DScriptQueryMachineQueryGetID }
function DScriptQueryMachineQueryGetID(const queryhandle: Integer): AnsiString; stdcall;
var
  Query: TXQuery;
begin
  Query := DMScript.GetQueryMachineQueryByHandle(queryhandle);
  if Query <> nil then
    Result := Query.FID
  else
    Result := '';
end;
{ @end $6E64CC }

{ @routine $6E6500 DScriptQueryMachineQuerySetID }
procedure DScriptQueryMachineQuerySetID(const queryhandle: Integer; const cid: AnsiString); stdcall;
var
  Query: TXQuery;
begin
  Query := DMScript.GetQueryMachineQueryByHandle(queryhandle);
  if Query <> nil then
    Query.FID := cid;
end;
{ @end $6E6500 }

{ @routine $6E6528 DScriptQueryMachineQueryGetTable }
function DScriptQueryMachineQueryGetTable(const queryhandle: Integer): AnsiString; stdcall;
var
  Query: TXQuery;
begin
  Query := DMScript.GetQueryMachineQueryByHandle(queryhandle);
  if Query <> nil then
    Result := Query.FTable
  else
    Result := '';
end;
{ @end $6E6528 }

{ @routine $6E655C DScriptQueryMachineQuerySetTable }
procedure DScriptQueryMachineQuerySetTable(const queryhandle: Integer; const table: AnsiString); stdcall;
var
  Query: TXQuery;
begin
  Query := DMScript.GetQueryMachineQueryByHandle(queryhandle);
  if Query <> nil then
    Query.FTable := table;
end;
{ @end $6E655C }

{ @routine $6E6584 DScriptQueryMachineQueryGetKey }
function DScriptQueryMachineQueryGetKey(const queryhandle: Integer): AnsiString; stdcall;
var
  Query: TXQuery;
begin
  Query := DMScript.GetQueryMachineQueryByHandle(queryhandle);
  if Query <> nil then
    Result := Query.FKey
  else
    Result := '';
end;
{ @end $6E6584 }

{ @routine $6E65B8 DScriptQueryMachineQueryGetKeyValue }
function DScriptQueryMachineQueryGetKeyValue(const queryhandle: Integer): AnsiString; stdcall;
var
  Query: TXQuery;
begin
  Query := DMScript.GetQueryMachineQueryByHandle(queryhandle);
  if Query <> nil then
    Result := Query.GetKeyValue
  else
    Result := '';
end;
{ @end $6E65B8 }

{ @routine $6E65EC DScriptQueryMachineQuerySetKey }
procedure DScriptQueryMachineQuerySetKey(const queryhandle: Integer; const key: AnsiString); stdcall;
var
  Query: TXQuery;
begin
  Query := DMScript.GetQueryMachineQueryByHandle(queryhandle);
  if Query <> nil then
    Query.FKey := key;
end;
{ @end $6E65EC }

{ @routine $6E6614 DScriptQueryMachineQueryGetClear }
function DScriptQueryMachineQueryGetClear(const queryhandle: Integer): Boolean; stdcall;
var
  Query: TXQuery;
begin
  Query := DMScript.GetQueryMachineQueryByHandle(queryhandle);
  if Query <> nil then
    Result := Query.FClear
  else
    Result := True;
end;
{ @end $6E6614 }

{ @routine $6E6634 DScriptQueryMachineQuerySetClear }
procedure DScriptQueryMachineQuerySetClear(const queryhandle: Integer; const clear: Boolean); stdcall;
var
  Query: TXQuery;
begin
  Query := DMScript.GetQueryMachineQueryByHandle(queryhandle);
  if Query <> nil then
    Query.FClear := clear;
end;
{ @end $6E6634 }

{ @routine $6E6654 DScriptQueryMachineQueryGetHistory }
function DScriptQueryMachineQueryGetHistory(const queryhandle: Integer): Boolean; stdcall;
var
  Query: TXQuery;
begin
  Query := DMScript.GetQueryMachineQueryByHandle(queryhandle);
  if Query <> nil then
    Result := Query.FHistory
  else
    Result := True;
end;
{ @end $6E6654 }

{ @routine $6E6674 DScriptQueryMachineQuerySetHistory }
procedure DScriptQueryMachineQuerySetHistory(const queryhandle: Integer; const history: Boolean); stdcall;
var
  Query: TXQuery;
begin
  Query := DMScript.GetQueryMachineQueryByHandle(queryhandle);
  if Query <> nil then
    Query.FHistory := history;
end;
{ @end $6E6674 }

{ @routine $6E6694 DScriptQueryMachineQueryGetIcon }
function DScriptQueryMachineQueryGetIcon(const queryhandle: Integer): AnsiString; stdcall;
var
  Query: TXQuery;
begin
  Query := DMScript.GetQueryMachineQueryByHandle(queryhandle);
  if Query <> nil then
    Result := Query.FIcon
  else
    Result := '';
end;
{ @end $6E6694 }

{ @routine $6E66C8 DScriptQueryMachineQuerySetIcon }
procedure DScriptQueryMachineQuerySetIcon(const queryhandle: Integer; const icon: AnsiString); stdcall;
var
  Query: TXQuery;
begin
  Query := DMScript.GetQueryMachineQueryByHandle(queryhandle);
  if Query <> nil then
    Query.FIcon := icon;
end;
{ @end $6E66C8 }

{ @routine $6E66F0 DScriptQueryMachineQueryGetStyle }
function DScriptQueryMachineQueryGetStyle(const queryhandle: Integer): AnsiString; stdcall;
var
  Query: TXQuery;
begin
  Query := DMScript.GetQueryMachineQueryByHandle(queryhandle);
  if Query <> nil then
    Result := Query.FStyle
  else
    Result := '';
end;
{ @end $6E66F0 }

{ @routine $6E6724 DScriptQueryMachineQuerySetStyle }
procedure DScriptQueryMachineQuerySetStyle(const queryhandle: Integer; const style: AnsiString); stdcall;
var
  Query: TXQuery;
begin
  Query := DMScript.GetQueryMachineQueryByHandle(queryhandle);
  if Query <> nil then
    Query.FStyle := style;
end;
{ @end $6E6724 }

{ @routine $6E674C DScriptQueryMachineQueryGetCaption }
function DScriptQueryMachineQueryGetCaption(const queryhandle: Integer): AnsiString; stdcall;
var
  Query: TXQuery;
begin
  Query := DMScript.GetQueryMachineQueryByHandle(queryhandle);
  if Query <> nil then
    Result := Query.FCaption
  else
    Result := '';
end;
{ @end $6E674C }

{ @routine $6E6780 DScriptQueryMachineQueryGetCaptionValue }
function DScriptQueryMachineQueryGetCaptionValue(const queryhandle: Integer): AnsiString; stdcall;
var
  Query: TXQuery;
begin
  Query := DMScript.GetQueryMachineQueryByHandle(queryhandle);
  if Query <> nil then
    Result := Query.GetCaptionValue
  else
    Result := '';
end;
{ @end $6E6780 }

{ @routine $6E67B4 DScriptQueryMachineQuerySetCaption }
procedure DScriptQueryMachineQuerySetCaption(const queryhandle: Integer; const caption: AnsiString); stdcall;
var
  Query: TXQuery;
begin
  Query := DMScript.GetQueryMachineQueryByHandle(queryhandle);
  if Query <> nil then
    Query.FCaption := caption;
end;
{ @end $6E67B4 }

{ @routine $6E67DC DScriptQueryMachineQueryGetBackgroundImage }
function DScriptQueryMachineQueryGetBackgroundImage(const queryhandle: Integer): AnsiString; stdcall;
var
  Query: TXQuery;
begin
  Query := DMScript.GetQueryMachineQueryByHandle(queryhandle);
  if Query <> nil then
    Result := Query.FBackgroundImage
  else
    Result := '';
end;
{ @end $6E67DC }

{ @routine $6E6810 DScriptQueryMachineQuerySetBackgroundImage }
procedure DScriptQueryMachineQuerySetBackgroundImage(const queryhandle: Integer; const backgroundimage: AnsiString); stdcall;
var
  Query: TXQuery;
begin
  Query := DMScript.GetQueryMachineQueryByHandle(queryhandle);
  if Query <> nil then
    Query.FBackgroundImage := backgroundimage;
end;
{ @end $6E6810 }

{ @routine $6E6838 DScriptQueryMachineQueryGetPriority }
function DScriptQueryMachineQueryGetPriority(const queryhandle: Integer): Integer; stdcall;
var
  Query: TXQuery;
begin
  Query := DMScript.GetQueryMachineQueryByHandle(queryhandle);
  if Query <> nil then
    Result := Query.FPriority
  else
    Result := 0;
end;
{ @end $6E6838 }

{ @routine $6E6858 DScriptQueryMachineQuerySetPriority }
procedure DScriptQueryMachineQuerySetPriority(const queryhandle: Integer; const priority: Integer); stdcall;
var
  Query: TXQuery;
begin
  Query := DMScript.GetQueryMachineQueryByHandle(queryhandle);
  if Query <> nil then
    Query.FPriority := priority;
end;
{ @end $6E6858 }

{ @routine $6E6878 DScriptQueryMachineQueryGetOnCreate }
function DScriptQueryMachineQueryGetOnCreate(const queryhandle: Integer): AnsiString; stdcall;
var
  Query: TXQuery;
begin
  Query := DMScript.GetQueryMachineQueryByHandle(queryhandle);
  if Query <> nil then
    Result := Query.FOnCreate
  else
    Result := '';
end;
{ @end $6E6878 }

{ @routine $6E68AC DScriptQueryMachineQuerySetOnCreate }
procedure DScriptQueryMachineQuerySetOnCreate(const queryhandle: Integer; const oncreate: AnsiString); stdcall;
var
  Query: TXQuery;
begin
  Query := DMScript.GetQueryMachineQueryByHandle(queryhandle);
  if Query <> nil then
    Query.FOnCreate := oncreate;
end;
{ @end $6E68AC }

{ @routine $6E68D4 DScriptQueryMachineQueryGetOnParser }
function DScriptQueryMachineQueryGetOnParser(const queryhandle: Integer): AnsiString; stdcall;
var
  Query: TXQuery;
begin
  Query := DMScript.GetQueryMachineQueryByHandle(queryhandle);
  if Query <> nil then
    Result := Query.FOnParser
  else
    Result := '';
end;
{ @end $6E68D4 }

{ @routine $6E6908 DScriptQueryMachineQuerySetOnParser }
procedure DScriptQueryMachineQuerySetOnParser(const queryhandle: Integer; const onparser: AnsiString); stdcall;
var
  Query: TXQuery;
begin
  Query := DMScript.GetQueryMachineQueryByHandle(queryhandle);
  if Query <> nil then
    Query.FOnParser := onparser;
end;
{ @end $6E6908 }

{ @routine $6E6930 DScriptQueryMachineQueryGetOnClose }
function DScriptQueryMachineQueryGetOnClose(const queryhandle: Integer): AnsiString; stdcall;
var
  Query: TXQuery;
begin
  Query := DMScript.GetQueryMachineQueryByHandle(queryhandle);
  if Query <> nil then
    Result := Query.FOnClose
  else
    Result := '';
end;
{ @end $6E6930 }

{ @routine $6E6964 DScriptQueryMachineQuerySetOnClose }
procedure DScriptQueryMachineQuerySetOnClose(const queryhandle: Integer; const onclose: AnsiString); stdcall;
var
  Query: TXQuery;
begin
  Query := DMScript.GetQueryMachineQueryByHandle(queryhandle);
  if Query <> nil then
    Query.FOnClose := onclose;
end;
{ @end $6E6964 }

{ @routine $6E698C DScriptQueryMachineQueryGetOnProgress }
function DScriptQueryMachineQueryGetOnProgress(const queryhandle: Integer): AnsiString; stdcall;
var
  Query: TXQuery;
begin
  Query := DMScript.GetQueryMachineQueryByHandle(queryhandle);
  if Query <> nil then
    Result := Query.FOnProgress
  else
    Result := '';
end;
{ @end $6E698C }

{ @routine $6E69C0 DScriptQueryMachineQuerySetOnProgress }
procedure DScriptQueryMachineQuerySetOnProgress(const queryhandle: Integer; const onprogress: AnsiString); stdcall;
var
  Query: TXQuery;
begin
  Query := DMScript.GetQueryMachineQueryByHandle(queryhandle);
  if Query <> nil then
    Query.FOnProgress := onprogress;
end;
{ @end $6E69C0 }

{ @routine $6E69E8 DScriptQueryMachineQueryGetEnable }
function DScriptQueryMachineQueryGetEnable(const queryhandle: Integer): Boolean; stdcall;
var
  Query: TXQuery;
begin
  Query := DMScript.GetQueryMachineQueryByHandle(queryhandle);
  if Query <> nil then
    Result := Query.FEnable
  else
    Result := False;
end;
{ @end $6E69E8 }

{ @routine $6E6A08 DScriptQueryMachineQuerySetEnable }
procedure DScriptQueryMachineQuerySetEnable(const queryhandle: Integer; const enable: Boolean); stdcall;
var
  Query: TXQuery;
begin
  Query := DMScript.GetQueryMachineQueryByHandle(queryhandle);
  if Query <> nil then
    Query.FEnable := enable;
end;
{ @end $6E6A08 }

{ @routine $6E6A28 DScriptQueryMachineQueryGetVisible }
function DScriptQueryMachineQueryGetVisible(const queryhandle: Integer): Boolean; stdcall;
var
  Query: TXQuery;
begin
  Query := DMScript.GetQueryMachineQueryByHandle(queryhandle);
  if Query <> nil then
    Result := Query.FVisible
  else
    Result := False;
end;
{ @end $6E6A28 }

{ @routine $6E6A48 DScriptQueryMachineQuerySetVisible }
procedure DScriptQueryMachineQuerySetVisible(const queryhandle: Integer; const visible: Boolean); stdcall;
var
  Query: TXQuery;
begin
  Query := DMScript.GetQueryMachineQueryByHandle(queryhandle);
  if Query <> nil then
    Query.FVisible := visible;
end;
{ @end $6E6A48 }

{ @routine $6E6A68 DScriptQueryMachineQueryGetUnique }
function DScriptQueryMachineQueryGetUnique(const queryhandle: Integer): Boolean; stdcall;
var
  Query: TXQuery;
begin
  Query := DMScript.GetQueryMachineQueryByHandle(queryhandle);
  if Query <> nil then
    Result := Query.FUnique
  else
    Result := False;
end;
{ @end $6E6A68 }

{ @routine $6E6A88 DScriptQueryMachineQuerySetUnique }
procedure DScriptQueryMachineQuerySetUnique(const queryhandle: Integer; const unique: Boolean); stdcall;
var
  Query: TXQuery;
begin
  Query := DMScript.GetQueryMachineQueryByHandle(queryhandle);
  if Query <> nil then
    Query.FUnique := unique;
end;
{ @end $6E6A88 }

{ @routine $6E6AA8 DScriptQueryMachineQueryGetUniqueEnable }
function DScriptQueryMachineQueryGetUniqueEnable(const queryhandle: Integer): Boolean; stdcall;
var
  Query: TXQuery;
begin
  Query := DMScript.GetQueryMachineQueryByHandle(queryhandle);
  if Query <> nil then
    Result := Query.FUniqueEnable
  else
    Result := False;
end;
{ @end $6E6AA8 }

{ @routine $6E6AC8 DScriptQueryMachineQuerySetUniqueEnable }
procedure DScriptQueryMachineQuerySetUniqueEnable(const queryhandle: Integer; const uniqueenable: Boolean); stdcall;
var
  Query: TXQuery;
begin
  Query := DMScript.GetQueryMachineQueryByHandle(queryhandle);
  if Query <> nil then
    Query.FUniqueEnable := uniqueenable;
end;
{ @end $6E6AC8 }

{ @routine $6E6AE8 DScriptQueryMachineQueryGetCustomParserHandle }
function DScriptQueryMachineQueryGetCustomParserHandle(const queryhandle: Integer): Integer; stdcall;
var
  Query: TXQuery;
begin
  Query := DMScript.GetQueryMachineQueryByHandle(queryhandle);
  if Query <> nil then
    Result := QueryObjToScriptHandle(Query.FCustomParser)
  else
    Result := 0;
end;
{ @end $6E6AE8 }

{ @routine $6E6B08 DScriptQueryMachineResultsGetQuery }
function DScriptQueryMachineResultsGetQuery(const resultshandle: Integer): Integer; stdcall;
var
  QueryResults: TXResults;
begin
  QueryResults := DMScript.GetQueryMachineResultsByHandle(resultshandle);
  if QueryResults <> nil then
    Result := QueryObjToScriptHandle(QueryResults.FQuery)
  else
    Result := 0;
end;
{ @end $6E6B08 }

{ @routine $6E6B28 DScriptQueryMachineResultsAssign }
procedure DScriptQueryMachineResultsAssign(const resultshandle, sourceresultshandle: Integer); stdcall;
var
  Results: TXResults;
  Source: TXResults;
begin
  Results := DMScript.GetQueryMachineResultsByHandle(resultshandle);
  Source := DMScript.GetQueryMachineResultsByHandle(sourceresultshandle);
  if (Results <> nil) and (Source <> nil) then
    Results.Assign(Source);
end;
{ @end $6E6B28 }

{ @routine $6E6B60 DScriptQueryMachineResultsAdd }
function DScriptQueryMachineResultsAdd(const resultshandle: Integer): Integer; stdcall;
var
  Results: TXResults;
begin
  Results := DMScript.GetQueryMachineResultsByHandle(resultshandle);
  if Results <> nil then
    Result := QueryObjToScriptHandle(Results.Add)
  else
    Result := 0;
end;
{ @end $6E6B60 }

{ @routine $6E6B88 DScriptQueryMachineResultsDelete }
procedure DScriptQueryMachineResultsDelete(const resultshandle, index: Integer); stdcall;
var
  QueryResults: TXResults;
begin
  QueryResults := DMScript.GetQueryMachineResultsByHandle(resultshandle);
  if QueryResults <> nil then
  begin
    {$IFDEF CPUX86_64}{$IFDEF FPC}
    UnregisterQueryResultObj(QueryResults.Get(index));
    {$ENDIF}{$ENDIF}
    QueryResults.Delete(index);
  end;
end;
{ @end $6E6B88 }

{ @routine $6E6BA8 DScriptQueryMachineResultsInsert }
function DScriptQueryMachineResultsInsert(const resultshandle, index: Integer): Integer; stdcall;
var
  Results: TXResults;
begin
  Results := DMScript.GetQueryMachineResultsByHandle(resultshandle);
  if Results <> nil then
    Result := QueryObjToScriptHandle(Results.Insert(index))
  else
    Result := 0;
end;
{ @end $6E6BA8 }

{ @routine $6E6BD4 DScriptQueryMachineResultsRemove }
function DScriptQueryMachineResultsRemove(const resultshandle, resulthandle: Integer): Integer; stdcall;
var
  Results: TXResults;
  QueryResult: TXResult;
begin
  Results := DMScript.GetQueryMachineResultsByHandle(resultshandle);
  QueryResult := DMScript.GetQueryMachineResultByHandle(resulthandle);
  if (Results <> nil) and (QueryResult <> nil) then
  begin
    {$IFDEF CPUX86_64}{$IFDEF FPC}
    UnregisterQueryResultObj(QueryResult);
    {$ENDIF}{$ENDIF}
    Result := Results.Remove(QueryResult);
  end
  else
    Result := -1;
end;
{ @end $6E6BD4 }

{ @routine $6E6C10 DScriptQueryMachineResultsCount }
function DScriptQueryMachineResultsCount(const resultshandle: Integer): Integer; stdcall;
var
  QueryResults: TXResults;
begin
  QueryResults := DMScript.GetQueryMachineResultsByHandle(resultshandle);
  if QueryResults <> nil then
    Result := QueryResults.Count
  else
    Result := 0;
end;
{ @end $6E6C10 }

{ @routine $6E6C34 DScriptQueryMachineResultsClear }
procedure DScriptQueryMachineResultsClear(const resultshandle: Integer); stdcall;
var
  QueryResults: TXResults;
  {$IFDEF CPUX86_64}{$IFDEF FPC}
  I: Integer;
  {$ENDIF}{$ENDIF}
begin
  QueryResults := DMScript.GetQueryMachineResultsByHandle(resultshandle);
  if QueryResults <> nil then
  begin
    {$IFDEF CPUX86_64}{$IFDEF FPC}
    for I := QueryResults.Count - 1 downto 0 do
      UnregisterQueryResultObj(QueryResults.Get(I));
    {$ENDIF}{$ENDIF}
    QueryResults.Clear;
  end;
end;
{ @end $6E6C34 }

{ @routine $6E6C54 DScriptQueryMachineResultsIndexOfByHandle }
function DScriptQueryMachineResultsIndexOfByHandle(const resultshandle, resulthandle: Integer): Integer; stdcall;
var
  Results: TXResults;
  QueryResult: TXResult;
begin
  Results := DMScript.GetQueryMachineResultsByHandle(resultshandle);
  QueryResult := DMScript.GetQueryMachineResultByHandle(resulthandle);
  if (Results <> nil) and (QueryResult <> nil) then
    Result := Results.IndexOf(QueryResult)
  else
    Result := -1;
end;
{ @end $6E6C54 }

{ @routine $6E6C90 DScriptQueryMachineResultsIndexOfByID }
function DScriptQueryMachineResultsIndexOfByID(const resultshandle: Integer; const cid: AnsiString): Integer; stdcall;
var
  QueryResults: TXResults;
begin
  QueryResults := DMScript.GetQueryMachineResultsByHandle(resultshandle);
  if QueryResults <> nil then
    Result := QueryResults.IndexOf(cid)
  else
    Result := -1;
end;
{ @end $6E6C90 }

{ @routine $6E6CB8 DScriptQueryMachineResultsGetByIndex }
function DScriptQueryMachineResultsGetByIndex(const resultshandle, index: Integer): Integer; stdcall;
var
  Results: TXResults;
begin
  Results := DMScript.GetQueryMachineResultsByHandle(resultshandle);
  if Results <> nil then
    Result := QueryObjToScriptHandle(Results.Get(index))
  else
    Result := 0;
end;
{ @end $6E6CB8 }

{ @routine $6E6CE4 DScriptQueryMachineResultsGetByID }
function DScriptQueryMachineResultsGetByID(const resultshandle: Integer; const cid: AnsiString): Integer; stdcall;
var
  Results: TXResults;
begin
  Results := DMScript.GetQueryMachineResultsByHandle(resultshandle);
  if Results <> nil then
    Result := QueryObjToScriptHandle(Results.Get(cid))
  else
    Result := 0;
end;
{ @end $6E6CE4 }

{ @routine $6E6D10 DScriptQueryMachineResultsGetOrAddByID }
function DScriptQueryMachineResultsGetOrAddByID(const resultshandle: Integer; const cid: AnsiString): Integer; stdcall;
var
  Results: TXResults;
begin
  Results := DMScript.GetQueryMachineResultsByHandle(resultshandle);
  if Results <> nil then
    Result := QueryObjToScriptHandle(Results.GetOrAdd(cid))
  else
    Result := 0;
end;
{ @end $6E6D10 }

{ @routine $6E6D3C DScriptQueryMachineResultGetResults }
function DScriptQueryMachineResultGetResults(const resulthandle: Integer): Integer; stdcall;
var
  QueryResult: TXResult;
begin
  QueryResult := DMScript.GetQueryMachineResultByHandle(resulthandle);
  if QueryResult <> nil then
    Result := QueryObjToScriptHandle(QueryResult.FResults)
  else
    Result := 0;
end;
{ @end $6E6D3C }

{ @routine $6E6D5C DScriptQueryMachineResultGetQuery }
function DScriptQueryMachineResultGetQuery(const resulthandle: Integer): Integer; stdcall;
var
  QueryResult: TXResult;
begin
  QueryResult := DMScript.GetQueryMachineResultByHandle(resulthandle);
  if QueryResult <> nil then
    Result := QueryObjToScriptHandle(QueryResult.GetQuery)
  else
    Result := 0;
end;
{ @end $6E6D5C }

{ @routine $6E6D84 DScriptQueryMachineResultAssign }
procedure DScriptQueryMachineResultAssign(const resulthandle, sourceresulthandle: Integer); stdcall;
var
  QueryResult: TXResult;
  Source: TXResult;
begin
  QueryResult := DMScript.GetQueryMachineResultByHandle(resulthandle);
  Source := DMScript.GetQueryMachineResultByHandle(sourceresulthandle);
  if (QueryResult <> nil) and (Source <> nil) then
    QueryResult.Assign(Source);
end;
{ @end $6E6D84 }

{ @routine $6E6DBC DScriptQueryMachineResultExecuteState }
procedure DScriptQueryMachineResultExecuteState(const resulthandle: Integer; const state: AnsiString; const execevent: AnsiString); stdcall;
var
  EventKind: TQueryOnEvent;
  QueryResult: TXResult;
begin
  EventKind := TQueryOnEvent(GetEnumByName(cTQueryOnEvent, execevent, Ord(qoeNone)));
  QueryResult := DMScript.GetQueryMachineResultByHandle(resulthandle);
  if QueryResult <> nil then
    QueryResult.ExecuteState(state, EventKind);
end;
{ @end $6E6DBC }

{ @routine $6E6DF8 DScriptQueryMachineResultDoParserExecute }
procedure DScriptQueryMachineResultDoParserExecute(const resulthandle: Integer); stdcall;
var
  QueryResult: TXResult;
begin
  QueryResult := DMScript.GetQueryMachineResultByHandle(resulthandle);
  if QueryResult <> nil then
    QueryResult.DoParserExecute;
end;
{ @end $6E6DF8 }

{ @routine $6E6E18 DScriptQueryMachineResultDoCreateExecute }
procedure DScriptQueryMachineResultDoCreateExecute(const resulthandle: Integer); stdcall;
var
  QueryResult: TXResult;
begin
  QueryResult := DMScript.GetQueryMachineResultByHandle(resulthandle);
  if QueryResult <> nil then
    QueryResult.DoCreateExecute;
end;
{ @end $6E6E18 }

{ @routine $6E6E38 DScriptQueryMachineResultDoSelectExecute }
procedure DScriptQueryMachineResultDoSelectExecute(const resulthandle: Integer); stdcall;
var
  QueryResult: TXResult;
begin
  QueryResult := DMScript.GetQueryMachineResultByHandle(resulthandle);
  if QueryResult <> nil then
    QueryResult.DoSelectExecute;
end;
{ @end $6E6E38 }

{ @routine $6E6E58 DScriptQueryMachineResultDoTargetCollideExecute }
procedure DScriptQueryMachineResultDoTargetCollideExecute(const resulthandle: Integer); stdcall;
var
  QueryResult: TXResult;
begin
  QueryResult := DMScript.GetQueryMachineResultByHandle(resulthandle);
  if QueryResult <> nil then
    QueryResult.DoTargetCollideExecute;
end;
{ @end $6E6E58 }

{ @routine $6E6E78 DScriptQueryMachineResultDoTargetUncollideExecute }
procedure DScriptQueryMachineResultDoTargetUncollideExecute(const resulthandle: Integer); stdcall;
var
  QueryResult: TXResult;
begin
  QueryResult := DMScript.GetQueryMachineResultByHandle(resulthandle);
  if QueryResult <> nil then
    QueryResult.DoTargetUncollideExecute;
end;
{ @end $6E6E78 }

{ @routine $6E6E98 DScriptQueryMachineResultGetID }
function DScriptQueryMachineResultGetID(const resulthandle: Integer): AnsiString; stdcall;
var
  QueryResult: TXResult;
begin
  QueryResult := DMScript.GetQueryMachineResultByHandle(resulthandle);
  if QueryResult <> nil then
    Result := QueryResult.FID
  else
    Result := '';
end;
{ @end $6E6E98 }

{ @routine $6E6ECC DScriptQueryMachineResultSetID }
procedure DScriptQueryMachineResultSetID(const resulthandle: Integer; const cid: AnsiString); stdcall;
var
  QueryResult: TXResult;
begin
  QueryResult := DMScript.GetQueryMachineResultByHandle(resulthandle);
  if QueryResult <> nil then
    QueryResult.FID := cid;
end;
{ @end $6E6ECC }

{ @routine $6E6EF4 DScriptQueryMachineResultGetTable }
function DScriptQueryMachineResultGetTable(const resulthandle: Integer): AnsiString; stdcall;
var
  QueryResult: TXResult;
begin
  QueryResult := DMScript.GetQueryMachineResultByHandle(resulthandle);
  if QueryResult <> nil then
    Result := QueryResult.FTable
  else
    Result := '';
end;
{ @end $6E6EF4 }

{ @routine $6E6F28 DScriptQueryMachineResultSetTable }
procedure DScriptQueryMachineResultSetTable(const resulthandle: Integer; const table: AnsiString); stdcall;
var
  QueryResult: TXResult;
begin
  QueryResult := DMScript.GetQueryMachineResultByHandle(resulthandle);
  if QueryResult <> nil then
    QueryResult.FTable := table;
end;
{ @end $6E6F28 }

{ @routine $6E6F50 DScriptQueryMachineResultGetKey }
function DScriptQueryMachineResultGetKey(const resulthandle: Integer): AnsiString; stdcall;
var
  QueryResult: TXResult;
begin
  QueryResult := DMScript.GetQueryMachineResultByHandle(resulthandle);
  if QueryResult <> nil then
    Result := QueryResult.FKey
  else
    Result := '';
end;
{ @end $6E6F50 }

{ @routine $6E6F84 DScriptQueryMachineResultGetKeyValue }
function DScriptQueryMachineResultGetKeyValue(const resulthandle: Integer): AnsiString; stdcall;
var
  QueryResult: TXResult;
begin
  QueryResult := DMScript.GetQueryMachineResultByHandle(resulthandle);
  if QueryResult <> nil then
    Result := QueryResult.GetKeyValue
  else
    Result := '';
end;
{ @end $6E6F84 }

{ @routine $6E6FB8 DScriptQueryMachineResultSetKey }
procedure DScriptQueryMachineResultSetKey(const resulthandle: Integer; const key: AnsiString); stdcall;
var
  QueryResult: TXResult;
begin
  QueryResult := DMScript.GetQueryMachineResultByHandle(resulthandle);
  if QueryResult <> nil then
    QueryResult.FKey := key;
end;
{ @end $6E6FB8 }

{ @routine $6E6FE0 DScriptQueryMachineResultGetEnable }
function DScriptQueryMachineResultGetEnable(const resulthandle: Integer): Boolean; stdcall;
var
  QueryResult: TXResult;
begin
  QueryResult := DMScript.GetQueryMachineResultByHandle(resulthandle);
  if QueryResult <> nil then
    Result := QueryResult.FEnable
  else
    Result := False;
end;
{ @end $6E6FE0 }

{ @routine $6E7000 DScriptQueryMachineResultSetEnable }
procedure DScriptQueryMachineResultSetEnable(const resulthandle: Integer; const enable: Boolean); stdcall;
var
  QueryResult: TXResult;
begin
  QueryResult := DMScript.GetQueryMachineResultByHandle(resulthandle);
  if QueryResult <> nil then
    QueryResult.FEnable := enable;
end;
{ @end $6E7000 }

{ @routine $6E7020 DScriptQueryMachineResultGetVisible }
function DScriptQueryMachineResultGetVisible(const resulthandle: Integer): Boolean; stdcall;
var
  QueryResult: TXResult;
begin
  QueryResult := DMScript.GetQueryMachineResultByHandle(resulthandle);
  if QueryResult <> nil then
    Result := QueryResult.FVisible
  else
    Result := False;
end;
{ @end $6E7020 }

{ @routine $6E7040 DScriptQueryMachineResultSetVisible }
procedure DScriptQueryMachineResultSetVisible(const resulthandle: Integer; const visible: Boolean); stdcall;
var
  QueryResult: TXResult;
begin
  QueryResult := DMScript.GetQueryMachineResultByHandle(resulthandle);
  if QueryResult <> nil then
    QueryResult.FVisible := visible;
end;
{ @end $6E7040 }

{ @routine $6E7060 DScriptQueryMachineResultGetNextQuery }
function DScriptQueryMachineResultGetNextQuery(const resulthandle: Integer): AnsiString; stdcall;
var
  QueryResult: TXResult;
begin
  QueryResult := DMScript.GetQueryMachineResultByHandle(resulthandle);
  if QueryResult <> nil then
    Result := QueryResult.FNextQuery
  else
    Result := '';
end;
{ @end $6E7060 }

{ @routine $6E7094 DScriptQueryMachineResultSetNextQuery }
procedure DScriptQueryMachineResultSetNextQuery(const resulthandle: Integer; const nextQuery: AnsiString); stdcall;
var
  QueryResult: TXResult;
begin
  QueryResult := DMScript.GetQueryMachineResultByHandle(resulthandle);
  if QueryResult <> nil then
    QueryResult.FNextQuery := nextQuery;
end;
{ @end $6E7094 }

{ @routine $6E70BC DScriptQueryMachineResultGetIcon }
function DScriptQueryMachineResultGetIcon(const resulthandle: Integer): AnsiString; stdcall;
var
  QueryResult: TXResult;
begin
  QueryResult := DMScript.GetQueryMachineResultByHandle(resulthandle);
  if QueryResult <> nil then
    Result := QueryResult.FIcon
  else
    Result := '';
end;
{ @end $6E70BC }

{ @routine $6E70F0 DScriptQueryMachineResultSetIcon }
procedure DScriptQueryMachineResultSetIcon(const resulthandle: Integer; const icon: AnsiString); stdcall;
var
  QueryResult: TXResult;
begin
  QueryResult := DMScript.GetQueryMachineResultByHandle(resulthandle);
  if QueryResult <> nil then
    QueryResult.FIcon := icon;
end;
{ @end $6E70F0 }

{ @routine $6E7118 DScriptQueryMachineResultGetStyle }
function DScriptQueryMachineResultGetStyle(const resulthandle: Integer): AnsiString; stdcall;
var
  QueryResult: TXResult;
begin
  QueryResult := DMScript.GetQueryMachineResultByHandle(resulthandle);
  if QueryResult <> nil then
    Result := QueryResult.FStyle
  else
    Result := '';
end;
{ @end $6E7118 }

{ @routine $6E714C DScriptQueryMachineResultSetStyle }
procedure DScriptQueryMachineResultSetStyle(const resulthandle: Integer; const style: AnsiString); stdcall;
var
  QueryResult: TXResult;
begin
  QueryResult := DMScript.GetQueryMachineResultByHandle(resulthandle);
  if QueryResult <> nil then
    QueryResult.FStyle := style;
end;
{ @end $6E714C }

{ @routine $6E7174 DScriptQueryMachineResultGetOnParser }
function DScriptQueryMachineResultGetOnParser(const resulthandle: Integer): AnsiString; stdcall;
var
  QueryResult: TXResult;
begin
  QueryResult := DMScript.GetQueryMachineResultByHandle(resulthandle);
  if QueryResult <> nil then
    Result := QueryResult.FOnParser
  else
    Result := '';
end;
{ @end $6E7174 }

{ @routine $6E71A8 DScriptQueryMachineResultSetOnParser }
procedure DScriptQueryMachineResultSetOnParser(const resulthandle: Integer; const onparser: AnsiString); stdcall;
var
  QueryResult: TXResult;
begin
  QueryResult := DMScript.GetQueryMachineResultByHandle(resulthandle);
  if QueryResult <> nil then
    QueryResult.FOnParser := onparser;
end;
{ @end $6E71A8 }

{ @routine $6E71D0 DScriptQueryMachineResultGetOnCreate }
function DScriptQueryMachineResultGetOnCreate(const resulthandle: Integer): AnsiString; stdcall;
var
  QueryResult: TXResult;
begin
  QueryResult := DMScript.GetQueryMachineResultByHandle(resulthandle);
  if QueryResult <> nil then
    Result := QueryResult.FOnCreate
  else
    Result := '';
end;
{ @end $6E71D0 }

{ @routine $6E7204 DScriptQueryMachineResultSetOnCreate }
procedure DScriptQueryMachineResultSetOnCreate(const resulthandle: Integer; const oncreate: AnsiString); stdcall;
var
  QueryResult: TXResult;
begin
  QueryResult := DMScript.GetQueryMachineResultByHandle(resulthandle);
  if QueryResult <> nil then
    QueryResult.FOnCreate := oncreate;
end;
{ @end $6E7204 }

{ @routine $6E722C DScriptQueryMachineResultGetOnSelect }
function DScriptQueryMachineResultGetOnSelect(const resulthandle: Integer): AnsiString; stdcall;
var
  QueryResult: TXResult;
begin
  QueryResult := DMScript.GetQueryMachineResultByHandle(resulthandle);
  if QueryResult <> nil then
    Result := QueryResult.FOnSelect
  else
    Result := '';
end;
{ @end $6E722C }

{ @routine $6E7260 DScriptQueryMachineResultSetOnSelect }
procedure DScriptQueryMachineResultSetOnSelect(const resulthandle: Integer; const onselect: AnsiString); stdcall;
var
  QueryResult: TXResult;
begin
  QueryResult := DMScript.GetQueryMachineResultByHandle(resulthandle);
  if QueryResult <> nil then
    QueryResult.FOnSelect := onselect;
end;
{ @end $6E7260 }

{ @routine $6E7288 DScriptQueryMachineResultGetTagInteger }
function DScriptQueryMachineResultGetTagInteger(const resulthandle: Integer): Integer; stdcall;
var
  QueryResult: TXResult;
begin
  QueryResult := DMScript.GetQueryMachineResultByHandle(resulthandle);
  if QueryResult <> nil then
    Result := QueryResult.FTagInteger
  else
    Result := 0;
end;
{ @end $6E7288 }

{ @routine $6E72A8 DScriptQueryMachineResultSetTagInteger }
procedure DScriptQueryMachineResultSetTagInteger(const resulthandle: Integer; const taginteger: Integer); stdcall;
var
  QueryResult: TXResult;
begin
  QueryResult := DMScript.GetQueryMachineResultByHandle(resulthandle);
  if QueryResult <> nil then
    QueryResult.FTagInteger := taginteger;
end;
{ @end $6E72A8 }

{ @routine $6E72C8 DScriptQueryMachineResultGetTagString }
function DScriptQueryMachineResultGetTagString(const resulthandle: Integer): AnsiString; stdcall;
var
  QueryResult: TXResult;
begin
  QueryResult := DMScript.GetQueryMachineResultByHandle(resulthandle);
  if QueryResult <> nil then
    Result := QueryResult.FTagString
  else
    Result := '';
end;
{ @end $6E72C8 }

{ @routine $6E72FC DScriptQueryMachineResultSetTagString }
procedure DScriptQueryMachineResultSetTagString(const resulthandle: Integer; const tagstring: AnsiString); stdcall;
var
  QueryResult: TXResult;
begin
  QueryResult := DMScript.GetQueryMachineResultByHandle(resulthandle);
  if QueryResult <> nil then
    QueryResult.FTagString := tagstring;
end;
{ @end $6E72FC }

{ @routine $6E7324 DScriptQueryMachineResultGetTagFloat }
function DScriptQueryMachineResultGetTagFloat(const resulthandle: Integer): Single; stdcall;
var
  QueryResult: TXResult;
begin
  QueryResult := DMScript.GetQueryMachineResultByHandle(resulthandle);
  if QueryResult <> nil then
    Result := QueryResult.FTagFloat
  else
    Result := 0;
end;
{ @end $6E7324 }

{ @routine $6E7350 DScriptQueryMachineResultSetTagFloat }
procedure DScriptQueryMachineResultSetTagFloat(const resulthandle: Integer; const tagfloat: Single); stdcall;
var
  QueryResult: TXResult;
begin
  QueryResult := DMScript.GetQueryMachineResultByHandle(resulthandle);
  if QueryResult <> nil then
    QueryResult.FTagFloat := tagfloat;
end;
{ @end $6E7350 }

{ @routine $6E7370 DScriptQueryMachineResultGetTargetObject }
function DScriptQueryMachineResultGetTargetObject(const resulthandle: Integer): AnsiString; stdcall;
var
  QueryResult: TXResult;
begin
  QueryResult := DMScript.GetQueryMachineResultByHandle(resulthandle);
  if QueryResult <> nil then
    Result := QueryResult.FTargetObject
  else
    Result := '';
end;
{ @end $6E7370 }

{ @routine $6E73A4 DScriptQueryMachineResultSetTargetObject }
procedure DScriptQueryMachineResultSetTargetObject(const resulthandle: Integer; const targetobject: AnsiString); stdcall;
var
  QueryResult: TXResult;
begin
  QueryResult := DMScript.GetQueryMachineResultByHandle(resulthandle);
  if QueryResult <> nil then
    QueryResult.FTargetObject := targetobject;
end;
{ @end $6E73A4 }

{ @routine $6E73CC DScriptQueryMachineResultGetTargetUniqID }
function DScriptQueryMachineResultGetTargetUniqID(const resulthandle: Integer): Integer; stdcall;
var
  QueryResult: TXResult;
begin
  QueryResult := DMScript.GetQueryMachineResultByHandle(resulthandle);
  if QueryResult <> nil then
    Result := QueryResult.FTargetUniqID
  else
    Result := 0;
end;
{ @end $6E73CC }

{ @routine $6E73EC DScriptQueryMachineResultSetTargetUniqID }
procedure DScriptQueryMachineResultSetTargetUniqID(const resulthandle: Integer; const targetuniqid: Integer); stdcall;
var
  QueryResult: TXResult;
begin
  QueryResult := DMScript.GetQueryMachineResultByHandle(resulthandle);
  if QueryResult <> nil then
    QueryResult.FTargetUniqID := targetuniqid;
end;
{ @end $6E73EC }

{ @routine $6E740C DScriptQueryMachineResultGetTargetPlayerName }
function DScriptQueryMachineResultGetTargetPlayerName(const resulthandle: Integer): AnsiString; stdcall;
var
  QueryResult: TXResult;
begin
  QueryResult := DMScript.GetQueryMachineResultByHandle(resulthandle);
  if QueryResult <> nil then
    Result := QueryResult.FTargetPlayerName
  else
    Result := '';
end;
{ @end $6E740C }

{ @routine $6E7440 DScriptQueryMachineResultSetTargetPlayerName }
procedure DScriptQueryMachineResultSetTargetPlayerName(const resulthandle: Integer; const targetplayername: AnsiString); stdcall;
var
  QueryResult: TXResult;
begin
  QueryResult := DMScript.GetQueryMachineResultByHandle(resulthandle);
  if QueryResult <> nil then
    QueryResult.FTargetPlayerName := targetplayername;
end;
{ @end $6E7440 }

{ @routine $6E7468 DScriptQueryMachineResultGetTargetCustomName }
function DScriptQueryMachineResultGetTargetCustomName(const resulthandle: Integer): AnsiString; stdcall;
var
  QueryResult: TXResult;
begin
  QueryResult := DMScript.GetQueryMachineResultByHandle(resulthandle);
  if QueryResult <> nil then
    Result := QueryResult.FTargetCustomName
  else
    Result := '';
end;
{ @end $6E7468 }

{ @routine $6E749C DScriptQueryMachineResultSetTargetCustomName }
procedure DScriptQueryMachineResultSetTargetCustomName(const resulthandle: Integer; const targetcustomname: AnsiString); stdcall;
var
  QueryResult: TXResult;
begin
  QueryResult := DMScript.GetQueryMachineResultByHandle(resulthandle);
  if QueryResult <> nil then
    QueryResult.FTargetCustomName := targetcustomname;
end;
{ @end $6E749C }

{ @routine $6E74C4 DScriptQueryMachineResultGetTargetQueryID }
function DScriptQueryMachineResultGetTargetQueryID(const resulthandle: Integer): AnsiString; stdcall;
var
  QueryResult: TXResult;
begin
  QueryResult := DMScript.GetQueryMachineResultByHandle(resulthandle);
  if QueryResult <> nil then
    Result := QueryResult.FTargetQueryID
  else
    Result := '';
end;
{ @end $6E74C4 }

{ @routine $6E74F8 DScriptQueryMachineResultSetTargetQueryID }
procedure DScriptQueryMachineResultSetTargetQueryID(const resulthandle: Integer; const targetqueryid: AnsiString); stdcall;
var
  QueryResult: TXResult;
begin
  QueryResult := DMScript.GetQueryMachineResultByHandle(resulthandle);
  if QueryResult <> nil then
    QueryResult.FTargetQueryID := targetqueryid;
end;
{ @end $6E74F8 }

{ @routine $6E7520 DScriptQueryMachineResultGetTargetMarkerID }
function DScriptQueryMachineResultGetTargetMarkerID(const resulthandle: Integer): Integer; stdcall;
var
  QueryResult: TXResult;
begin
  QueryResult := DMScript.GetQueryMachineResultByHandle(resulthandle);
  if QueryResult <> nil then
    Result := QueryResult.FTargetMarkerID
  else
    Result := 0;
end;
{ @end $6E7520 }

{ @routine $6E7540 DScriptQueryMachineResultSetTargetMarkerID }
procedure DScriptQueryMachineResultSetTargetMarkerID(const resulthandle: Integer; const targetmarkerid: Integer); stdcall;
var
  QueryResult: TXResult;
begin
  QueryResult := DMScript.GetQueryMachineResultByHandle(resulthandle);
  if QueryResult <> nil then
    QueryResult.FTargetMarkerID := targetmarkerid;
end;
{ @end $6E7540 }

{ @routine $6E7560 DScriptQueryMachineResultGetTargetDoCollide }
function DScriptQueryMachineResultGetTargetDoCollide(const resulthandle: Integer): Boolean; stdcall;
var
  QueryResult: TXResult;
begin
  QueryResult := DMScript.GetQueryMachineResultByHandle(resulthandle);
  if QueryResult <> nil then
    Result := QueryResult.FTargetDoCollide
  else
    Result := False;
end;
{ @end $6E7560 }

{ @routine $6E7580 DScriptQueryMachineResultSetTargetDoCollide }
procedure DScriptQueryMachineResultSetTargetDoCollide(const resulthandle: Integer; const targetdocollide: Boolean); stdcall;
var
  QueryResult: TXResult;
begin
  QueryResult := DMScript.GetQueryMachineResultByHandle(resulthandle);
  if QueryResult <> nil then
    QueryResult.FTargetDoCollide := targetdocollide;
end;
{ @end $6E7580 }

{ @routine $6E75A0 DScriptQueryMachineResultGetTargetDoUncollide }
function DScriptQueryMachineResultGetTargetDoUncollide(const resulthandle: Integer): Boolean; stdcall;
var
  QueryResult: TXResult;
begin
  QueryResult := DMScript.GetQueryMachineResultByHandle(resulthandle);
  if QueryResult <> nil then
    Result := QueryResult.FTargetDoUncollide
  else
    Result := False;
end;
{ @end $6E75A0 }

{ @routine $6E75C0 DScriptQueryMachineResultSetTargetDoUncollide }
procedure DScriptQueryMachineResultSetTargetDoUncollide(const resulthandle: Integer; const targetdouncollide: Boolean); stdcall;
var
  QueryResult: TXResult;
begin
  QueryResult := DMScript.GetQueryMachineResultByHandle(resulthandle);
  if QueryResult <> nil then
    QueryResult.FTargetDoUncollide := targetdouncollide;
end;
{ @end $6E75C0 }

{ @routine $6E75E0 DScriptQueryMachineResultGetTargetOnCollide }
function DScriptQueryMachineResultGetTargetOnCollide(const resulthandle: Integer): AnsiString; stdcall;
var
  QueryResult: TXResult;
begin
  QueryResult := DMScript.GetQueryMachineResultByHandle(resulthandle);
  if QueryResult <> nil then
    Result := QueryResult.FTargetOnCollide
  else
    Result := '';
end;
{ @end $6E75E0 }

{ @routine $6E7614 DScriptQueryMachineResultSetTargetOnCollide }
procedure DScriptQueryMachineResultSetTargetOnCollide(const resulthandle: Integer; const targetoncollide: AnsiString); stdcall;
var
  QueryResult: TXResult;
begin
  QueryResult := DMScript.GetQueryMachineResultByHandle(resulthandle);
  if QueryResult <> nil then
    QueryResult.FTargetOnCollide := targetoncollide;
end;
{ @end $6E7614 }

{ @routine $6E763C DScriptQueryMachineResultGetTargetOnUncollide }
function DScriptQueryMachineResultGetTargetOnUncollide(const resulthandle: Integer): AnsiString; stdcall;
var
  QueryResult: TXResult;
begin
  QueryResult := DMScript.GetQueryMachineResultByHandle(resulthandle);
  if QueryResult <> nil then
    Result := QueryResult.FTargetOnUncollide
  else
    Result := '';
end;
{ @end $6E763C }

{ @routine $6E7670 DScriptQueryMachineResultSetTargetOnUncollide }
procedure DScriptQueryMachineResultSetTargetOnUncollide(const resulthandle: Integer; const targetonuncollide: AnsiString); stdcall;
var
  QueryResult: TXResult;
begin
  QueryResult := DMScript.GetQueryMachineResultByHandle(resulthandle);
  if QueryResult <> nil then
    QueryResult.FTargetOnUncollide := targetonuncollide;
end;
{ @end $6E7670 }

{ @routine $6E7698 DScriptQueryMachineResultGetDisableQueryID }
function DScriptQueryMachineResultGetDisableQueryID(const resulthandle: Integer): AnsiString; stdcall;
var
  QueryResult: TXResult;
begin
  QueryResult := DMScript.GetQueryMachineResultByHandle(resulthandle);
  if QueryResult <> nil then
    Result := QueryResult.FDisableQueryID
  else
    Result := '';
end;
{ @end $6E7698 }

{ @routine $6E76CC DScriptQueryMachineResultSetDisableQueryID }
procedure DScriptQueryMachineResultSetDisableQueryID(const resulthandle: Integer; const val: AnsiString); stdcall;
var
  QueryResult: TXResult;
begin
  QueryResult := DMScript.GetQueryMachineResultByHandle(resulthandle);
  if QueryResult <> nil then
    QueryResult.FDisableQueryID := val;
end;
{ @end $6E76CC }

{ @routine $6E76F4 DScriptQueryMachineResultGetDisableResultID }
function DScriptQueryMachineResultGetDisableResultID(const resulthandle: Integer): AnsiString; stdcall;
var
  QueryResult: TXResult;
begin
  QueryResult := DMScript.GetQueryMachineResultByHandle(resulthandle);
  if QueryResult <> nil then
    Result := QueryResult.FDisableResultID
  else
    Result := '';
end;
{ @end $6E76F4 }

{ @routine $6E7728 DScriptQueryMachineResultSetDisableResultID }
procedure DScriptQueryMachineResultSetDisableResultID(const resulthandle: Integer; const val: AnsiString); stdcall;
var
  QueryResult: TXResult;
begin
  QueryResult := DMScript.GetQueryMachineResultByHandle(resulthandle);
  if QueryResult <> nil then
    QueryResult.FDisableResultID := val;
end;
{ @end $6E7728 }

{ @routine $6E7750 DScriptQueryMachineResultGetNextResultID }
function DScriptQueryMachineResultGetNextResultID(const resulthandle: Integer): AnsiString; stdcall;
var
  QueryResult: TXResult;
begin
  QueryResult := DMScript.GetQueryMachineResultByHandle(resulthandle);
  if QueryResult <> nil then
    Result := QueryResult.FNextResultID
  else
    Result := '';
end;
{ @end $6E7750 }

{ @routine $6E7784 DScriptQueryMachineResultSetNextResultID }
procedure DScriptQueryMachineResultSetNextResultID(const resulthandle: Integer; const val: AnsiString); stdcall;
var
  QueryResult: TXResult;
begin
  QueryResult := DMScript.GetQueryMachineResultByHandle(resulthandle);
  if QueryResult <> nil then
    QueryResult.FNextResultID := val;
end;
{ @end $6E7784 }

{ @routine $6E77AC DScriptQueryMachineResultGetCustomParserHandle }
function DScriptQueryMachineResultGetCustomParserHandle(const resulthandle: Integer): Integer; stdcall;
var
  QueryResult: TXResult;
begin
  QueryResult := DMScript.GetQueryMachineResultByHandle(resulthandle);
  if QueryResult <> nil then
    Result := QueryObjToScriptHandle(QueryResult.FCustomParser)
  else
    Result := 0;
end;
{ @end $6E77AC }

{ @routine $6E77CC DScriptQueryMachineQuestSaveToParserFile }
procedure DScriptQueryMachineQuestSaveToParserFile(const filename: AnsiString); stdcall;
begin
  DMScript.GetQueryMachine.QuestSaveToParserFile(filename);
end;
{ @end $6E77CC }

{ @routine $6E77E8 DScriptQueryMachineQuestLoadFromParserFile }
procedure DScriptQueryMachineQuestLoadFromParserFile(const filename: AnsiString); stdcall;
begin
  DMScript.GetQueryMachine.QuestLoadFromParserFile(filename);
end;
{ @end $6E77E8 }

{ @routine $6E7804 DScriptQueryMachineQuestQueryLast }
function DScriptQueryMachineQuestQueryLast: Integer; stdcall;
begin
  Result := QueryObjToScriptHandle(DMScript.GetQueryMachine.QuestQueryLast);
end;
{ @end $6E7804 }

{ @routine $6E7814 DScriptQueryMachineQuestQueryGet }
function DScriptQueryMachineQuestQueryGet(const id: AnsiString): Integer; stdcall;
begin
  Result := QueryObjToScriptHandle(DMScript.GetQueryMachine.QuestQueryGet(id));
end;
{ @end $6E7814 }

{ @routine $6E7830 DScriptQueryMachineQuestQueryDelete }
procedure DScriptQueryMachineQuestQueryDelete(const id: AnsiString); stdcall;
begin
  {$IFDEF CPUX86_64}{$IFDEF FPC}
  UnregisterQueryObj(DMScript.GetQueryMachine.QuestQueryGet(id));
  {$ENDIF}{$ENDIF}
  DMScript.GetQueryMachine.QuestQueryDelete(id);
end;
{ @end $6E7830 }

{ @routine $6E784C DScriptQueryMachineQuestQueryDeleteLast }
procedure DScriptQueryMachineQuestQueryDeleteLast; stdcall;
begin
  {$IFDEF CPUX86_64}{$IFDEF FPC}
  UnregisterQueryObj(DMScript.GetQueryMachine.QuestQueryLast);
  {$ENDIF}{$ENDIF}
  DMScript.GetQueryMachine.QuestQueryDeleteLast;
end;
{ @end $6E784C }

{ @routine $6E785C DScriptQueryMachineQuestQueryCreate }
function DScriptQueryMachineQuestQueryCreate(const id: AnsiString): Integer; stdcall;
begin
  Result := QueryObjToScriptHandle(DMScript.GetQueryMachine.QuestQueryCreate(id));
end;
{ @end $6E785C }

{ @routine $6E7878 DScriptQueryMachineQuestQueryAddNew }
function DScriptQueryMachineQuestQueryAddNew(const id: AnsiString): Integer; stdcall;
begin
  Result := QueryObjToScriptHandle(DMScript.GetQueryMachine.QuestQueryAddNew(id));
end;
{ @end $6E7878 }

{ @routine $6E7894 DScriptQueryMachineQuestQueriesClear }
procedure DScriptQueryMachineQuestQueriesClear; stdcall;
{$IFDEF CPUX86_64}{$IFDEF FPC}
var
  I: Integer;
  Qs: TXQueries;
{$ENDIF}{$ENDIF}
begin
  {$IFDEF CPUX86_64}{$IFDEF FPC}
  Qs := DMScript.GetQueryMachine.FQuestQueries;
  if Qs <> nil then
    for I := Qs.Count - 1 downto 0 do
      UnregisterQueryObj(Qs.Get(I));
  {$ENDIF}{$ENDIF}
  DMScript.GetQueryMachine.QuestQueriesClear;
end;
{ @end $6E7894 }

{ @routine $6E78A4 DScriptQueryMachineQuestQueriesCount }
function DScriptQueryMachineQuestQueriesCount: Integer; stdcall;
begin
  Result := DMScript.GetQueryMachine.QuestQueriesCount;
end;
{ @end $6E78A4 }

{ @routine $6E78B4 DScriptQueryMachineGetQuestOnInitial }
function DScriptQueryMachineGetQuestOnInitial: AnsiString; stdcall;
begin
  Result := DMScript.GetQueryMachine.FQuestOnInitial;
end;
{ @end $6E78B4 }

{ @routine $6E78D0 DScriptQueryMachineSetQuestOnInitial }
procedure DScriptQueryMachineSetQuestOnInitial(const val: AnsiString); stdcall;
begin
  DMScript.GetQueryMachine.FQuestOnInitial := val;
end;
{ @end $6E78D0 }

{ @routine $6E78EC DScriptQueryMachineGetQuestOnAfterLoad }
function DScriptQueryMachineGetQuestOnAfterLoad: AnsiString; stdcall;
begin
  Result := DMScript.GetQueryMachine.FQuestOnAfterLoad;
end;
{ @end $6E78EC }

{ @routine $6E7908 DScriptQueryMachineSetQuestOnAfterLoad }
procedure DScriptQueryMachineSetQuestOnAfterLoad(const val: AnsiString); stdcall;
begin
  DMScript.GetQueryMachine.FQuestOnAfterLoad := val;
end;
{ @end $6E7908 }

{ @routine $6E7924 DScriptQueryMachineGetQuestOnBeforeSave }
function DScriptQueryMachineGetQuestOnBeforeSave: AnsiString; stdcall;
begin
  Result := DMScript.GetQueryMachine.FQuestOnBeforeSave;
end;
{ @end $6E7924 }

{ @routine $6E7940 DScriptQueryMachineSetQuestOnBeforeSave }
procedure DScriptQueryMachineSetQuestOnBeforeSave(const val: AnsiString); stdcall;
begin
  DMScript.GetQueryMachine.FQuestOnBeforeSave := val;
end;
{ @end $6E7940 }

{ @routine $6E795C DScriptQueryMachineGetQuestQueriesHandle }
function DScriptQueryMachineGetQuestQueriesHandle: Integer; stdcall;
begin
  Result := QueryObjToScriptHandle(DMScript.GetQueryMachine.FQuestQueries);
end;
{ @end $6E795C }

{ @routine $6E796C DScriptQueryMachineGetQuestOnProgress }
function DScriptQueryMachineGetQuestOnProgress: AnsiString; stdcall;
begin
  Result := DMScript.GetQueryMachine.FQuestOnProgress;
end;
{ @end $6E796C }

{ @routine $6E7988 DScriptQueryMachineSetQuestOnProgress }
procedure DScriptQueryMachineSetQuestOnProgress(const val: AnsiString); stdcall;
begin
  DMScript.GetQueryMachine.FQuestOnProgress := val;
end;
{ @end $6E7988 }

{ @routine $6E79A4 DScriptQueryMachineGetQuestProgressInterval }
function DScriptQueryMachineGetQuestProgressInterval: Integer; stdcall;
begin
  Result := DMScript.GetQueryMachine.FQuestProgressInterval;
end;
{ @end $6E79A4 }

{ @routine $6E79B4 DScriptQueryMachineSetQuestProgressInterval }
procedure DScriptQueryMachineSetQuestProgressInterval(const val: Integer); stdcall;
begin
  DMScript.GetQueryMachine.FQuestProgressInterval := val;
end;
{ @end $6E79B4 }

{ @routine $6E79CC DScriptQueryMachineGetQuestOnAfterBattle }
function DScriptQueryMachineGetQuestOnAfterBattle: AnsiString; stdcall;
begin
  Result := DMScript.GetQueryMachine.FQuestOnAfterBattle;
end;
{ @end $6E79CC }

{ @routine $6E79EC DScriptQueryMachineSetQuestOnAfterBattle }
procedure DScriptQueryMachineSetQuestOnAfterBattle(const val: AnsiString); stdcall;
begin
  DMScript.GetQueryMachine.FQuestOnAfterBattle := val;
end;
{ @end $6E79EC }

{ @routine $6E7A0C DScriptQueryMachineGetQuestOnBeforeBattle }
function DScriptQueryMachineGetQuestOnBeforeBattle: AnsiString; stdcall;
begin
  Result := DMScript.GetQueryMachine.FQuestOnBeforeBattle;
end;
{ @end $6E7A0C }

{ @routine $6E7A2C DScriptQueryMachineSetQuestOnBeforeBattle }
procedure DScriptQueryMachineSetQuestOnBeforeBattle(const val: AnsiString); stdcall;
begin
  DMScript.GetQueryMachine.FQuestOnBeforeBattle := val;
end;
{ @end $6E7A2C }

{ @routine $6E7A4C DScriptQueryMachineGetQuestOnChangeArmy }
function DScriptQueryMachineGetQuestOnChangeArmy: AnsiString; stdcall;
begin
  Result := DMScript.GetQueryMachine.FQuestOnChangeArmy;
end;
{ @end $6E7A4C }

{ @routine $6E7A6C DScriptQueryMachineSetQuestOnChangeArmy }
procedure DScriptQueryMachineSetQuestOnChangeArmy(const val: AnsiString); stdcall;
begin
  DMScript.GetQueryMachine.FQuestOnChangeArmy := val;
end;
{ @end $6E7A6C }

{ @routine $6E7A8C DScriptQueryMachineGetQuestOnChangeInventory }
function DScriptQueryMachineGetQuestOnChangeInventory: AnsiString; stdcall;
begin
  Result := DMScript.GetQueryMachine.FQuestOnChangeArmy;
end;
{ @end $6E7A8C }

{ @routine $6E7AAC DScriptQueryMachineSetQuestOnChangeInventory }
procedure DScriptQueryMachineSetQuestOnChangeInventory(const val: AnsiString); stdcall;
begin
  DMScript.GetQueryMachine.FQuestOnChangeArmy := val;
end;
{ @end $6E7AAC }

{ @routine $6E7ACC DScriptQueryMachineGetQuestOnCollideObject }
function DScriptQueryMachineGetQuestOnCollideObject: AnsiString; stdcall;
begin
  Result := DMScript.GetQueryMachine.FQuestOnCollideObject;
end;
{ @end $6E7ACC }

{ @routine $6E7AEC DScriptQueryMachineSetQuestOnCollideObject }
procedure DScriptQueryMachineSetQuestOnCollideObject(const val: AnsiString); stdcall;
begin
  DMScript.GetQueryMachine.FQuestOnCollideObject := val;
end;
{ @end $6E7AEC }

{ @routine $6E7B0C DScriptQueryMachineGetQuestOnUncollideObject }
function DScriptQueryMachineGetQuestOnUncollideObject: AnsiString; stdcall;
begin
  Result := DMScript.GetQueryMachine.FQuestOnUncollideObject;
end;
{ @end $6E7B0C }

{ @routine $6E7B2C DScriptQueryMachineSetQuestOnUncollideObject }
procedure DScriptQueryMachineSetQuestOnUncollideObject(const val: AnsiString); stdcall;
begin
  DMScript.GetQueryMachine.FQuestOnUncollideObject := val;
end;
{ @end $6E7B2C }

{ @routine $6E7B4C DScriptQueryMachineExecuteQuestOnAfterBattle }
procedure DScriptQueryMachineExecuteQuestOnAfterBattle; stdcall;
begin
  if DMScript.GetQueryMachine.FQuestOnAfterBattle <> '' then
    DMScript.GetQueryMachine.ExecuteState(DMScript.GetQueryMachine.FQuestOnAfterBattle, nil, qoeNone);
end;
{ @end $6E7B4C }

{ @routine $6E7B88 DScriptQueryMachineExecuteQuestOnBeforeBattle }
procedure DScriptQueryMachineExecuteQuestOnBeforeBattle; stdcall;
begin
  if DMScript.GetQueryMachine.FQuestOnBeforeBattle <> '' then
    DMScript.GetQueryMachine.ExecuteState(DMScript.GetQueryMachine.FQuestOnBeforeBattle, nil, qoeNone);
end;
{ @end $6E7B88 }

{ @routine $6E7BC4 DScriptQueryMachineExecuteQuestOnChangeArmy }
procedure DScriptQueryMachineExecuteQuestOnChangeArmy; stdcall;
begin
  if DMScript.GetQueryMachine.FQuestOnChangeArmy <> '' then
    DMScript.GetQueryMachine.ExecuteState(DMScript.GetQueryMachine.FQuestOnChangeArmy, nil, qoeNone);
end;
{ @end $6E7BC4 }

{ @routine $6E7C00 DScriptQueryMachineExecuteQuestOnChangeInventory }
procedure DScriptQueryMachineExecuteQuestOnChangeInventory; stdcall;
begin
  if DMScript.GetQueryMachine.FQuestOnChangeInventory <> '' then
    DMScript.GetQueryMachine.ExecuteState(DMScript.GetQueryMachine.FQuestOnChangeInventory, nil, qoeNone);
end;
{ @end $6E7C00 }

{ @routine $6E7C3C DScriptQueryMachineExecuteQuestOnCollideObject }
procedure DScriptQueryMachineExecuteQuestOnCollideObject; stdcall;
begin
  if DMScript.GetQueryMachine.FQuestOnCollideObject <> '' then
    DMScript.GetQueryMachine.ExecuteState(DMScript.GetQueryMachine.FQuestOnCollideObject, nil, qoeCollide);
end;
{ @end $6E7C3C }

{ @routine $6E7C78 DScriptQueryMachineExecuteQuestOnUncollideObject }
procedure DScriptQueryMachineExecuteQuestOnUncollideObject; stdcall;
begin
  if DMScript.GetQueryMachine.FQuestOnUncollideObject <> '' then
    DMScript.GetQueryMachine.ExecuteState(DMScript.GetQueryMachine.FQuestOnUncollideObject, nil, qoeUncollide);
end;
{ @end $6E7C78 }

// @unit-initialization $6E7CE4
// @unit-finalization $6E7CB4
initialization
finalization
end.
