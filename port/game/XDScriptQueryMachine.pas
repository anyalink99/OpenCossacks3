unit XDScriptQueryMachine;
{$I oc3.inc}

{ Script API handlers of the native unit XDScriptQueryMachine: stdcall callbacks registered with the DMScript
  compiler (the query machine of the script manager, its query lists, queries, result lists and results). Written
  from the disassembly of decomp/game-g/cossacks.exe (0x6E5DBC..0x6E7CE4), checked against this repository's decomp/
  recovery. Script handles are object pointers (Integer). }

interface

uses SysUtils, Classes, OSWVectorTypes, dsUnit;

procedure RegisterQueryMachine(Script: TDSUnit);
procedure Sub_006E0900(Script: TDSUnit); inline;

implementation

uses OSWSerializer, XDMScript, XQueryMachine;

{ ------------------------------------------------------------------ helpers (inlined code of the original) }

function H(Handle: Integer): TObject; inline;
begin
  Result := TObject(PtrInt(Handle));
end;

function HR(Obj: TObject): Integer; inline;
begin
  Result := Integer(PtrInt(Obj));
end;

{ the query machine of the script manager (created on first use) }
function QM: TXQueryMachine; inline;
begin
  Result := Sub_00705944.Sub_00705E48;
end;

function Query(Handle: Integer): TXQuery; inline;
begin
  Result := TXQuery(Sub_00705944.Sub_00705FB8(H(Handle)));
end;

function Res(Handle: Integer): TXResult; inline;
begin
  Result := TXResult(Sub_00705944.Sub_00705F70(H(Handle)));
end;

function Queries(Handle: Integer): TXQueries; inline;
begin
  Result := TXQueries(Sub_00705944.Sub_00705F28(H(Handle)));
end;

function Results(Handle: Integer): TXResults; inline;
begin
  Result := TXResults(Sub_00705944.Sub_00705EE0(H(Handle)));
end;

{ ------------------------------------------------------------------ script handlers }

{ $006E5DBC }
procedure QueryMachineSaveRuntimeToParserFile(const filename: AnsiString; states, variables, queries, custom, quest: Boolean); stdcall;
begin
  QM.Sub_005E40E8(filename, states, variables, queries, custom, quest);
end;

{ $006E5DE8 }
procedure QueryMachineLoadRuntimeFromParserFile(const filename: AnsiString; states, variables, queries, custom, quest: Boolean); stdcall;
begin
  QM.Sub_005E4594(filename, states, variables, queries, custom, quest);
end;

{ $006E5E14 }
procedure QueryMachineDestroy; stdcall;
begin
  Sub_00705944.Sub_00705E8C;
end;

{ $006E5E20 }
procedure QueryMachineSaveToParserFile(const filename: AnsiString); stdcall;
begin
  QM.Sub_005E3518(filename);
end;

{ $006E5E3C }
procedure QueryMachineLoadFromParserFile(const filename: AnsiString); stdcall;
begin
  QM.Sub_005E3574(filename);
end;

{ $006E5E58 }
procedure QueryMachineCustomSaveToParserFile(const filename: AnsiString); stdcall;
begin
  QM.Sub_005E36E4(filename);
end;

{ $006E5E74 }
procedure QueryMachineCustomLoadFromParserFile(const filename: AnsiString); stdcall;
begin
  QM.Sub_005E37F8(filename);
end;

{ $006E5E90 }
function QueryMachineCustomQueryLast: Integer; stdcall;
begin
  Result := HR(QM.Sub_005E3620);
end;

{ $006E5EA0 }
function QueryMachineCustomQueryGet(const id: AnsiString): Integer; stdcall;
begin
  Result := HR(QM.Sub_005E3640(id));
end;

{ $006E5EBC }
procedure QueryMachineCustomQueryDelete(const id: AnsiString); stdcall;
begin
  QM.Sub_005E364C(id);
end;

{ $006E5ED8 }
procedure QueryMachineCustomQueryDeleteLast; stdcall;
begin
  QM.Sub_005E366C;
end;

{ $006E5EE8 }
function QueryMachineCustomQueryCreate(const id: AnsiString): Integer; stdcall;
begin
  Result := HR(QM.Sub_005E3694(id));
end;

{ $006E5F04 }
procedure QueryMachineCustomQueriesClear; stdcall;
begin
  QM.Sub_005E36CC;
end;

{ $006E5F14 }
function QueryMachineCustomQueriesCount: Integer; stdcall;
begin
  Result := QM.Sub_005E36D8;
end;

{ $006E5F24 }
function QueryMachineGetStateMachineHandle: Integer; stdcall;
begin
  Result := HR(QM.F30);
end;

{ $006E5F34 }
procedure QueryMachineExecuteState(const state: AnsiString; const exechandle: Integer; const execevent: AnsiString); stdcall;
var
  K: Byte;
begin
  K := Byte(Sub_00895358(G008F792C, execevent, 0));
  if Query(exechandle) <> nil then
    QM.Sub_005E2AE0(state, H(exechandle), K)
  else if Res(exechandle) <> nil then
    QM.Sub_005E2AE0(state, H(exechandle), K)
  else
    QM.Sub_005E2AE0(state, nil, K);
end;

{ $006E5FC0 }
function QueryMachineIsResultHandle(const handle: Integer): Boolean; stdcall;
begin
  Result := Res(handle) <> nil;
end;

{ $006E5FDC }
function QueryMachineIsQueryHandle(const handle: Integer): Boolean; stdcall;
begin
  Result := Query(handle) <> nil;
end;

{ $006E5FF8 }
function QueryMachineIsExecutedEvent: Boolean; stdcall;
begin
  Result := QM.F34 <> nil;
end;

{ $006E600C }
function QueryMachineGetExecutedHandle: Integer; stdcall;
begin
  Result := HR(QM.F34.F4);
end;

{ $006E6020 }
function QueryMachineGetExecutedEvent: AnsiString; stdcall;
begin
  Result := G008F792C[QM.F34.F8];
end;

{ $006E604C }
function QueryMachineGetOnInitial: AnsiString; stdcall;
begin
  Result := QM.F40;
end;

{ $006E6068 }
procedure QueryMachineSetOnInitial(const val: AnsiString); stdcall;
begin
  QM.F40 := val;
end;

{ $006E6084 }
function QueryMachineGetOnAfterLoad: AnsiString; stdcall;
begin
  Result := QM.F44;
end;

{ $006E60A0 }
procedure QueryMachineSetOnAfterLoad(const val: AnsiString); stdcall;
begin
  QM.F44 := val;
end;

{ $006E60BC }
function QueryMachineGetOnBeforeSave: AnsiString; stdcall;
begin
  Result := QM.F48;
end;

{ $006E60D8 }
procedure QueryMachineSetOnBeforeSave(const val: AnsiString); stdcall;
begin
  QM.F48 := val;
end;

{ $006E60F4 }
function QueryMachineGetCustomOnInitial: AnsiString; stdcall;
begin
  Result := QM.F58;
end;

{ $006E6110 }
procedure QueryMachineSetCustomOnInitial(const val: AnsiString); stdcall;
begin
  QM.F58 := val;
end;

{ $006E612C }
function QueryMachineGetCustomOnAfterLoad: AnsiString; stdcall;
begin
  Result := QM.F5C;
end;

{ $006E6148 }
procedure QueryMachineSetCustomOnAfterLoad(const val: AnsiString); stdcall;
begin
  QM.F5C := val;
end;

{ $006E6164 }
function QueryMachineGetCustomOnBeforeSave: AnsiString; stdcall;
begin
  Result := QM.F60;
end;

{ $006E6180 }
procedure QueryMachineSetCustomOnBeforeSave(const val: AnsiString); stdcall;
begin
  QM.F60 := val;
end;

{ $006E619C }
function QueryMachineGetQueriesHandle: Integer; stdcall;
begin
  Result := HR(QM.F4C);
end;

{ $006E61AC }
function QueryMachineGetCustomQueriesHandle: Integer; stdcall;
begin
  Result := HR(QM.F54);
end;

{ $006E61BC }
function QueryMachineQueriesAdd(const querieshandle: Integer): Integer; stdcall;
var
  L: TXQueries;
begin
  L := Queries(querieshandle);
  if L <> nil then Result := HR(L.Sub_005E25BC) else Result := 0;
end;

{ $006E61E4 }
procedure QueryMachineQueriesDelete(const querieshandle, index: Integer); stdcall;
var
  L: TXQueries;
begin
  L := Queries(querieshandle);
  if L <> nil then L.Sub_005E263C(index);
end;

{ $006E6204 }
function QueryMachineQueriesInsert(const querieshandle, index: Integer): Integer; stdcall;
var
  L: TXQueries;
begin
  L := Queries(querieshandle);
  if L <> nil then Result := HR(L.Sub_005E2654(index)) else Result := 0;
end;

{ $006E6230 }
function QueryMachineQueriesRemove(const querieshandle, queryhandle: Integer): Integer; stdcall;
var
  L: TXQueries;
  Q: TXQuery;
begin
  L := Queries(querieshandle);
  Q := Query(queryhandle);
  if (L <> nil) and (Q <> nil) then Result := L.Sub_005E26DC(Q) else Result := -1;
end;

{ $006E626C }
function QueryMachineQueriesCount(const querieshandle: Integer): Integer; stdcall;
var
  L: TXQueries;
begin
  L := Queries(querieshandle);
  if L <> nil then Result := L.Sub_005E26E8 else Result := 0;
end;

{ $006E6290 }
procedure QueryMachineQueriesClear(const querieshandle: Integer); stdcall;
var
  L: TXQueries;
begin
  L := Queries(querieshandle);
  if L <> nil then L.Sub_005E26F0;
end;

{ $006E62B0 }
function QueryMachineQueriesIndexOfByHandle(const querieshandle, queryhandle: Integer): Integer; stdcall;
var
  L: TXQueries;
  Q: TXQuery;
begin
  L := Queries(querieshandle);
  Q := Query(queryhandle);
  if (L <> nil) and (Q <> nil) then Result := L.Sub_005E26FC(Q) else Result := -1;
end;

{ $006E62EC }
function QueryMachineQueriesIndexOfByID(const querieshandle: Integer; const cid: AnsiString): Integer; stdcall;
var
  L: TXQueries;
begin
  L := Queries(querieshandle);
  if L <> nil then Result := L.Sub_005E2708(cid) else Result := -1;
end;

{ $006E6314 }
function QueryMachineQueriesGetByIndex(const querieshandle, index: Integer): Integer; stdcall;
var
  L: TXQueries;
begin
  L := Queries(querieshandle);
  if L <> nil then Result := HR(L.Sub_005E2750(index)) else Result := 0;
end;

{ $006E6340 }
function QueryMachineQueriesGetByID(const querieshandle: Integer; const cid: AnsiString): Integer; stdcall;
var
  L: TXQueries;
begin
  L := Queries(querieshandle);
  if L <> nil then Result := HR(L.Sub_005E2774(cid)) else Result := 0;
end;

{ $006E636C }
function QueryMachineQueriesGetOrAddByID(const querieshandle: Integer; const cid: AnsiString): Integer; stdcall;
var
  L: TXQueries;
begin
  L := Queries(querieshandle);
  if L <> nil then Result := HR(L.Sub_005E27C4(cid)) else Result := 0;
end;

{ $006E6398 }
function QueryMachineQueryGetQueries(const queryhandle: Integer): Integer; stdcall;
var
  Q: TXQuery;
begin
  Q := Query(queryhandle);
  if Q <> nil then Result := HR(Q.F4) else Result := 0;
end;

{ $006E63B8 }
procedure QueryMachineQueryAssign(const queryhandle, sourcequeryhandle: Integer); stdcall;
var
  Q, Src: TXQuery;
begin
  Q := Query(queryhandle);
  Src := Query(sourcequeryhandle);
  if (Q <> nil) and (Src <> nil) then Q.Sub_005E1CE0(Src);
end;

{ $006E63F0 }
procedure QueryMachineQueryExecuteState(const queryhandle: Integer; const state: AnsiString; const execevent: AnsiString); stdcall;
var
  K: Byte;
  Q: TXQuery;
begin
  K := Byte(Sub_00895358(G008F792C, execevent, 0));
  Q := Query(queryhandle);
  if Q <> nil then Q.Sub_005E2470(state, K);
end;

{ $006E642C }
procedure QueryMachineQueryDoCreateExecute(const queryhandle: Integer); stdcall;
var
  Q: TXQuery;
begin
  Q := Query(queryhandle);
  if Q <> nil then Q.Sub_005E2494;
end;

{ $006E644C }
procedure QueryMachineQueryDoParserExecute(const queryhandle: Integer); stdcall;
var
  Q: TXQuery;
begin
  Q := Query(queryhandle);
  if Q <> nil then Q.Sub_005E24D4;
end;

{ $006E646C }
procedure QueryMachineQueryDoCloseExecute(const queryhandle: Integer); stdcall;
var
  Q: TXQuery;
begin
  Q := Query(queryhandle);
  if Q <> nil then Q.Sub_005E2514;
end;

{ $006E648C }
procedure QueryMachineQueryDoProgressExecute(const queryhandle: Integer); stdcall;
var
  Q: TXQuery;
begin
  Q := Query(queryhandle);
  if Q <> nil then Q.Sub_005E252C;
end;

{ $006E64AC }
function QueryMachineQueryGetResults(const queryhandle: Integer): Integer; stdcall;
var
  Q: TXQuery;
begin
  Q := Query(queryhandle);
  if Q <> nil then Result := HR(Q.F8) else Result := 0;
end;

{ $006E64CC }
function QueryMachineQueryGetID(const queryhandle: Integer): AnsiString; stdcall;
var
  Q: TXQuery;
begin
  Q := Query(queryhandle);
  if Q <> nil then Result := Q.FC else Result := '';
end;

{ $006E6500 }
procedure QueryMachineQuerySetID(const queryhandle: Integer; const cid: AnsiString); stdcall;
var
  Q: TXQuery;
begin
  Q := Query(queryhandle);
  if Q <> nil then Q.FC := cid;
end;

{ $006E6528 }
function QueryMachineQueryGetTable(const queryhandle: Integer): AnsiString; stdcall;
var
  Q: TXQuery;
begin
  Q := Query(queryhandle);
  if Q <> nil then Result := Q.F10 else Result := '';
end;

{ $006E655C }
procedure QueryMachineQuerySetTable(const queryhandle: Integer; const table: AnsiString); stdcall;
var
  Q: TXQuery;
begin
  Q := Query(queryhandle);
  if Q <> nil then Q.F10 := table;
end;

{ $006E6584 }
function QueryMachineQueryGetKey(const queryhandle: Integer): AnsiString; stdcall;
var
  Q: TXQuery;
begin
  Q := Query(queryhandle);
  if Q <> nil then Result := Q.F14 else Result := '';
end;

{ $006E65B8 }
function QueryMachineQueryGetKeyValue(const queryhandle: Integer): AnsiString; stdcall;
var
  Q: TXQuery;
begin
  Q := Query(queryhandle);
  if Q <> nil then Result := Q.Sub_005E23F0 else Result := '';
end;

{ $006E65EC }
procedure QueryMachineQuerySetKey(const queryhandle: Integer; const key: AnsiString); stdcall;
var
  Q: TXQuery;
begin
  Q := Query(queryhandle);
  if Q <> nil then Q.F14 := key;
end;

{ $006E6614 }
function QueryMachineQueryGetClear(const queryhandle: Integer): Boolean; stdcall;
var
  Q: TXQuery;
begin
  Q := Query(queryhandle);
  if Q <> nil then Result := Q.F18 else Result := True;
end;

{ $006E6634 }
procedure QueryMachineQuerySetClear(const queryhandle: Integer; const clear: Boolean); stdcall;
var
  Q: TXQuery;
begin
  Q := Query(queryhandle);
  if Q <> nil then Q.F18 := clear;
end;

{ $006E6654 }
function QueryMachineQueryGetHistory(const queryhandle: Integer): Boolean; stdcall;
var
  Q: TXQuery;
begin
  Q := Query(queryhandle);
  if Q <> nil then Result := Q.F19 else Result := True;
end;

{ $006E6674 }
procedure QueryMachineQuerySetHistory(const queryhandle: Integer; const history: Boolean); stdcall;
var
  Q: TXQuery;
begin
  Q := Query(queryhandle);
  if Q <> nil then Q.F19 := history;
end;

{ $006E6694 }
function QueryMachineQueryGetIcon(const queryhandle: Integer): AnsiString; stdcall;
var
  Q: TXQuery;
begin
  Q := Query(queryhandle);
  if Q <> nil then Result := Q.F1C else Result := '';
end;

{ $006E66C8 }
procedure QueryMachineQuerySetIcon(const queryhandle: Integer; const icon: AnsiString); stdcall;
var
  Q: TXQuery;
begin
  Q := Query(queryhandle);
  if Q <> nil then Q.F1C := icon;
end;

{ $006E66F0 }
function QueryMachineQueryGetStyle(const queryhandle: Integer): AnsiString; stdcall;
var
  Q: TXQuery;
begin
  Q := Query(queryhandle);
  if Q <> nil then Result := Q.F20 else Result := '';
end;

{ $006E6724 }
procedure QueryMachineQuerySetStyle(const queryhandle: Integer; const style: AnsiString); stdcall;
var
  Q: TXQuery;
begin
  Q := Query(queryhandle);
  if Q <> nil then Q.F20 := style;
end;

{ $006E674C }
function QueryMachineQueryGetCaption(const queryhandle: Integer): AnsiString; stdcall;
var
  Q: TXQuery;
begin
  Q := Query(queryhandle);
  if Q <> nil then Result := Q.F24 else Result := '';
end;

{ $006E6780 }
function QueryMachineQueryGetCaptionValue(const queryhandle: Integer): AnsiString; stdcall;
var
  Q: TXQuery;
begin
  Q := Query(queryhandle);
  if Q <> nil then Result := Q.Sub_005E2430 else Result := '';
end;

{ $006E67B4 }
procedure QueryMachineQuerySetCaption(const queryhandle: Integer; const caption: AnsiString); stdcall;
var
  Q: TXQuery;
begin
  Q := Query(queryhandle);
  if Q <> nil then Q.F24 := caption;
end;

{ $006E67DC }
function QueryMachineQueryGetBackgroundImage(const queryhandle: Integer): AnsiString; stdcall;
var
  Q: TXQuery;
begin
  Q := Query(queryhandle);
  if Q <> nil then Result := Q.F28 else Result := '';
end;

{ $006E6810 }
procedure QueryMachineQuerySetBackgroundImage(const queryhandle: Integer; const backgroundimage: AnsiString); stdcall;
var
  Q: TXQuery;
begin
  Q := Query(queryhandle);
  if Q <> nil then Q.F28 := backgroundimage;
end;

{ $006E6838 }
function QueryMachineQueryGetPriority(const queryhandle: Integer): Integer; stdcall;
var
  Q: TXQuery;
begin
  Q := Query(queryhandle);
  if Q <> nil then Result := Q.F2C else Result := 0;
end;

{ $006E6858 }
procedure QueryMachineQuerySetPriority(const queryhandle: Integer; const priority: Integer); stdcall;
var
  Q: TXQuery;
begin
  Q := Query(queryhandle);
  if Q <> nil then Q.F2C := priority;
end;

{ $006E6878 }
function QueryMachineQueryGetOnCreate(const queryhandle: Integer): AnsiString; stdcall;
var
  Q: TXQuery;
begin
  Q := Query(queryhandle);
  if Q <> nil then Result := Q.F30 else Result := '';
end;

{ $006E68AC }
procedure QueryMachineQuerySetOnCreate(const queryhandle: Integer; const oncreate: AnsiString); stdcall;
var
  Q: TXQuery;
begin
  Q := Query(queryhandle);
  if Q <> nil then Q.F30 := oncreate;
end;

{ $006E68D4 }
function QueryMachineQueryGetOnParser(const queryhandle: Integer): AnsiString; stdcall;
var
  Q: TXQuery;
begin
  Q := Query(queryhandle);
  if Q <> nil then Result := Q.F34 else Result := '';
end;

{ $006E6908 }
procedure QueryMachineQuerySetOnParser(const queryhandle: Integer; const onparser: AnsiString); stdcall;
var
  Q: TXQuery;
begin
  Q := Query(queryhandle);
  if Q <> nil then Q.F34 := onparser;
end;

{ $006E6930 }
function QueryMachineQueryGetOnClose(const queryhandle: Integer): AnsiString; stdcall;
var
  Q: TXQuery;
begin
  Q := Query(queryhandle);
  if Q <> nil then Result := Q.F38 else Result := '';
end;

{ $006E6964 }
procedure QueryMachineQuerySetOnClose(const queryhandle: Integer; const onclose: AnsiString); stdcall;
var
  Q: TXQuery;
begin
  Q := Query(queryhandle);
  if Q <> nil then Q.F38 := onclose;
end;

{ $006E698C }
function QueryMachineQueryGetOnProgress(const queryhandle: Integer): AnsiString; stdcall;
var
  Q: TXQuery;
begin
  Q := Query(queryhandle);
  if Q <> nil then Result := Q.F3C else Result := '';
end;

{ $006E69C0 }
procedure QueryMachineQuerySetOnProgress(const queryhandle: Integer; const onprogress: AnsiString); stdcall;
var
  Q: TXQuery;
begin
  Q := Query(queryhandle);
  if Q <> nil then Q.F3C := onprogress;
end;

{ $006E69E8 }
function QueryMachineQueryGetEnable(const queryhandle: Integer): Boolean; stdcall;
var
  Q: TXQuery;
begin
  Q := Query(queryhandle);
  if Q <> nil then Result := Q.F40 else Result := False;
end;

{ $006E6A08 }
procedure QueryMachineQuerySetEnable(const queryhandle: Integer; const enable: Boolean); stdcall;
var
  Q: TXQuery;
begin
  Q := Query(queryhandle);
  if Q <> nil then Q.F40 := enable;
end;

{ $006E6A28 }
function QueryMachineQueryGetVisible(const queryhandle: Integer): Boolean; stdcall;
var
  Q: TXQuery;
begin
  Q := Query(queryhandle);
  if Q <> nil then Result := Q.F41 else Result := False;
end;

{ $006E6A48 }
procedure QueryMachineQuerySetVisible(const queryhandle: Integer; const visible: Boolean); stdcall;
var
  Q: TXQuery;
begin
  Q := Query(queryhandle);
  if Q <> nil then Q.F41 := visible;
end;

{ $006E6A68 }
function QueryMachineQueryGetUnique(const queryhandle: Integer): Boolean; stdcall;
var
  Q: TXQuery;
begin
  Q := Query(queryhandle);
  if Q <> nil then Result := Q.F42 else Result := False;
end;

{ $006E6A88 }
procedure QueryMachineQuerySetUnique(const queryhandle: Integer; const unique: Boolean); stdcall;
var
  Q: TXQuery;
begin
  Q := Query(queryhandle);
  if Q <> nil then Q.F42 := unique;
end;

{ $006E6AA8 }
function QueryMachineQueryGetUniqueEnable(const queryhandle: Integer): Boolean; stdcall;
var
  Q: TXQuery;
begin
  Q := Query(queryhandle);
  if Q <> nil then Result := Q.F43 else Result := False;
end;

{ $006E6AC8 }
procedure QueryMachineQuerySetUniqueEnable(const queryhandle: Integer; const uniqueenable: Boolean); stdcall;
var
  Q: TXQuery;
begin
  Q := Query(queryhandle);
  if Q <> nil then Q.F43 := uniqueenable;
end;

{ $006E6AE8 }
function QueryMachineQueryGetCustomParserHandle(const queryhandle: Integer): Integer; stdcall;
var
  Q: TXQuery;
begin
  Q := Query(queryhandle);
  if Q <> nil then Result := HR(Q.F44) else Result := 0;
end;

{ $006E6B08 }
function QueryMachineResultsGetQuery(const resultshandle: Integer): Integer; stdcall;
var
  L: TXResults;
begin
  L := Results(resultshandle);
  if L <> nil then Result := HR(L.FOwner) else Result := 0;
end;

{ $006E6B28 }
procedure QueryMachineResultsAssign(const resultshandle, sourceresultshandle: Integer); stdcall;
var
  L, Src: TXResults;
begin
  L := Results(resultshandle);
  Src := Results(sourceresultshandle);
  if (L <> nil) and (Src <> nil) then L.Sub_005E1808(Src);
end;

{ $006E6B60 }
function QueryMachineResultsAdd(const resultshandle: Integer): Integer; stdcall;
var
  L: TXResults;
begin
  L := Results(resultshandle);
  if L <> nil then Result := HR(L.Sub_005E184C) else Result := 0;
end;

{ $006E6B88 }
procedure QueryMachineResultsDelete(const resultshandle, index: Integer); stdcall;
var
  L: TXResults;
begin
  L := Results(resultshandle);
  if L <> nil then L.Sub_005E18E8(index);
end;

{ $006E6BA8 }
function QueryMachineResultsInsert(const resultshandle, index: Integer): Integer; stdcall;
var
  L: TXResults;
begin
  L := Results(resultshandle);
  if L <> nil then Result := HR(L.Sub_005E1900(index)) else Result := 0;
end;

{ $006E6BD4 }
function QueryMachineResultsRemove(const resultshandle, resulthandle: Integer): Integer; stdcall;
var
  L: TXResults;
  R: TXResult;
begin
  L := Results(resultshandle);
  R := Res(resulthandle);
  if (L <> nil) and (R <> nil) then Result := L.Sub_005E19A4(R) else Result := -1;
end;

{ $006E6C10 }
function QueryMachineResultsCount(const resultshandle: Integer): Integer; stdcall;
var
  L: TXResults;
begin
  L := Results(resultshandle);
  if L <> nil then Result := L.Sub_005E19B0 else Result := 0;
end;

{ $006E6C34 }
procedure QueryMachineResultsClear(const resultshandle: Integer); stdcall;
var
  L: TXResults;
begin
  L := Results(resultshandle);
  if L <> nil then L.Sub_005E19B8;
end;

{ $006E6C54 }
function QueryMachineResultsIndexOfByHandle(const resultshandle, resulthandle: Integer): Integer; stdcall;
var
  L: TXResults;
  R: TXResult;
begin
  L := Results(resultshandle);
  R := Res(resulthandle);
  if (L <> nil) and (R <> nil) then Result := L.Sub_005E19C4(R) else Result := -1;
end;

{ $006E6C90 }
function QueryMachineResultsIndexOfByID(const resultshandle: Integer; const cid: AnsiString): Integer; stdcall;
var
  L: TXResults;
begin
  L := Results(resultshandle);
  if L <> nil then Result := L.Sub_005E19D0(cid) else Result := -1;
end;

{ $006E6CB8 }
function QueryMachineResultsGetByIndex(const resultshandle, index: Integer): Integer; stdcall;
var
  L: TXResults;
begin
  L := Results(resultshandle);
  if L <> nil then Result := HR(L.Sub_005E1A18(index)) else Result := 0;
end;

{ $006E6CE4 }
function QueryMachineResultsGetByID(const resultshandle: Integer; const cid: AnsiString): Integer; stdcall;
var
  L: TXResults;
begin
  L := Results(resultshandle);
  if L <> nil then Result := HR(L.Sub_005E1A3C(cid)) else Result := 0;
end;

{ $006E6D10 }
function QueryMachineResultsGetOrAddByID(const resultshandle: Integer; const cid: AnsiString): Integer; stdcall;
var
  L: TXResults;
begin
  L := Results(resultshandle);
  if L <> nil then Result := HR(L.Sub_005E1A8C(cid)) else Result := 0;
end;

{ $006E6D3C }
function QueryMachineResultGetResults(const resulthandle: Integer): Integer; stdcall;
var
  R: TXResult;
begin
  R := Res(resulthandle);
  if R <> nil then Result := HR(R.F4) else Result := 0;
end;

{ $006E6D5C }
function QueryMachineResultGetQuery(const resulthandle: Integer): Integer; stdcall;
var
  R: TXResult;
begin
  R := Res(resulthandle);
  if R <> nil then Result := HR(R.Sub_005E16A4) else Result := 0;
end;

{ $006E6D84 }
procedure QueryMachineResultAssign(const resulthandle, sourceresulthandle: Integer); stdcall;
var
  R, Src: TXResult;
begin
  R := Res(resulthandle);
  Src := Res(sourceresulthandle);
  if (R <> nil) and (Src <> nil) then R.Sub_005E0BA4(Src);
end;

{ $006E6DBC }
procedure QueryMachineResultExecuteState(const resulthandle: Integer; const state: AnsiString; const execevent: AnsiString); stdcall;
var
  K: Byte;
  R: TXResult;
begin
  K := Byte(Sub_00895358(G008F792C, execevent, 0));
  R := Res(resulthandle);
  if R <> nil then R.Sub_005E16F4(state, K);
end;

{ $006E6DF8 }
procedure QueryMachineResultDoParserExecute(const resulthandle: Integer); stdcall;
var
  R: TXResult;
begin
  R := Res(resulthandle);
  if R <> nil then R.Sub_005E1718;
end;

{ $006E6E18 }
procedure QueryMachineResultDoCreateExecute(const resulthandle: Integer); stdcall;
var
  R: TXResult;
begin
  R := Res(resulthandle);
  if R <> nil then R.Sub_005E1730;
end;

{ $006E6E38 }
procedure QueryMachineResultDoSelectExecute(const resulthandle: Integer); stdcall;
var
  R: TXResult;
begin
  R := Res(resulthandle);
  if R <> nil then R.Sub_005E1748;
end;

{ $006E6E58 }
procedure QueryMachineResultDoTargetCollideExecute(const resulthandle: Integer); stdcall;
var
  R: TXResult;
begin
  R := Res(resulthandle);
  if R <> nil then R.Sub_005E1760;
end;

{ $006E6E78 }
procedure QueryMachineResultDoTargetUncollideExecute(const resulthandle: Integer); stdcall;
var
  R: TXResult;
begin
  R := Res(resulthandle);
  if R <> nil then R.Sub_005E1778;
end;

{ $006E6E98 }
function QueryMachineResultGetID(const resulthandle: Integer): AnsiString; stdcall;
var
  R: TXResult;
begin
  R := Res(resulthandle);
  if R <> nil then Result := R.F8 else Result := '';
end;

{ $006E6ECC }
procedure QueryMachineResultSetID(const resulthandle: Integer; const cid: AnsiString); stdcall;
var
  R: TXResult;
begin
  R := Res(resulthandle);
  if R <> nil then R.F8 := cid;
end;

{ $006E6EF4 }
function QueryMachineResultGetTable(const resulthandle: Integer): AnsiString; stdcall;
var
  R: TXResult;
begin
  R := Res(resulthandle);
  if R <> nil then Result := R.FC else Result := '';
end;

{ $006E6F28 }
procedure QueryMachineResultSetTable(const resulthandle: Integer; const table: AnsiString); stdcall;
var
  R: TXResult;
begin
  R := Res(resulthandle);
  if R <> nil then R.FC := table;
end;

{ $006E6F50 }
function QueryMachineResultGetKey(const resulthandle: Integer): AnsiString; stdcall;
var
  R: TXResult;
begin
  R := Res(resulthandle);
  if R <> nil then Result := R.F10 else Result := '';
end;

{ $006E6F84 }
function QueryMachineResultGetKeyValue(const resulthandle: Integer): AnsiString; stdcall;
var
  R: TXResult;
begin
  R := Res(resulthandle);
  if R <> nil then Result := R.Sub_005E16B4 else Result := '';
end;

{ $006E6FB8 }
procedure QueryMachineResultSetKey(const resulthandle: Integer; const key: AnsiString); stdcall;
var
  R: TXResult;
begin
  R := Res(resulthandle);
  if R <> nil then R.F10 := key;
end;

{ $006E6FE0 }
function QueryMachineResultGetEnable(const resulthandle: Integer): Boolean; stdcall;
var
  R: TXResult;
begin
  R := Res(resulthandle);
  if R <> nil then Result := R.F14 else Result := False;
end;

{ $006E7000 }
procedure QueryMachineResultSetEnable(const resulthandle: Integer; const enable: Boolean); stdcall;
var
  R: TXResult;
begin
  R := Res(resulthandle);
  if R <> nil then R.F14 := enable;
end;

{ $006E7020 }
function QueryMachineResultGetVisible(const resulthandle: Integer): Boolean; stdcall;
var
  R: TXResult;
begin
  R := Res(resulthandle);
  if R <> nil then Result := R.F15 else Result := False;
end;

{ $006E7040 }
procedure QueryMachineResultSetVisible(const resulthandle: Integer; const visible: Boolean); stdcall;
var
  R: TXResult;
begin
  R := Res(resulthandle);
  if R <> nil then R.F15 := visible;
end;

{ $006E7060 }
function QueryMachineResultGetNextQuery(const resulthandle: Integer): AnsiString; stdcall;
var
  R: TXResult;
begin
  R := Res(resulthandle);
  if R <> nil then Result := R.F18 else Result := '';
end;

{ $006E7094 }
procedure QueryMachineResultSetNextQuery(const resulthandle: Integer; const nextQuery: AnsiString); stdcall;
var
  R: TXResult;
begin
  R := Res(resulthandle);
  if R <> nil then R.F18 := nextQuery;
end;

{ $006E70BC }
function QueryMachineResultGetIcon(const resulthandle: Integer): AnsiString; stdcall;
var
  R: TXResult;
begin
  R := Res(resulthandle);
  if R <> nil then Result := R.F1C else Result := '';
end;

{ $006E70F0 }
procedure QueryMachineResultSetIcon(const resulthandle: Integer; const icon: AnsiString); stdcall;
var
  R: TXResult;
begin
  R := Res(resulthandle);
  if R <> nil then R.F1C := icon;
end;

{ $006E7118 }
function QueryMachineResultGetStyle(const resulthandle: Integer): AnsiString; stdcall;
var
  R: TXResult;
begin
  R := Res(resulthandle);
  if R <> nil then Result := R.F20 else Result := '';
end;

{ $006E714C }
procedure QueryMachineResultSetStyle(const resulthandle: Integer; const style: AnsiString); stdcall;
var
  R: TXResult;
begin
  R := Res(resulthandle);
  if R <> nil then R.F20 := style;
end;

{ $006E7174 }
function QueryMachineResultGetOnParser(const resulthandle: Integer): AnsiString; stdcall;
var
  R: TXResult;
begin
  R := Res(resulthandle);
  if R <> nil then Result := R.F24 else Result := '';
end;

{ $006E71A8 }
procedure QueryMachineResultSetOnParser(const resulthandle: Integer; const onparser: AnsiString); stdcall;
var
  R: TXResult;
begin
  R := Res(resulthandle);
  if R <> nil then R.F24 := onparser;
end;

{ $006E71D0 }
function QueryMachineResultGetOnCreate(const resulthandle: Integer): AnsiString; stdcall;
var
  R: TXResult;
begin
  R := Res(resulthandle);
  if R <> nil then Result := R.F28 else Result := '';
end;

{ $006E7204 }
procedure QueryMachineResultSetOnCreate(const resulthandle: Integer; const oncreate: AnsiString); stdcall;
var
  R: TXResult;
begin
  R := Res(resulthandle);
  if R <> nil then R.F28 := oncreate;
end;

{ $006E722C }
function QueryMachineResultGetOnSelect(const resulthandle: Integer): AnsiString; stdcall;
var
  R: TXResult;
begin
  R := Res(resulthandle);
  if R <> nil then Result := R.F2C else Result := '';
end;

{ $006E7260 }
procedure QueryMachineResultSetOnSelect(const resulthandle: Integer; const onselect: AnsiString); stdcall;
var
  R: TXResult;
begin
  R := Res(resulthandle);
  if R <> nil then R.F2C := onselect;
end;

{ $006E7288 }
function QueryMachineResultGetTagInteger(const resulthandle: Integer): Integer; stdcall;
var
  R: TXResult;
begin
  R := Res(resulthandle);
  if R <> nil then Result := R.F30 else Result := 0;
end;

{ $006E72A8 }
procedure QueryMachineResultSetTagInteger(const resulthandle: Integer; const taginteger: Integer); stdcall;
var
  R: TXResult;
begin
  R := Res(resulthandle);
  if R <> nil then R.F30 := taginteger;
end;

{ $006E72C8 }
function QueryMachineResultGetTagString(const resulthandle: Integer): AnsiString; stdcall;
var
  R: TXResult;
begin
  R := Res(resulthandle);
  if R <> nil then Result := R.F34 else Result := '';
end;

{ $006E72FC }
procedure QueryMachineResultSetTagString(const resulthandle: Integer; const tagstring: AnsiString); stdcall;
var
  R: TXResult;
begin
  R := Res(resulthandle);
  if R <> nil then R.F34 := tagstring;
end;

{ $006E7324 }
function QueryMachineResultGetTagFloat(const resulthandle: Integer): Single; stdcall;
var
  R: TXResult;
begin
  R := Res(resulthandle);
  if R <> nil then Result := R.F38 else Result := 0;
end;

{ $006E7350 }
procedure QueryMachineResultSetTagFloat(const resulthandle: Integer; const tagfloat: Single); stdcall;
var
  R: TXResult;
begin
  R := Res(resulthandle);
  if R <> nil then R.F38 := tagfloat;
end;

{ $006E7370 }
function QueryMachineResultGetTargetObject(const resulthandle: Integer): AnsiString; stdcall;
var
  R: TXResult;
begin
  R := Res(resulthandle);
  if R <> nil then Result := R.F3C else Result := '';
end;

{ $006E73A4 }
procedure QueryMachineResultSetTargetObject(const resulthandle: Integer; const targetobject: AnsiString); stdcall;
var
  R: TXResult;
begin
  R := Res(resulthandle);
  if R <> nil then R.F3C := targetobject;
end;

{ $006E73CC }
function QueryMachineResultGetTargetUniqID(const resulthandle: Integer): Integer; stdcall;
var
  R: TXResult;
begin
  R := Res(resulthandle);
  if R <> nil then Result := R.F40 else Result := 0;
end;

{ $006E73EC }
procedure QueryMachineResultSetTargetUniqID(const resulthandle: Integer; const targetuniqid: Integer); stdcall;
var
  R: TXResult;
begin
  R := Res(resulthandle);
  if R <> nil then R.F40 := targetuniqid;
end;

{ $006E740C }
function QueryMachineResultGetTargetPlayerName(const resulthandle: Integer): AnsiString; stdcall;
var
  R: TXResult;
begin
  R := Res(resulthandle);
  if R <> nil then Result := R.F44 else Result := '';
end;

{ $006E7440 }
procedure QueryMachineResultSetTargetPlayerName(const resulthandle: Integer; const targetplayername: AnsiString); stdcall;
var
  R: TXResult;
begin
  R := Res(resulthandle);
  if R <> nil then R.F44 := targetplayername;
end;

{ $006E7468 }
function QueryMachineResultGetTargetCustomName(const resulthandle: Integer): AnsiString; stdcall;
var
  R: TXResult;
begin
  R := Res(resulthandle);
  if R <> nil then Result := R.F48 else Result := '';
end;

{ $006E749C }
procedure QueryMachineResultSetTargetCustomName(const resulthandle: Integer; const targetcustomname: AnsiString); stdcall;
var
  R: TXResult;
begin
  R := Res(resulthandle);
  if R <> nil then R.F48 := targetcustomname;
end;

{ $006E74C4 }
function QueryMachineResultGetTargetQueryID(const resulthandle: Integer): AnsiString; stdcall;
var
  R: TXResult;
begin
  R := Res(resulthandle);
  if R <> nil then Result := R.F4C else Result := '';
end;

{ $006E74F8 }
procedure QueryMachineResultSetTargetQueryID(const resulthandle: Integer; const targetqueryid: AnsiString); stdcall;
var
  R: TXResult;
begin
  R := Res(resulthandle);
  if R <> nil then R.F4C := targetqueryid;
end;

{ $006E7520 }
function QueryMachineResultGetTargetMarkerID(const resulthandle: Integer): Integer; stdcall;
var
  R: TXResult;
begin
  R := Res(resulthandle);
  if R <> nil then Result := R.F50 else Result := 0;
end;

{ $006E7540 }
procedure QueryMachineResultSetTargetMarkerID(const resulthandle: Integer; const targetmarkerid: Integer); stdcall;
var
  R: TXResult;
begin
  R := Res(resulthandle);
  if R <> nil then R.F50 := targetmarkerid;
end;

{ $006E7560 }
function QueryMachineResultGetTargetDoCollide(const resulthandle: Integer): Boolean; stdcall;
var
  R: TXResult;
begin
  R := Res(resulthandle);
  if R <> nil then Result := R.F54 else Result := False;
end;

{ $006E7580 }
procedure QueryMachineResultSetTargetDoCollide(const resulthandle: Integer; const targetdocollide: Boolean); stdcall;
var
  R: TXResult;
begin
  R := Res(resulthandle);
  if R <> nil then R.F54 := targetdocollide;
end;

{ $006E75A0 }
function QueryMachineResultGetTargetDoUncollide(const resulthandle: Integer): Boolean; stdcall;
var
  R: TXResult;
begin
  R := Res(resulthandle);
  if R <> nil then Result := R.F55 else Result := False;
end;

{ $006E75C0 }
procedure QueryMachineResultSetTargetDoUncollide(const resulthandle: Integer; const targetdouncollide: Boolean); stdcall;
var
  R: TXResult;
begin
  R := Res(resulthandle);
  if R <> nil then R.F55 := targetdouncollide;
end;

{ $006E75E0 }
function QueryMachineResultGetTargetOnCollide(const resulthandle: Integer): AnsiString; stdcall;
var
  R: TXResult;
begin
  R := Res(resulthandle);
  if R <> nil then Result := R.F58 else Result := '';
end;

{ $006E7614 }
procedure QueryMachineResultSetTargetOnCollide(const resulthandle: Integer; const targetoncollide: AnsiString); stdcall;
var
  R: TXResult;
begin
  R := Res(resulthandle);
  if R <> nil then R.F58 := targetoncollide;
end;

{ $006E763C }
function QueryMachineResultGetTargetOnUncollide(const resulthandle: Integer): AnsiString; stdcall;
var
  R: TXResult;
begin
  R := Res(resulthandle);
  if R <> nil then Result := R.F5C else Result := '';
end;

{ $006E7670 }
procedure QueryMachineResultSetTargetOnUncollide(const resulthandle: Integer; const targetonuncollide: AnsiString); stdcall;
var
  R: TXResult;
begin
  R := Res(resulthandle);
  if R <> nil then R.F5C := targetonuncollide;
end;

{ $006E7698 }
function QueryMachineResultGetDisableQueryID(const resulthandle: Integer): AnsiString; stdcall;
var
  R: TXResult;
begin
  R := Res(resulthandle);
  if R <> nil then Result := R.F60 else Result := '';
end;

{ $006E76CC }
procedure QueryMachineResultSetDisableQueryID(const resulthandle: Integer; const val: AnsiString); stdcall;
var
  R: TXResult;
begin
  R := Res(resulthandle);
  if R <> nil then R.F60 := val;
end;

{ $006E76F4 }
function QueryMachineResultGetDisableResultID(const resulthandle: Integer): AnsiString; stdcall;
var
  R: TXResult;
begin
  R := Res(resulthandle);
  if R <> nil then Result := R.F64 else Result := '';
end;

{ $006E7728 }
procedure QueryMachineResultSetDisableResultID(const resulthandle: Integer; const val: AnsiString); stdcall;
var
  R: TXResult;
begin
  R := Res(resulthandle);
  if R <> nil then R.F64 := val;
end;

{ $006E7750 }
function QueryMachineResultGetNextResultID(const resulthandle: Integer): AnsiString; stdcall;
var
  R: TXResult;
begin
  R := Res(resulthandle);
  if R <> nil then Result := R.F68 else Result := '';
end;

{ $006E7784 }
procedure QueryMachineResultSetNextResultID(const resulthandle: Integer; const val: AnsiString); stdcall;
var
  R: TXResult;
begin
  R := Res(resulthandle);
  if R <> nil then R.F68 := val;
end;

{ $006E77AC }
function QueryMachineResultGetCustomParserHandle(const resulthandle: Integer): Integer; stdcall;
var
  R: TXResult;
begin
  R := Res(resulthandle);
  if R <> nil then Result := HR(R.F6C) else Result := 0;
end;

{ $006E77CC }
procedure QueryMachineQuestSaveToParserFile(const filename: AnsiString); stdcall;
begin
  QM.Sub_005E3A6C(filename);
end;

{ $006E77E8 }
procedure QueryMachineQuestLoadFromParserFile(const filename: AnsiString); stdcall;
begin
  QM.Sub_005E3D34(filename);
end;

{ $006E7804 }
function QueryMachineQuestQueryLast: Integer; stdcall;
begin
  Result := HR(QM.Sub_005E3978);
end;

{ $006E7814 }
function QueryMachineQuestQueryGet(const id: AnsiString): Integer; stdcall;
begin
  Result := HR(QM.Sub_005E3998(id));
end;

{ $006E7830 }
procedure QueryMachineQuestQueryDelete(const id: AnsiString); stdcall;
begin
  QM.Sub_005E39A4(id);
end;

{ $006E784C }
procedure QueryMachineQuestQueryDeleteLast; stdcall;
begin
  QM.Sub_005E39C4;
end;

{ $006E785C }
function QueryMachineQuestQueryCreate(const id: AnsiString): Integer; stdcall;
begin
  Result := HR(QM.Sub_005E39EC(id));
end;

{ $006E7878 }
function QueryMachineQuestQueryAddNew(const id: AnsiString): Integer; stdcall;
begin
  Result := HR(QM.Sub_005E3A24(id));
end;

{ $006E7894 }
procedure QueryMachineQuestQueriesClear; stdcall;
begin
  QM.Sub_005E3A54;
end;

{ $006E78A4 }
function QueryMachineQuestQueriesCount: Integer; stdcall;
begin
  Result := QM.Sub_005E3A60;
end;

{ $006E78B4 }
function QueryMachineGetQuestOnInitial: AnsiString; stdcall;
begin
  Result := QM.F68;
end;

{ $006E78D0 }
procedure QueryMachineSetQuestOnInitial(const val: AnsiString); stdcall;
begin
  QM.F68 := val;
end;

{ $006E78EC }
function QueryMachineGetQuestOnAfterLoad: AnsiString; stdcall;
begin
  Result := QM.F6C;
end;

{ $006E7908 }
procedure QueryMachineSetQuestOnAfterLoad(const val: AnsiString); stdcall;
begin
  QM.F6C := val;
end;

{ $006E7924 }
function QueryMachineGetQuestOnBeforeSave: AnsiString; stdcall;
begin
  Result := QM.F70;
end;

{ $006E7940 }
procedure QueryMachineSetQuestOnBeforeSave(const val: AnsiString); stdcall;
begin
  QM.F70 := val;
end;

{ $006E795C }
function QueryMachineGetQuestQueriesHandle: Integer; stdcall;
begin
  Result := HR(QM.F64);
end;

{ $006E796C }
function QueryMachineGetQuestOnProgress: AnsiString; stdcall;
begin
  Result := QM.F74;
end;

{ $006E7988 }
procedure QueryMachineSetQuestOnProgress(const val: AnsiString); stdcall;
begin
  QM.F74 := val;
end;

{ $006E79A4 }
function QueryMachineGetQuestProgressInterval: Integer; stdcall;
begin
  Result := QM.F78;
end;

{ $006E79B4 }
procedure QueryMachineSetQuestProgressInterval(const val: Integer); stdcall;
begin
  QM.F78 := val;
end;

{ $006E79CC }
function QueryMachineGetQuestOnAfterBattle: AnsiString; stdcall;
begin
  Result := QM.F88;
end;

{ $006E79EC }
procedure QueryMachineSetQuestOnAfterBattle(const val: AnsiString); stdcall;
begin
  QM.F88 := val;
end;

{ $006E7A0C }
function QueryMachineGetQuestOnBeforeBattle: AnsiString; stdcall;
begin
  Result := QM.F8C;
end;

{ $006E7A2C }
procedure QueryMachineSetQuestOnBeforeBattle(const val: AnsiString); stdcall;
begin
  QM.F8C := val;
end;

{ $006E7A4C }
function QueryMachineGetQuestOnChangeArmy: AnsiString; stdcall;
begin
  Result := QM.F90;
end;

{ $006E7A6C }
procedure QueryMachineSetQuestOnChangeArmy(const val: AnsiString); stdcall;
begin
  QM.F90 := val;
end;

{ $006E7A8C }
function QueryMachineGetQuestOnChangeInventory: AnsiString; stdcall;
begin
  Result := QM.F90;
end;

{ $006E7AAC }
procedure QueryMachineSetQuestOnChangeInventory(const val: AnsiString); stdcall;
begin
  QM.F90 := val;
end;

{ $006E7ACC }
function QueryMachineGetQuestOnCollideObject: AnsiString; stdcall;
begin
  Result := QM.F98;
end;

{ $006E7AEC }
procedure QueryMachineSetQuestOnCollideObject(const val: AnsiString); stdcall;
begin
  QM.F98 := val;
end;

{ $006E7B0C }
function QueryMachineGetQuestOnUncollideObject: AnsiString; stdcall;
begin
  Result := QM.F9C;
end;

{ $006E7B2C }
procedure QueryMachineSetQuestOnUncollideObject(const val: AnsiString); stdcall;
begin
  QM.F9C := val;
end;

{ $006E7B4C }
procedure QueryMachineExecuteQuestOnAfterBattle; stdcall;
begin
  if QM.F88 <> '' then QM.Sub_005E2AE0(QM.F88, nil, 0);
end;

{ $006E7B88 }
procedure QueryMachineExecuteQuestOnBeforeBattle; stdcall;
begin
  if QM.F8C <> '' then QM.Sub_005E2AE0(QM.F8C, nil, 0);
end;

{ $006E7BC4 }
procedure QueryMachineExecuteQuestOnChangeArmy; stdcall;
begin
  if QM.F90 <> '' then QM.Sub_005E2AE0(QM.F90, nil, 0);
end;

{ $006E7C00 }
procedure QueryMachineExecuteQuestOnChangeInventory; stdcall;
begin
  if QM.F94 <> '' then QM.Sub_005E2AE0(QM.F94, nil, 0);
end;

{ $006E7C3C }
procedure QueryMachineExecuteQuestOnCollideObject; stdcall;
begin
  if QM.F98 <> '' then QM.Sub_005E2AE0(QM.F98, nil, 5);
end;

{ $006E7C78 }
procedure QueryMachineExecuteQuestOnUncollideObject; stdcall;
begin
  if QM.F9C <> '' then QM.Sub_005E2AE0(QM.F9C, nil, 6);
end;

{ $006E0900 }
procedure RegisterQueryMachine(Script: TDSUnit);
begin
  Script.Sub_0051A78C('procedure QueryMachineSaveRuntimeToParserFile(const filename : String; states, variables, queries, custom, quest : Boolean)', @QueryMachineSaveRuntimeToParserFile);
  Script.Sub_0051A78C('procedure QueryMachineLoadRuntimeFromParserFile(const filename : String; states, variables, queries, custom, quest : Boolean)', @QueryMachineLoadRuntimeFromParserFile);
  Script.Sub_0051A78C('procedure QueryMachineDestroy', @QueryMachineDestroy);
  Script.Sub_0051A78C('procedure QueryMachineSaveToParserFile(const filename : String)', @QueryMachineSaveToParserFile);
  Script.Sub_0051A78C('procedure QueryMachineLoadFromParserFile(const filename : String)', @QueryMachineLoadFromParserFile);
  Script.Sub_0051A78C('procedure QueryMachineCustomSaveToParserFile(const filename : String)', @QueryMachineCustomSaveToParserFile);
  Script.Sub_0051A78C('procedure QueryMachineCustomLoadFromParserFile(const filename : String)', @QueryMachineCustomLoadFromParserFile);
  Script.Sub_0051A78C(' function QueryMachineCustomQueryLast : Integer', @QueryMachineCustomQueryLast);
  Script.Sub_0051A78C(' function QueryMachineCustomQueryGet(const id : String) : Integer', @QueryMachineCustomQueryGet);
  Script.Sub_0051A78C('procedure QueryMachineCustomQueryDelete(const id : String)', @QueryMachineCustomQueryDelete);
  Script.Sub_0051A78C('procedure QueryMachineCustomQueryDeleteLast', @QueryMachineCustomQueryDeleteLast);
  Script.Sub_0051A78C(' function QueryMachineCustomQueryCreate(const id : String) : Integer', @QueryMachineCustomQueryCreate);
  Script.Sub_0051A78C('procedure QueryMachineCustomQueriesClear', @QueryMachineCustomQueriesClear);
  Script.Sub_0051A78C(' function QueryMachineCustomQueriesCount : Integer', @QueryMachineCustomQueriesCount);
  Script.Sub_0051A78C(' function QueryMachineGetStateMachineHandle : Integer', @QueryMachineGetStateMachineHandle);
  Script.Sub_0051A78C('procedure QueryMachineExecuteState(const state : String; const exechandle : Integer; const execevent : String)', @QueryMachineExecuteState);
  Script.Sub_0051A78C(' function QueryMachineIsResultHandle(const handle : Integer) : Boolean', @QueryMachineIsResultHandle);
  Script.Sub_0051A78C(' function QueryMachineIsQueryHandle(const handle : Integer) : Boolean', @QueryMachineIsQueryHandle);
  Script.Sub_0051A78C(' function QueryMachineIsExecutedEvent : Boolean', @QueryMachineIsExecutedEvent);
  Script.Sub_0051A78C(' function QueryMachineGetExecutedHandle : Integer', @QueryMachineGetExecutedHandle);
  Script.Sub_0051A78C(' function QueryMachineGetExecutedEvent : String', @QueryMachineGetExecutedEvent);
  Script.Sub_0051A78C(' function QueryMachineGetOnInitial : String', @QueryMachineGetOnInitial);
  Script.Sub_0051A78C('procedure QueryMachineSetOnInitial(const val : String)', @QueryMachineSetOnInitial);
  Script.Sub_0051A78C(' function QueryMachineGetOnAfterLoad : String', @QueryMachineGetOnAfterLoad);
  Script.Sub_0051A78C('procedure QueryMachineSetOnAfterLoad(const val : String)', @QueryMachineSetOnAfterLoad);
  Script.Sub_0051A78C(' function QueryMachineGetOnBeforeSave : String', @QueryMachineGetOnBeforeSave);
  Script.Sub_0051A78C('procedure QueryMachineSetOnBeforeSave(const val : String)', @QueryMachineSetOnBeforeSave);
  Script.Sub_0051A78C(' function QueryMachineGetCustomOnInitial : String', @QueryMachineGetCustomOnInitial);
  Script.Sub_0051A78C('procedure QueryMachineSetCustomOnInitial(const val : String)', @QueryMachineSetCustomOnInitial);
  Script.Sub_0051A78C(' function QueryMachineGetCustomOnAfterLoad : String', @QueryMachineGetCustomOnAfterLoad);
  Script.Sub_0051A78C('procedure QueryMachineSetCustomOnAfterLoad(const val : String)', @QueryMachineSetCustomOnAfterLoad);
  Script.Sub_0051A78C(' function QueryMachineGetCustomOnBeforeSave : String', @QueryMachineGetCustomOnBeforeSave);
  Script.Sub_0051A78C('procedure QueryMachineSetCustomOnBeforeSave(const val : String)', @QueryMachineSetCustomOnBeforeSave);
  Script.Sub_0051A78C(' function QueryMachineGetQueriesHandle : Integer', @QueryMachineGetQueriesHandle);
  Script.Sub_0051A78C(' function QueryMachineGetCustomQueriesHandle : Integer', @QueryMachineGetCustomQueriesHandle);
  Script.Sub_0051A78C(' function QueryMachineQueriesAdd(const querieshandle : Integer) : Integer', @QueryMachineQueriesAdd);
  Script.Sub_0051A78C('procedure QueryMachineQueriesDelete(const querieshandle, index : Integer)', @QueryMachineQueriesDelete);
  Script.Sub_0051A78C(' function QueryMachineQueriesInsert(const querieshandle, index : Integer) : Integer', @QueryMachineQueriesInsert);
  Script.Sub_0051A78C(' function QueryMachineQueriesRemove(const querieshandle, queryhandle : Integer) : Integer', @QueryMachineQueriesRemove);
  Script.Sub_0051A78C(' function QueryMachineQueriesCount(const querieshandle : Integer) : Integer', @QueryMachineQueriesCount);
  Script.Sub_0051A78C('procedure QueryMachineQueriesClear(const querieshandle : Integer)', @QueryMachineQueriesClear);
  Script.Sub_0051A78C(' function QueryMachineQueriesIndexOfByHandle(const querieshandle, queryhandle : Integer) : Integer', @QueryMachineQueriesIndexOfByHandle);
  Script.Sub_0051A78C(' function QueryMachineQueriesIndexOfByID(const querieshandle : Integer; const cid : String) : Integer', @QueryMachineQueriesIndexOfByID);
  Script.Sub_0051A78C(' function QueryMachineQueriesGetByIndex(const querieshandle, index : Integer) : Integer', @QueryMachineQueriesGetByIndex);
  Script.Sub_0051A78C(' function QueryMachineQueriesGetByID(const querieshandle : Integer; const cid : String) : Integer', @QueryMachineQueriesGetByID);
  Script.Sub_0051A78C(' function QueryMachineQueriesGetOrAddByID(const querieshandle : Integer; const cid : String) : Integer', @QueryMachineQueriesGetOrAddByID);
  Script.Sub_0051A78C(' function QueryMachineQueryGetQueries(const queryhandle : Integer) : Integer', @QueryMachineQueryGetQueries);
  Script.Sub_0051A78C('procedure QueryMachineQueryAssign(const queryhandle, sourcequeryhandle : Integer)', @QueryMachineQueryAssign);
  Script.Sub_0051A78C('procedure QueryMachineQueryExecuteState(const queryhandle : Integer; const state : String; const execevent : String)', @QueryMachineQueryExecuteState);
  Script.Sub_0051A78C('procedure QueryMachineQueryDoCreateExecute(const queryhandle : Integer)', @QueryMachineQueryDoCreateExecute);
  Script.Sub_0051A78C('procedure QueryMachineQueryDoParserExecute(const queryhandle : Integer)', @QueryMachineQueryDoParserExecute);
  Script.Sub_0051A78C('procedure QueryMachineQueryDoCloseExecute(const queryhandle : Integer)', @QueryMachineQueryDoCloseExecute);
  Script.Sub_0051A78C('procedure QueryMachineQueryDoProgressExecute(const queryhandle : Integer)', @QueryMachineQueryDoProgressExecute);
  Script.Sub_0051A78C(' function QueryMachineQueryGetResults(const queryhandle : Integer) : Integer', @QueryMachineQueryGetResults);
  Script.Sub_0051A78C(' function QueryMachineQueryGetID(const queryhandle : Integer) : String', @QueryMachineQueryGetID);
  Script.Sub_0051A78C('procedure QueryMachineQuerySetID(const queryhandle : Integer; const cid : String)', @QueryMachineQuerySetID);
  Script.Sub_0051A78C(' function QueryMachineQueryGetTable(const queryhandle : Integer) : String', @QueryMachineQueryGetTable);
  Script.Sub_0051A78C('procedure QueryMachineQuerySetTable(const queryhandle : Integer; const table : String)', @QueryMachineQuerySetTable);
  Script.Sub_0051A78C(' function QueryMachineQueryGetKey(const queryhandle : Integer) : String', @QueryMachineQueryGetKey);
  Script.Sub_0051A78C(' function QueryMachineQueryGetKeyValue(const queryhandle : Integer) : String', @QueryMachineQueryGetKeyValue);
  Script.Sub_0051A78C('procedure QueryMachineQuerySetKey(const queryhandle : Integer; const key : String)', @QueryMachineQuerySetKey);
  Script.Sub_0051A78C(' function QueryMachineQueryGetClear(const queryhandle : Integer) : Boolean)', @QueryMachineQueryGetClear);
  Script.Sub_0051A78C('procedure QueryMachineQuerySetClear(const queryhandle : Integer; const clear : Boolean)', @QueryMachineQuerySetClear);
  Script.Sub_0051A78C(' function QueryMachineQueryGetHistory(const queryhandle : Integer) : Boolean)', @QueryMachineQueryGetHistory);
  Script.Sub_0051A78C('procedure QueryMachineQuerySetHistory(const queryhandle : Integer; const history : Boolean)', @QueryMachineQuerySetHistory);
  Script.Sub_0051A78C(' function QueryMachineQueryGetIcon(const queryhandle : Integer) : String', @QueryMachineQueryGetIcon);
  Script.Sub_0051A78C('procedure QueryMachineQuerySetIcon(const queryhandle : Integer; const icon : String)', @QueryMachineQuerySetIcon);
  Script.Sub_0051A78C(' function QueryMachineQueryGetStyle(const queryhandle : Integer) : String', @QueryMachineQueryGetStyle);
  Script.Sub_0051A78C('procedure QueryMachineQuerySetStyle(const queryhandle : Integer; const style : String)', @QueryMachineQuerySetStyle);
  Script.Sub_0051A78C(' function QueryMachineQueryGetCaption(const queryhandle : Integer) : String', @QueryMachineQueryGetCaption);
  Script.Sub_0051A78C(' function QueryMachineQueryGetCaptionValue(const queryhandle : Integer) : String', @QueryMachineQueryGetCaptionValue);
  Script.Sub_0051A78C('procedure QueryMachineQuerySetCaption(const queryhandle : Integer; const caption : String)', @QueryMachineQuerySetCaption);
  Script.Sub_0051A78C(' function QueryMachineQueryGetBackgroundImage(const queryhandle : Integer) : String', @QueryMachineQueryGetBackgroundImage);
  Script.Sub_0051A78C('procedure QueryMachineQuerySetBackgroundImage(const queryhandle : Integer; const backgroundimage : String)', @QueryMachineQuerySetBackgroundImage);
  Script.Sub_0051A78C(' function QueryMachineQueryGetPriority(const queryhandle : Integer) : Integer', @QueryMachineQueryGetPriority);
  Script.Sub_0051A78C('procedure QueryMachineQuerySetPriority(const queryhandle : Integer; const priority : Integer)', @QueryMachineQuerySetPriority);
  Script.Sub_0051A78C(' function QueryMachineQueryGetOnCreate(const queryhandle : Integer) : String', @QueryMachineQueryGetOnCreate);
  Script.Sub_0051A78C('procedure QueryMachineQuerySetOnCreate(const queryhandle : Integer; const oncreate : String)', @QueryMachineQuerySetOnCreate);
  Script.Sub_0051A78C(' function QueryMachineQueryGetOnParser(const queryhandle : Integer) : String', @QueryMachineQueryGetOnParser);
  Script.Sub_0051A78C('procedure QueryMachineQuerySetOnParser(const queryhandle : Integer; const onparser : String)', @QueryMachineQuerySetOnParser);
  Script.Sub_0051A78C(' function QueryMachineQueryGetOnClose(const queryhandle : Integer) : String', @QueryMachineQueryGetOnClose);
  Script.Sub_0051A78C('procedure QueryMachineQuerySetOnClose(const queryhandle : Integer; const onclose : String)', @QueryMachineQuerySetOnClose);
  Script.Sub_0051A78C(' function QueryMachineQueryGetOnProgress(const queryhandle : Integer) : String', @QueryMachineQueryGetOnProgress);
  Script.Sub_0051A78C('procedure QueryMachineQuerySetOnProgress(const queryhandle : Integer; const onprogress : String)', @QueryMachineQuerySetOnProgress);
  Script.Sub_0051A78C(' function QueryMachineQueryGetEnable(const queryhandle : Integer) : Boolean', @QueryMachineQueryGetEnable);
  Script.Sub_0051A78C('procedure QueryMachineQuerySetEnable(const queryhandle : Integer; const enable : Boolean)', @QueryMachineQuerySetEnable);
  Script.Sub_0051A78C(' function QueryMachineQueryGetVisible(const queryhandle : Integer) : Boolean', @QueryMachineQueryGetVisible);
  Script.Sub_0051A78C('procedure QueryMachineQuerySetVisible(const queryhandle : Integer; const visible : Boolean)', @QueryMachineQuerySetVisible);
  Script.Sub_0051A78C(' function QueryMachineQueryGetUnique(const queryhandle : Integer) : Boolean', @QueryMachineQueryGetUnique);
  Script.Sub_0051A78C('procedure QueryMachineQuerySetUnique(const queryhandle : Integer; const unique : Boolean)', @QueryMachineQuerySetUnique);
  Script.Sub_0051A78C(' function QueryMachineQueryGetUniqueEnable(const queryhandle : Integer) : Boolean', @QueryMachineQueryGetUniqueEnable);
  Script.Sub_0051A78C('procedure QueryMachineQuerySetUniqueEnable(const queryhandle : Integer; const uniqueenable : Boolean)', @QueryMachineQuerySetUniqueEnable);
  Script.Sub_0051A78C(' function QueryMachineQueryGetCustomParserHandle(const queryhandle : Integer) : Integer', @QueryMachineQueryGetCustomParserHandle);
  Script.Sub_0051A78C(' function QueryMachineResultsGetQuery(const resultshandle : Integer) : Integer', @QueryMachineResultsGetQuery);
  Script.Sub_0051A78C('procedure QueryMachineResultsAssign(const resultshandle, sourceresultshandle : Integer)', @QueryMachineResultsAssign);
  Script.Sub_0051A78C(' function QueryMachineResultsAdd(const resultshandle : Integer) : Integer', @QueryMachineResultsAdd);
  Script.Sub_0051A78C('procedure QueryMachineResultsDelete(const resultshandle, index : Integer)', @QueryMachineResultsDelete);
  Script.Sub_0051A78C(' function QueryMachineResultsInsert(const resultshandle, index : Integer) : Integer', @QueryMachineResultsInsert);
  Script.Sub_0051A78C(' function QueryMachineResultsRemove(const resultshandle, resulthandle : Integer) : Integer', @QueryMachineResultsRemove);
  Script.Sub_0051A78C(' function QueryMachineResultsCount(const resultshandle : Integer) : Integer', @QueryMachineResultsCount);
  Script.Sub_0051A78C('procedure QueryMachineResultsClear(const resultshandle : Integer)', @QueryMachineResultsClear);
  Script.Sub_0051A78C(' function QueryMachineResultsIndexOfByHandle(const resultshandle, resulthandle : Integer) : Integer', @QueryMachineResultsIndexOfByHandle);
  Script.Sub_0051A78C(' function QueryMachineResultsIndexOfByID(const resultshandle : Integer; const cid : String) : Integer', @QueryMachineResultsIndexOfByID);
  Script.Sub_0051A78C(' function QueryMachineResultsGetByIndex(const resultshandle, index : Integer) : Integer', @QueryMachineResultsGetByIndex);
  Script.Sub_0051A78C(' function QueryMachineResultsGetByID(const resultshandle : Integer; const cid : String) : Integer', @QueryMachineResultsGetByID);
  Script.Sub_0051A78C(' function QueryMachineResultsGetOrAddByID(const resultshandle : Integer; const cid : String) : Integer', @QueryMachineResultsGetOrAddByID);
  Script.Sub_0051A78C(' function QueryMachineResultGetResults(const resulthandle : Integer) : Integer', @QueryMachineResultGetResults);
  Script.Sub_0051A78C(' function QueryMachineResultGetQuery(const resulthandle : Integer) : Integer', @QueryMachineResultGetQuery);
  Script.Sub_0051A78C('procedure QueryMachineResultAssign(const resulthandle, sourceresulthandle : Integer)', @QueryMachineResultAssign);
  Script.Sub_0051A78C('procedure QueryMachineResultExecuteState(const resulthandle : Integer; const state : String; const execevent : String)', @QueryMachineResultExecuteState);
  Script.Sub_0051A78C('procedure QueryMachineResultDoParserExecute(const resulthandle : Integer)', @QueryMachineResultDoParserExecute);
  Script.Sub_0051A78C('procedure QueryMachineResultDoCreateExecute(const resulthandle : Integer)', @QueryMachineResultDoCreateExecute);
  Script.Sub_0051A78C('procedure QueryMachineResultDoSelectExecute(const resulthandle : Integer)', @QueryMachineResultDoSelectExecute);
  Script.Sub_0051A78C('procedure QueryMachineResultDoTargetCollideExecute(const resulthandle : Integer)', @QueryMachineResultDoTargetCollideExecute);
  Script.Sub_0051A78C('procedure QueryMachineResultDoTargetUncollideExecute(const resulthandle : Integer)', @QueryMachineResultDoTargetUncollideExecute);
  Script.Sub_0051A78C(' function QueryMachineResultGetID(const resulthandle : Integer) : String', @QueryMachineResultGetID);
  Script.Sub_0051A78C('procedure QueryMachineResultSetID(const resulthandle : Integer; const cid : String)', @QueryMachineResultSetID);
  Script.Sub_0051A78C(' function QueryMachineResultGetTable(const resulthandle : Integer) : String', @QueryMachineResultGetTable);
  Script.Sub_0051A78C('procedure QueryMachineResultSetTable(const resulthandle : Integer; const table : String)', @QueryMachineResultSetTable);
  Script.Sub_0051A78C(' function QueryMachineResultGetKey(const resulthandle : Integer) : String', @QueryMachineResultGetKey);
  Script.Sub_0051A78C(' function QueryMachineResultGetKeyValue(const resulthandle : Integer) : String', @QueryMachineResultGetKeyValue);
  Script.Sub_0051A78C('procedure QueryMachineResultSetKey(const resulthandle : Integer; const key : String)', @QueryMachineResultSetKey);
  Script.Sub_0051A78C(' function QueryMachineResultGetEnable(const resulthandle : Integer) : Boolean', @QueryMachineResultGetEnable);
  Script.Sub_0051A78C('procedure QueryMachineResultSetEnable(const resulthandle : Integer; const enable : Boolean)', @QueryMachineResultSetEnable);
  Script.Sub_0051A78C(' function QueryMachineResultGetVisible(const resulthandle : Integer) : Boolean', @QueryMachineResultGetVisible);
  Script.Sub_0051A78C('procedure QueryMachineResultSetVisible(const resulthandle : Integer; const visible : Boolean)', @QueryMachineResultSetVisible);
  Script.Sub_0051A78C(' function QueryMachineResultGetNextQuery(const resulthandle : Integer) : String', @QueryMachineResultGetNextQuery);
  Script.Sub_0051A78C('procedure QueryMachineResultSetNextQuery(const resulthandle : Integer; const nextQuery : String)', @QueryMachineResultSetNextQuery);
  Script.Sub_0051A78C(' function QueryMachineResultGetIcon(const resulthandle : Integer) : String', @QueryMachineResultGetIcon);
  Script.Sub_0051A78C('procedure QueryMachineResultSetIcon(const resulthandle : Integer; const icon : String)', @QueryMachineResultSetIcon);
  Script.Sub_0051A78C(' function QueryMachineResultGetStyle(const resulthandle : Integer) : String', @QueryMachineResultGetStyle);
  Script.Sub_0051A78C('procedure QueryMachineResultSetStyle(const resulthandle : Integer; const style : String)', @QueryMachineResultSetStyle);
  Script.Sub_0051A78C(' function QueryMachineResultGetOnParser(const resulthandle : Integer) : String', @QueryMachineResultGetOnParser);
  Script.Sub_0051A78C('procedure QueryMachineResultSetOnParser(const resulthandle : Integer; const onparser : String)', @QueryMachineResultSetOnParser);
  Script.Sub_0051A78C(' function QueryMachineResultGetOnCreate(const resulthandle : Integer) : String', @QueryMachineResultGetOnCreate);
  Script.Sub_0051A78C('procedure QueryMachineResultSetOnCreate(const resulthandle : Integer; const oncreate : String)', @QueryMachineResultSetOnCreate);
  Script.Sub_0051A78C(' function QueryMachineResultGetOnSelect(const resulthandle : Integer) : String', @QueryMachineResultGetOnSelect);
  Script.Sub_0051A78C('procedure QueryMachineResultSetOnSelect(const resulthandle : Integer; const onselect : String)', @QueryMachineResultSetOnSelect);
  Script.Sub_0051A78C(' function QueryMachineResultGetTagInteger(const resulthandle : Integer) : Integer', @QueryMachineResultGetTagInteger);
  Script.Sub_0051A78C('procedure QueryMachineResultSetTagInteger(const resulthandle : Integer; const taginteger : Integer)', @QueryMachineResultSetTagInteger);
  Script.Sub_0051A78C(' function QueryMachineResultGetTagString(const resulthandle : Integer) : String', @QueryMachineResultGetTagString);
  Script.Sub_0051A78C('procedure QueryMachineResultSetTagString(const resulthandle : Integer; const tagstring : String)', @QueryMachineResultSetTagString);
  Script.Sub_0051A78C(' function QueryMachineResultGetTagFloat(const resulthandle : Integer) : Float', @QueryMachineResultGetTagFloat);
  Script.Sub_0051A78C('procedure QueryMachineResultSetTagFloat(const resulthandle : Integer; const tagfloat : Float)', @QueryMachineResultSetTagFloat);
  Script.Sub_0051A78C(' function QueryMachineResultGetTargetObject(const resulthandle : Integer) : String', @QueryMachineResultGetTargetObject);
  Script.Sub_0051A78C('procedure QueryMachineResultSetTargetObject(const resulthandle : Integer; const targetobject : String)', @QueryMachineResultSetTargetObject);
  Script.Sub_0051A78C(' function QueryMachineResultGetTargetUniqID(const resulthandle : Integer) : Integer', @QueryMachineResultGetTargetUniqID);
  Script.Sub_0051A78C('procedure QueryMachineResultSetTargetUniqID(const resulthandle : Integer; const targetuniqid : Integer)', @QueryMachineResultSetTargetUniqID);
  Script.Sub_0051A78C(' function QueryMachineResultGetTargetPlayerName(const resulthandle : Integer) : String', @QueryMachineResultGetTargetPlayerName);
  Script.Sub_0051A78C('procedure QueryMachineResultSetTargetPlayerName(const resulthandle : Integer; const targetplayername : String)', @QueryMachineResultSetTargetPlayerName);
  Script.Sub_0051A78C(' function QueryMachineResultGetTargetCustomName(const resulthandle : Integer) : String', @QueryMachineResultGetTargetCustomName);
  Script.Sub_0051A78C('procedure QueryMachineResultSetTargetCustomName(const resulthandle : Integer; const targetcustomname : String)', @QueryMachineResultSetTargetCustomName);
  Script.Sub_0051A78C(' function QueryMachineResultGetTargetQueryID(const resulthandle : Integer) : String', @QueryMachineResultGetTargetQueryID);
  Script.Sub_0051A78C('procedure QueryMachineResultSetTargetQueryID(const resulthandle : Integer; const targetqueryid : String)', @QueryMachineResultSetTargetQueryID);
  Script.Sub_0051A78C(' function QueryMachineResultGetTargetMarkerID(const resulthandle : Integer) : Integer', @QueryMachineResultGetTargetMarkerID);
  Script.Sub_0051A78C('procedure QueryMachineResultSetTargetMarkerID(const resulthandle : Integer; const targetmarkerid : Integer)', @QueryMachineResultSetTargetMarkerID);
  Script.Sub_0051A78C(' function QueryMachineResultGetTargetDoCollide(const resulthandle : Integer) : Boolean', @QueryMachineResultGetTargetDoCollide);
  Script.Sub_0051A78C('procedure QueryMachineResultSetTargetDoCollide(const resulthandle : Integer; const targetdocollide : Boolean)', @QueryMachineResultSetTargetDoCollide);
  Script.Sub_0051A78C(' function QueryMachineResultGetTargetDoUncollide(const resulthandle : Integer) : Boolean', @QueryMachineResultGetTargetDoUncollide);
  Script.Sub_0051A78C('procedure QueryMachineResultSetTargetDoUncollide(const resulthandle : Integer; const targetdouncollide : Boolean)', @QueryMachineResultSetTargetDoUncollide);
  Script.Sub_0051A78C(' function QueryMachineResultGetTargetOnCollide(const resulthandle : Integer) : String', @QueryMachineResultGetTargetOnCollide);
  Script.Sub_0051A78C('procedure QueryMachineResultSetTargetOnCollide(const resulthandle : Integer; const targetoncollide : String)', @QueryMachineResultSetTargetOnCollide);
  Script.Sub_0051A78C(' function QueryMachineResultGetTargetOnUncollide(const resulthandle : Integer) : String', @QueryMachineResultGetTargetOnUncollide);
  Script.Sub_0051A78C('procedure QueryMachineResultSetTargetOnUncollide(const resulthandle : Integer; const targetonuncollide : String)', @QueryMachineResultSetTargetOnUncollide);
  Script.Sub_0051A78C(' function QueryMachineResultGetDisableQueryID(const resulthandle : Integer) : String', @QueryMachineResultGetDisableQueryID);
  Script.Sub_0051A78C('procedure QueryMachineResultSetDisableQueryID(const resulthandle : Integer; const val : String)', @QueryMachineResultSetDisableQueryID);
  Script.Sub_0051A78C(' function QueryMachineResultGetDisableResultID(const resulthandle : Integer) : String', @QueryMachineResultGetDisableResultID);
  Script.Sub_0051A78C('procedure QueryMachineResultSetDisableResultID(const resulthandle : Integer; const val : String)', @QueryMachineResultSetDisableResultID);
  Script.Sub_0051A78C(' function QueryMachineResultGetNextResultID(const resulthandle : Integer) : String', @QueryMachineResultGetNextResultID);
  Script.Sub_0051A78C('procedure QueryMachineResultSetNextResultID(const resulthandle : Integer; const val : String)', @QueryMachineResultSetNextResultID);
  Script.Sub_0051A78C(' function QueryMachineResultGetCustomParserHandle(const resulthandle : Integer) : Integer', @QueryMachineResultGetCustomParserHandle);
  Script.Sub_0051A78C('procedure QueryMachineQuestSaveToParserFile(const filename : String)', @QueryMachineQuestSaveToParserFile);
  Script.Sub_0051A78C('procedure QueryMachineQuestLoadFromParserFile(const filename : String)', @QueryMachineQuestLoadFromParserFile);
  Script.Sub_0051A78C(' function QueryMachineQuestQueryLast : Integer', @QueryMachineQuestQueryLast);
  Script.Sub_0051A78C(' function QueryMachineQuestQueryGet(const id : String) : Integer', @QueryMachineQuestQueryGet);
  Script.Sub_0051A78C('procedure QueryMachineQuestQueryDelete(const id : String)', @QueryMachineQuestQueryDelete);
  Script.Sub_0051A78C('procedure QueryMachineQuestQueryDeleteLast', @QueryMachineQuestQueryDeleteLast);
  Script.Sub_0051A78C(' function QueryMachineQuestQueryCreate(const id : String) : Integer', @QueryMachineQuestQueryCreate);
  Script.Sub_0051A78C(' function QueryMachineQuestQueryAddNew(const id : String) : Integer', @QueryMachineQuestQueryAddNew);
  Script.Sub_0051A78C('procedure QueryMachineQuestQueriesClear', @QueryMachineQuestQueriesClear);
  Script.Sub_0051A78C(' function QueryMachineQuestQueriesCount : Integer', @QueryMachineQuestQueriesCount);
  Script.Sub_0051A78C(' function QueryMachineGetQuestOnInitial : String', @QueryMachineGetQuestOnInitial);
  Script.Sub_0051A78C('procedure QueryMachineSetQuestOnInitial(const val : String)', @QueryMachineSetQuestOnInitial);
  Script.Sub_0051A78C(' function QueryMachineGetQuestOnAfterLoad : String', @QueryMachineGetQuestOnAfterLoad);
  Script.Sub_0051A78C('procedure QueryMachineSetQuestOnAfterLoad(const val : String)', @QueryMachineSetQuestOnAfterLoad);
  Script.Sub_0051A78C(' function QueryMachineGetQuestOnBeforeSave : String', @QueryMachineGetQuestOnBeforeSave);
  Script.Sub_0051A78C('procedure QueryMachineSetQuestOnBeforeSave(const val : String)', @QueryMachineSetQuestOnBeforeSave);
  Script.Sub_0051A78C(' function QueryMachineGetQuestQueriesHandle : Integer', @QueryMachineGetQuestQueriesHandle);
  Script.Sub_0051A78C(' function QueryMachineGetQuestOnProgress : String', @QueryMachineGetQuestOnProgress);
  Script.Sub_0051A78C('procedure QueryMachineSetQuestOnProgress(const val : String)', @QueryMachineSetQuestOnProgress);
  Script.Sub_0051A78C(' function QueryMachineGetQuestProgressInterval : Integer', @QueryMachineGetQuestProgressInterval);
  Script.Sub_0051A78C('procedure QueryMachineSetQuestProgressInterval(const val : Integer)', @QueryMachineSetQuestProgressInterval);
  Script.Sub_0051A78C(' function QueryMachineGetQuestOnAfterBattle : String', @QueryMachineGetQuestOnAfterBattle);
  Script.Sub_0051A78C('procedure QueryMachineSetQuestOnAfterBattle(const val : String)', @QueryMachineSetQuestOnAfterBattle);
  Script.Sub_0051A78C(' function QueryMachineGetQuestOnBeforeBattle : String', @QueryMachineGetQuestOnBeforeBattle);
  Script.Sub_0051A78C('procedure QueryMachineSetQuestOnBeforeBattle(const val : String)', @QueryMachineSetQuestOnBeforeBattle);
  Script.Sub_0051A78C(' function QueryMachineGetQuestOnChangeArmy : String', @QueryMachineGetQuestOnChangeArmy);
  Script.Sub_0051A78C('procedure QueryMachineSetQuestOnChangeArmy(const val : String)', @QueryMachineSetQuestOnChangeArmy);
  Script.Sub_0051A78C(' function QueryMachineGetQuestOnChangeInventory : String', @QueryMachineGetQuestOnChangeInventory);
  Script.Sub_0051A78C('procedure QueryMachineSetQuestOnChangeInventory(const val : String)', @QueryMachineSetQuestOnChangeInventory);
  Script.Sub_0051A78C(' function QueryMachineGetQuestOnCollideObject : String', @QueryMachineGetQuestOnCollideObject);
  Script.Sub_0051A78C('procedure QueryMachineSetQuestOnCollideObject(const val : String)', @QueryMachineSetQuestOnCollideObject);
  Script.Sub_0051A78C(' function QueryMachineGetQuestOnUncollideObject : String', @QueryMachineGetQuestOnUncollideObject);
  Script.Sub_0051A78C('procedure QueryMachineSetQuestOnUncollideObject(const val : String)', @QueryMachineSetQuestOnUncollideObject);
  Script.Sub_0051A78C('procedure QueryMachineExecuteQuestOnAfterBattle', @QueryMachineExecuteQuestOnAfterBattle);
  Script.Sub_0051A78C('procedure QueryMachineExecuteQuestOnBeforeBattle', @QueryMachineExecuteQuestOnBeforeBattle);
  Script.Sub_0051A78C('procedure QueryMachineExecuteQuestOnChangeArmy', @QueryMachineExecuteQuestOnChangeArmy);
  Script.Sub_0051A78C('procedure QueryMachineExecuteQuestOnChangeInventory', @QueryMachineExecuteQuestOnChangeInventory);
  Script.Sub_0051A78C('procedure QueryMachineExecuteQuestOnCollideObject', @QueryMachineExecuteQuestOnCollideObject);
  Script.Sub_0051A78C('procedure QueryMachineExecuteQuestOnUncollideObject', @QueryMachineExecuteQuestOnUncollideObject);
end;

procedure Sub_006E0900(Script: TDSUnit);
begin
  RegisterQueryMachine(Script);
end;

end.
