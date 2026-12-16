// =============================================================== //
// Anonymous bucket: 0x006exxxx  (21 functions)
// =============================================================== //
//
// Table of contents:
//   FUN_006e0900             @ 006e0900  body=3579, c=1/0
//   FUN_006e7cec             @ 006e7cec  body=1454, c=1/0
//   FUN_006eb640             @ 006eb640  body=230, c=1/0
//   FUN_006ebbe0             @ 006ebbe0  body=98, c=1/5
//   FUN_006ebc44             @ 006ebc44  body=83, c=1/4
//   FUN_006ebe50             @ 006ebe50  body=47, c=2/1
//   FUN_006ecb9c             @ 006ecb9c  body=58, c=0/1
//   FUN_006ecbe8             @ 006ecbe8  body=3, c=2/0
//   FUN_006ecbec             @ 006ecbec  body=24, c=2/0
//   FUN_006ecc04             @ 006ecc04  body=8, c=2/0
//   FUN_006ecc0c             @ 006ecc0c  body=4, c=2/0
//   FUN_006ecc10             @ 006ecc10  body=37, c=0/0
//   FUN_006ecc98             @ 006ecc98  body=8, c=1/1
//   FUN_006ecca0             @ 006ecca0  body=255, c=1/8
//   FUN_006ece00             @ 006ece00  body=79, c=2/1
//   FUN_006ece58             @ 006ece58  body=11, c=4/0
//   FUN_006ece64             @ 006ece64  body=68, c=1/1
//   FUN_006eceb8             @ 006eceb8  body=291, c=1/10
//   FUN_006ecff8             @ 006ecff8  body=291, c=1/10
//   FUN_006ed1e0             @ 006ed1e0  body=13, c=1/1
//   FUN_006ed1f0             @ 006ed1f0  body=7662, c=2/9
//
// =============================================================== //

// --- FUN_006e0900  @006e0900  body=3579  c=1/0 ---
//   callers: FUN_00706880


undefined4 FUN_006e0900(int *param_1)

{
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure QueryMachineSaveRuntimeToParserFile(const filename : String; states, variables, queries, custom, quest : Boolean)"
             ,QueryMachineSaveRuntimeToParserFile);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure QueryMachineLoadRuntimeFromParserFile(const filename : String; states, variables, queries, custom, quest : Boolean)"
             ,QueryMachineLoadRuntimeFromParserFile);
  (**(code **)(*param_1 + 0x30))(param_1,"procedure QueryMachineDestroy",QueryMachineDestroy);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure QueryMachineSaveToParserFile(const filename : String)",
             QueryMachineSaveToParserFile);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure QueryMachineLoadFromParserFile(const filename : String)",
             QueryMachineLoadFromParserFile);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure QueryMachineCustomSaveToParserFile(const filename : String)",
             QueryMachineCustomSaveToParserFile);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure QueryMachineCustomLoadFromParserFile(const filename : String)",
             QueryMachineCustomLoadFromParserFile);
  (**(code **)(*param_1 + 0x30))
            (param_1," function QueryMachineCustomQueryLast : Integer",QueryMachineCustomQueryLast);
  (**(code **)(*param_1 + 0x30))
            (param_1," function QueryMachineCustomQueryGet(const id : String) : Integer",
             QueryMachineCustomQueryGet);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure QueryMachineCustomQueryDelete(const id : String)",
             QueryMachineCustomQueryDelete);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure QueryMachineCustomQueryDeleteLast",QueryMachineCustomQueryDeleteLast
            );
  (**(code **)(*param_1 + 0x30))
            (param_1," function QueryMachineCustomQueryCreate(const id : String) : Integer",
             QueryMachineCustomQueryCreate);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure QueryMachineCustomQueriesClear",QueryMachineCustomQueriesClear);
  (**(code **)(*param_1 + 0x30))
            (param_1," function QueryMachineCustomQueriesCount : Integer",
             QueryMachineCustomQueriesCount);
  (**(code **)(*param_1 + 0x30))
            (param_1," function QueryMachineGetStateMachineHandle : Integer",
             QueryMachineGetStateMachineHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure QueryMachineExecuteState(const state : String; const exechandle : Integer; const execevent : String)"
             ,QueryMachineExecuteState);
  (**(code **)(*param_1 + 0x30))
            (param_1," function QueryMachineIsResultHandle(const handle : Integer) : Boolean",
             QueryMachineIsResultHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1," function QueryMachineIsQueryHandle(const handle : Integer) : Boolean",
             QueryMachineIsQueryHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1," function QueryMachineIsExecutedEvent : Boolean",QueryMachineIsExecutedEvent);
  (**(code **)(*param_1 + 0x30))
            (param_1," function QueryMachineGetExecutedHandle : Integer",
             QueryMachineGetExecutedHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1," function QueryMachineGetExecutedEvent : String",QueryMachineGetExecutedEvent)
  ;
  (**(code **)(*param_1 + 0x30))
            (param_1," function QueryMachineGetOnInitial : String",QueryMachineGetOnInitial);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure QueryMachineSetOnInitial(const val : String)",
             QueryMachineSetOnInitial);
  (**(code **)(*param_1 + 0x30))
            (param_1," function QueryMachineGetOnAfterLoad : String",QueryMachineGetOnAfterLoad);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure QueryMachineSetOnAfterLoad(const val : String)",
             QueryMachineSetOnAfterLoad);
  (**(code **)(*param_1 + 0x30))
            (param_1," function QueryMachineGetOnBeforeSave : String",QueryMachineGetOnBeforeSave);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure QueryMachineSetOnBeforeSave(const val : String)",
             QueryMachineSetOnBeforeSave);
  (**(code **)(*param_1 + 0x30))
            (param_1," function QueryMachineGetCustomOnInitial : String",
             QueryMachineGetCustomOnInitial);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure QueryMachineSetCustomOnInitial(const val : String)",
             QueryMachineSetCustomOnInitial);
  (**(code **)(*param_1 + 0x30))
            (param_1," function QueryMachineGetCustomOnAfterLoad : String",
             QueryMachineGetCustomOnAfterLoad);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure QueryMachineSetCustomOnAfterLoad(const val : String)",
             QueryMachineSetCustomOnAfterLoad);
  (**(code **)(*param_1 + 0x30))
            (param_1," function QueryMachineGetCustomOnBeforeSave : String",
             QueryMachineGetCustomOnBeforeSave);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure QueryMachineSetCustomOnBeforeSave(const val : String)",
             QueryMachineSetCustomOnBeforeSave);
  (**(code **)(*param_1 + 0x30))
            (param_1," function QueryMachineGetQueriesHandle : Integer",QueryMachineGetQueriesHandle
            );
  (**(code **)(*param_1 + 0x30))
            (param_1," function QueryMachineGetCustomQueriesHandle : Integer",
             QueryMachineGetCustomQueriesHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1," function QueryMachineQueriesAdd(const querieshandle : Integer) : Integer",
             QueryMachineQueriesAdd);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure QueryMachineQueriesDelete(const querieshandle, index : Integer)",
             QueryMachineQueriesDelete);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function QueryMachineQueriesInsert(const querieshandle, index : Integer) : Integer",
             QueryMachineQueriesInsert);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function QueryMachineQueriesRemove(const querieshandle, queryhandle : Integer) : Integer"
             ,QueryMachineQueriesRemove);
  (**(code **)(*param_1 + 0x30))
            (param_1," function QueryMachineQueriesCount(const querieshandle : Integer) : Integer",
             QueryMachineQueriesCount);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure QueryMachineQueriesClear(const querieshandle : Integer)",
             QueryMachineQueriesClear);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function QueryMachineQueriesIndexOfByHandle(const querieshandle, queryhandle : Integer) : Integer"
             ,QueryMachineQueriesIndexOfByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function QueryMachineQueriesIndexOfByID(const querieshandle : Integer; const cid : String) : Integer"
             ,QueryMachineQueriesIndexOfByID);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function QueryMachineQueriesGetByIndex(const querieshandle, index : Integer) : Integer"
             ,QueryMachineQueriesGetByIndex);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function QueryMachineQueriesGetByID(const querieshandle : Integer; const cid : String) : Integer"
             ,QueryMachineQueriesGetByID);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function QueryMachineQueriesGetOrAddByID(const querieshandle : Integer; const cid : String) : Integer"
             ,QueryMachineQueriesGetOrAddByID);
  (**(code **)(*param_1 + 0x30))
            (param_1," function QueryMachineQueryGetQueries(const queryhandle : Integer) : Integer",
             QueryMachineQueryGetQueries);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure QueryMachineQueryAssign(const queryhandle, sourcequeryhandle : Integer)",
             QueryMachineQueryAssign);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure QueryMachineQueryExecuteState(const queryhandle : Integer; const state : String; const execevent : String)"
             ,QueryMachineQueryExecuteState);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure QueryMachineQueryDoCreateExecute(const queryhandle : Integer)",
             QueryMachineQueryDoCreateExecute);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure QueryMachineQueryDoParserExecute(const queryhandle : Integer)",
             QueryMachineQueryDoParserExecute);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure QueryMachineQueryDoCloseExecute(const queryhandle : Integer)",
             QueryMachineQueryDoCloseExecute);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure QueryMachineQueryDoProgressExecute(const queryhandle : Integer)",
             QueryMachineQueryDoProgressExecute);
  (**(code **)(*param_1 + 0x30))
            (param_1," function QueryMachineQueryGetResults(const queryhandle : Integer) : Integer",
             QueryMachineQueryGetResults);
  (**(code **)(*param_1 + 0x30))
            (param_1," function QueryMachineQueryGetID(const queryhandle : Integer) : String",
             QueryMachineQueryGetID);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure QueryMachineQuerySetID(const queryhandle : Integer; const cid : String)",
             QueryMachineQuerySetID);
  (**(code **)(*param_1 + 0x30))
            (param_1," function QueryMachineQueryGetTable(const queryhandle : Integer) : String",
             QueryMachineQueryGetTable);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure QueryMachineQuerySetTable(const queryhandle : Integer; const table : String)"
             ,QueryMachineQuerySetTable);
  (**(code **)(*param_1 + 0x30))
            (param_1," function QueryMachineQueryGetKey(const queryhandle : Integer) : String",
             QueryMachineQueryGetKey);
  (**(code **)(*param_1 + 0x30))
            (param_1," function QueryMachineQueryGetKeyValue(const queryhandle : Integer) : String",
             QueryMachineQueryGetKeyValue);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure QueryMachineQuerySetKey(const queryhandle : Integer; const key : String)",
             QueryMachineQuerySetKey);
  (**(code **)(*param_1 + 0x30))
            (param_1," function QueryMachineQueryGetClear(const queryhandle : Integer) : Boolean)",
             QueryMachineQueryGetClear);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure QueryMachineQuerySetClear(const queryhandle : Integer; const clear : Boolean)"
             ,QueryMachineQuerySetClear);
  (**(code **)(*param_1 + 0x30))
            (param_1," function QueryMachineQueryGetHistory(const queryhandle : Integer) : Boolean)"
             ,QueryMachineQueryGetHistory);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure QueryMachineQuerySetHistory(const queryhandle : Integer; const history : Boolean)"
             ,QueryMachineQuerySetHistory);
  (**(code **)(*param_1 + 0x30))
            (param_1," function QueryMachineQueryGetIcon(const queryhandle : Integer) : String",
             QueryMachineQueryGetIcon);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure QueryMachineQuerySetIcon(const queryhandle : Integer; const icon : String)",
             QueryMachineQuerySetIcon);
  (**(code **)(*param_1 + 0x30))
            (param_1," function QueryMachineQueryGetStyle(const queryhandle : Integer) : String",
             QueryMachineQueryGetStyle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure QueryMachineQuerySetStyle(const queryhandle : Integer; const style : String)"
             ,QueryMachineQuerySetStyle);
  (**(code **)(*param_1 + 0x30))
            (param_1," function QueryMachineQueryGetCaption(const queryhandle : Integer) : String",
             QueryMachineQueryGetCaption);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function QueryMachineQueryGetCaptionValue(const queryhandle : Integer) : String",
             QueryMachineQueryGetCaptionValue);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure QueryMachineQuerySetCaption(const queryhandle : Integer; const caption : String)"
             ,QueryMachineQuerySetCaption);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function QueryMachineQueryGetBackgroundImage(const queryhandle : Integer) : String",
             QueryMachineQueryGetBackgroundImage);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure QueryMachineQuerySetBackgroundImage(const queryhandle : Integer; const backgroundimage : String)"
             ,QueryMachineQuerySetBackgroundImage);
  (**(code **)(*param_1 + 0x30))
            (param_1," function QueryMachineQueryGetPriority(const queryhandle : Integer) : Integer"
             ,QueryMachineQueryGetPriority);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure QueryMachineQuerySetPriority(const queryhandle : Integer; const priority : Integer)"
             ,QueryMachineQuerySetPriority);
  (**(code **)(*param_1 + 0x30))
            (param_1," function QueryMachineQueryGetOnCreate(const queryhandle : Integer) : String",
             QueryMachineQueryGetOnCreate);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure QueryMachineQuerySetOnCreate(const queryhandle : Integer; const oncreate : String)"
             ,QueryMachineQuerySetOnCreate);
  (**(code **)(*param_1 + 0x30))
            (param_1," function QueryMachineQueryGetOnParser(const queryhandle : Integer) : String",
             QueryMachineQueryGetOnParser);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure QueryMachineQuerySetOnParser(const queryhandle : Integer; const onparser : String)"
             ,QueryMachineQuerySetOnParser);
  (**(code **)(*param_1 + 0x30))
            (param_1," function QueryMachineQueryGetOnClose(const queryhandle : Integer) : String",
             QueryMachineQueryGetOnClose);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure QueryMachineQuerySetOnClose(const queryhandle : Integer; const onclose : String)"
             ,QueryMachineQuerySetOnClose);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function QueryMachineQueryGetOnProgress(const queryhandle : Integer) : String",
             QueryMachineQueryGetOnProgress);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure QueryMachineQuerySetOnProgress(const queryhandle : Integer; const onprogress : String)"
             ,QueryMachineQuerySetOnProgress);
  (**(code **)(*param_1 + 0x30))
            (param_1," function QueryMachineQueryGetEnable(const queryhandle : Integer) : Boolean",
             QueryMachineQueryGetEnable);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure QueryMachineQuerySetEnable(const queryhandle : Integer; const enable : Boolean)"
             ,QueryMachineQuerySetEnable);
  (**(code **)(*param_1 + 0x30))
            (param_1," function QueryMachineQueryGetVisible(const queryhandle : Integer) : Boolean",
             QueryMachineQueryGetVisible);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure QueryMachineQuerySetVisible(const queryhandle : Integer; const visible : Boolean)"
             ,QueryMachineQuerySetVisible);
  (**(code **)(*param_1 + 0x30))
            (param_1," function QueryMachineQueryGetUnique(const queryhandle : Integer) : Boolean",
             QueryMachineQueryGetUnique);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure QueryMachineQuerySetUnique(const queryhandle : Integer; const unique : Boolean)"
             ,QueryMachineQuerySetUnique);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function QueryMachineQueryGetUniqueEnable(const queryhandle : Integer) : Boolean",
             QueryMachineQueryGetUniqueEnable);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure QueryMachineQuerySetUniqueEnable(const queryhandle : Integer; const uniqueenable : Boolean)"
             ,QueryMachineQuerySetUniqueEnable);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function QueryMachineQueryGetCustomParserHandle(const queryhandle : Integer) : Integer"
             ,QueryMachineQueryGetCustomParserHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function QueryMachineResultsGetQuery(const resultshandle : Integer) : Integer",
             QueryMachineResultsGetQuery);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure QueryMachineResultsAssign(const resultshandle, sourceresultshandle : Integer)"
             ,QueryMachineResultsAssign);
  (**(code **)(*param_1 + 0x30))
            (param_1," function QueryMachineResultsAdd(const resultshandle : Integer) : Integer",
             QueryMachineResultsAdd);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure QueryMachineResultsDelete(const resultshandle, index : Integer)",
             QueryMachineResultsDelete);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function QueryMachineResultsInsert(const resultshandle, index : Integer) : Integer",
             QueryMachineResultsInsert);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function QueryMachineResultsRemove(const resultshandle, resulthandle : Integer) : Integer"
             ,QueryMachineResultsRemove);
  (**(code **)(*param_1 + 0x30))
            (param_1," function QueryMachineResultsCount(const resultshandle : Integer) : Integer",
             QueryMachineResultsCount);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure QueryMachineResultsClear(const resultshandle : Integer)",
             QueryMachineResultsClear);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function QueryMachineResultsIndexOfByHandle(const resultshandle, resulthandle : Integer) : Integer"
             ,QueryMachineResultsIndexOfByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function QueryMachineResultsIndexOfByID(const resultshandle : Integer; const cid : String) : Integer"
             ,QueryMachineResultsIndexOfByID);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function QueryMachineResultsGetByIndex(const resultshandle, index : Integer) : Integer"
             ,QueryMachineResultsGetByIndex);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function QueryMachineResultsGetByID(const resultshandle : Integer; const cid : String) : Integer"
             ,QueryMachineResultsGetByID);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function QueryMachineResultsGetOrAddByID(const resultshandle : Integer; const cid : String) : Integer"
             ,QueryMachineResultsGetOrAddByID);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function QueryMachineResultGetResults(const resulthandle : Integer) : Integer",
             QueryMachineResultGetResults);
  (**(code **)(*param_1 + 0x30))
            (param_1," function QueryMachineResultGetQuery(const resulthandle : Integer) : Integer",
             QueryMachineResultGetQuery);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure QueryMachineResultAssign(const resulthandle, sourceresulthandle : Integer)",
             QueryMachineResultAssign);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure QueryMachineResultExecuteState(const resulthandle : Integer; const state : String; const execevent : String)"
             ,QueryMachineResultExecuteState);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure QueryMachineResultDoParserExecute(const resulthandle : Integer)",
             QueryMachineResultDoParserExecute);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure QueryMachineResultDoCreateExecute(const resulthandle : Integer)",
             QueryMachineResultDoCreateExecute);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure QueryMachineResultDoSelectExecute(const resulthandle : Integer)",
             QueryMachineResultDoSelectExecute);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure QueryMachineResultDoTargetCollideExecute(const resulthandle : Integer)",
             QueryMachineResultDoTargetCollideExecute);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure QueryMachineResultDoTargetUncollideExecute(const resulthandle : Integer)",
             QueryMachineResultDoTargetUncollideExecute);
  (**(code **)(*param_1 + 0x30))
            (param_1," function QueryMachineResultGetID(const resulthandle : Integer) : String",
             QueryMachineResultGetID);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure QueryMachineResultSetID(const resulthandle : Integer; const cid : String)",
             QueryMachineResultSetID);
  (**(code **)(*param_1 + 0x30))
            (param_1," function QueryMachineResultGetTable(const resulthandle : Integer) : String",
             QueryMachineResultGetTable);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure QueryMachineResultSetTable(const resulthandle : Integer; const table : String)"
             ,QueryMachineResultSetTable);
  (**(code **)(*param_1 + 0x30))
            (param_1," function QueryMachineResultGetKey(const resulthandle : Integer) : String",
             QueryMachineResultGetKey);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function QueryMachineResultGetKeyValue(const resulthandle : Integer) : String",
             QueryMachineResultGetKeyValue);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure QueryMachineResultSetKey(const resulthandle : Integer; const key : String)",
             QueryMachineResultSetKey);
  (**(code **)(*param_1 + 0x30))
            (param_1," function QueryMachineResultGetEnable(const resulthandle : Integer) : Boolean"
             ,QueryMachineResultGetEnable);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure QueryMachineResultSetEnable(const resulthandle : Integer; const enable : Boolean)"
             ,QueryMachineResultSetEnable);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function QueryMachineResultGetVisible(const resulthandle : Integer) : Boolean",
             QueryMachineResultGetVisible);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure QueryMachineResultSetVisible(const resulthandle : Integer; const visible : Boolean)"
             ,QueryMachineResultSetVisible);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function QueryMachineResultGetNextQuery(const resulthandle : Integer) : String",
             QueryMachineResultGetNextQuery);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure QueryMachineResultSetNextQuery(const resulthandle : Integer; const nextQuery : String)"
             ,QueryMachineResultSetNextQuery);
  (**(code **)(*param_1 + 0x30))
            (param_1," function QueryMachineResultGetIcon(const resulthandle : Integer) : String",
             QueryMachineResultGetIcon);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure QueryMachineResultSetIcon(const resulthandle : Integer; const icon : String)"
             ,QueryMachineResultSetIcon);
  (**(code **)(*param_1 + 0x30))
            (param_1," function QueryMachineResultGetStyle(const resulthandle : Integer) : String",
             QueryMachineResultGetStyle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure QueryMachineResultSetStyle(const resulthandle : Integer; const style : String)"
             ,QueryMachineResultSetStyle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function QueryMachineResultGetOnParser(const resulthandle : Integer) : String",
             QueryMachineResultGetOnParser);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure QueryMachineResultSetOnParser(const resulthandle : Integer; const onparser : String)"
             ,QueryMachineResultSetOnParser);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function QueryMachineResultGetOnCreate(const resulthandle : Integer) : String",
             QueryMachineResultGetOnCreate);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure QueryMachineResultSetOnCreate(const resulthandle : Integer; const oncreate : String)"
             ,QueryMachineResultSetOnCreate);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function QueryMachineResultGetOnSelect(const resulthandle : Integer) : String",
             QueryMachineResultGetOnSelect);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure QueryMachineResultSetOnSelect(const resulthandle : Integer; const onselect : String)"
             ,QueryMachineResultSetOnSelect);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function QueryMachineResultGetTagInteger(const resulthandle : Integer) : Integer",
             QueryMachineResultGetTagInteger);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure QueryMachineResultSetTagInteger(const resulthandle : Integer; const taginteger : Integer)"
             ,QueryMachineResultSetTagInteger);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function QueryMachineResultGetTagString(const resulthandle : Integer) : String",
             QueryMachineResultGetTagString);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure QueryMachineResultSetTagString(const resulthandle : Integer; const tagstring : String)"
             ,QueryMachineResultSetTagString);
  (**(code **)(*param_1 + 0x30))
            (param_1," function QueryMachineResultGetTagFloat(const resulthandle : Integer) : Float"
             ,QueryMachineResultGetTagFloat);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure QueryMachineResultSetTagFloat(const resulthandle : Integer; const tagfloat : Float)"
             ,QueryMachineResultSetTagFloat);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function QueryMachineResultGetTargetObject(const resulthandle : Integer) : String",
             QueryMachineResultGetTargetObject);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure QueryMachineResultSetTargetObject(const resulthandle : Integer; const targetobject : String)"
             ,QueryMachineResultSetTargetObject);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function QueryMachineResultGetTargetUniqID(const resulthandle : Integer) : Integer",
             QueryMachineResultGetTargetUniqID);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure QueryMachineResultSetTargetUniqID(const resulthandle : Integer; const targetuniqid : Integer)"
             ,QueryMachineResultSetTargetUniqID);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function QueryMachineResultGetTargetPlayerName(const resulthandle : Integer) : String"
             ,QueryMachineResultGetTargetPlayerName);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure QueryMachineResultSetTargetPlayerName(const resulthandle : Integer; const targetplayername : String)"
             ,QueryMachineResultSetTargetPlayerName);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function QueryMachineResultGetTargetCustomName(const resulthandle : Integer) : String"
             ,QueryMachineResultGetTargetCustomName);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure QueryMachineResultSetTargetCustomName(const resulthandle : Integer; const targetcustomname : String)"
             ,QueryMachineResultSetTargetCustomName);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function QueryMachineResultGetTargetQueryID(const resulthandle : Integer) : String",
             QueryMachineResultGetTargetQueryID);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure QueryMachineResultSetTargetQueryID(const resulthandle : Integer; const targetqueryid : String)"
             ,QueryMachineResultSetTargetQueryID);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function QueryMachineResultGetTargetMarkerID(const resulthandle : Integer) : Integer"
             ,QueryMachineResultGetTargetMarkerID);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure QueryMachineResultSetTargetMarkerID(const resulthandle : Integer; const targetmarkerid : Integer)"
             ,QueryMachineResultSetTargetMarkerID);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function QueryMachineResultGetTargetDoCollide(const resulthandle : Integer) : Boolean"
             ,QueryMachineResultGetTargetDoCollide);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure QueryMachineResultSetTargetDoCollide(const resulthandle : Integer; const targetdocollide : Boolean)"
             ,QueryMachineResultSetTargetDoCollide);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function QueryMachineResultGetTargetDoUncollide(const resulthandle : Integer) : Boolean"
             ,QueryMachineResultGetTargetDoUncollide);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure QueryMachineResultSetTargetDoUncollide(const resulthandle : Integer; const targetdouncollide : Boolean)"
             ,QueryMachineResultSetTargetDoUncollide);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function QueryMachineResultGetTargetOnCollide(const resulthandle : Integer) : String"
             ,QueryMachineResultGetTargetOnCollide);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure QueryMachineResultSetTargetOnCollide(const resulthandle : Integer; const targetoncollide : String)"
             ,QueryMachineResultSetTargetOnCollide);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function QueryMachineResultGetTargetOnUncollide(const resulthandle : Integer) : String"
             ,QueryMachineResultGetTargetOnUncollide);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure QueryMachineResultSetTargetOnUncollide(const resulthandle : Integer; const targetonuncollide : String)"
             ,QueryMachineResultSetTargetOnUncollide);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function QueryMachineResultGetDisableQueryID(const resulthandle : Integer) : String",
             QueryMachineResultGetDisableQueryID);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure QueryMachineResultSetDisableQueryID(const resulthandle : Integer; const val : String)"
             ,QueryMachineResultSetDisableQueryID);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function QueryMachineResultGetDisableResultID(const resulthandle : Integer) : String"
             ,QueryMachineResultGetDisableResultID);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure QueryMachineResultSetDisableResultID(const resulthandle : Integer; const val : String)"
             ,QueryMachineResultSetDisableResultID);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function QueryMachineResultGetNextResultID(const resulthandle : Integer) : String",
             QueryMachineResultGetNextResultID);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure QueryMachineResultSetNextResultID(const resulthandle : Integer; const val : String)"
             ,QueryMachineResultSetNextResultID);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function QueryMachineResultGetCustomParserHandle(const resulthandle : Integer) : Integer"
             ,QueryMachineResultGetCustomParserHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure QueryMachineQuestSaveToParserFile(const filename : String)",
             QueryMachineQuestSaveToParserFile);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure QueryMachineQuestLoadFromParserFile(const filename : String)",
             QueryMachineQuestLoadFromParserFile);
  (**(code **)(*param_1 + 0x30))
            (param_1," function QueryMachineQuestQueryLast : Integer",QueryMachineQuestQueryLast);
  (**(code **)(*param_1 + 0x30))
            (param_1," function QueryMachineQuestQueryGet(const id : String) : Integer",
             QueryMachineQuestQueryGet);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure QueryMachineQuestQueryDelete(const id : String)",
             QueryMachineQuestQueryDelete);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure QueryMachineQuestQueryDeleteLast",QueryMachineQuestQueryDeleteLast);
  (**(code **)(*param_1 + 0x30))
            (param_1," function QueryMachineQuestQueryCreate(const id : String) : Integer",
             QueryMachineQuestQueryCreate);
  (**(code **)(*param_1 + 0x30))
            (param_1," function QueryMachineQuestQueryAddNew(const id : String) : Integer",
             QueryMachineQuestQueryAddNew);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure QueryMachineQuestQueriesClear",QueryMachineQuestQueriesClear);
  (**(code **)(*param_1 + 0x30))
            (param_1," function QueryMachineQuestQueriesCount : Integer",
             QueryMachineQuestQueriesCount);
  (**(code **)(*param_1 + 0x30))
            (param_1," function QueryMachineGetQuestOnInitial : String",
             QueryMachineGetQuestOnInitial);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure QueryMachineSetQuestOnInitial(const val : String)",
             QueryMachineSetQuestOnInitial);
  (**(code **)(*param_1 + 0x30))
            (param_1," function QueryMachineGetQuestOnAfterLoad : String",
             QueryMachineGetQuestOnAfterLoad);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure QueryMachineSetQuestOnAfterLoad(const val : String)",
             QueryMachineSetQuestOnAfterLoad);
  (**(code **)(*param_1 + 0x30))
            (param_1," function QueryMachineGetQuestOnBeforeSave : String",
             QueryMachineGetQuestOnBeforeSave);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure QueryMachineSetQuestOnBeforeSave(const val : String)",
             QueryMachineSetQuestOnBeforeSave);
  (**(code **)(*param_1 + 0x30))
            (param_1," function QueryMachineGetQuestQueriesHandle : Integer",
             QueryMachineGetQuestQueriesHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1," function QueryMachineGetQuestOnProgress : String",
             QueryMachineGetQuestOnProgress);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure QueryMachineSetQuestOnProgress(const val : String)",
             QueryMachineSetQuestOnProgress);
  (**(code **)(*param_1 + 0x30))
            (param_1," function QueryMachineGetQuestProgressInterval : Integer",
             QueryMachineGetQuestProgressInterval);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure QueryMachineSetQuestProgressInterval(const val : Integer)",
             QueryMachineSetQuestProgressInterval);
  (**(code **)(*param_1 + 0x30))
            (param_1," function QueryMachineGetQuestOnAfterBattle : String",
             QueryMachineGetQuestOnAfterBattle);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure QueryMachineSetQuestOnAfterBattle(const val : String)",
             QueryMachineSetQuestOnAfterBattle);
  (**(code **)(*param_1 + 0x30))
            (param_1," function QueryMachineGetQuestOnBeforeBattle : String",
             QueryMachineGetQuestOnBeforeBattle);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure QueryMachineSetQuestOnBeforeBattle(const val : String)",
             QueryMachineSetQuestOnBeforeBattle);
  (**(code **)(*param_1 + 0x30))
            (param_1," function QueryMachineGetQuestOnChangeArmy : String",
             QueryMachineGetQuestOnChangeArmy);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure QueryMachineSetQuestOnChangeArmy(const val : String)",
             QueryMachineSetQuestOnChangeArmy);
  (**(code **)(*param_1 + 0x30))
            (param_1," function QueryMachineGetQuestOnChangeInventory : String",
             QueryMachineGetQuestOnChangeInventory);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure QueryMachineSetQuestOnChangeInventory(const val : String)",
             QueryMachineSetQuestOnChangeInventory);
  (**(code **)(*param_1 + 0x30))
            (param_1," function QueryMachineGetQuestOnCollideObject : String",
             QueryMachineGetQuestOnCollideObject);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure QueryMachineSetQuestOnCollideObject(const val : String)",
             QueryMachineSetQuestOnCollideObject);
  (**(code **)(*param_1 + 0x30))
            (param_1," function QueryMachineGetQuestOnUncollideObject : String",
             QueryMachineGetQuestOnUncollideObject);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure QueryMachineSetQuestOnUncollideObject(const val : String)",
             QueryMachineSetQuestOnUncollideObject);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure QueryMachineExecuteQuestOnAfterBattle",
             QueryMachineExecuteQuestOnAfterBattle);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure QueryMachineExecuteQuestOnBeforeBattle",
             QueryMachineExecuteQuestOnBeforeBattle);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure QueryMachineExecuteQuestOnChangeArmy",
             QueryMachineExecuteQuestOnChangeArmy);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure QueryMachineExecuteQuestOnChangeInventory",
             QueryMachineExecuteQuestOnChangeInventory);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure QueryMachineExecuteQuestOnCollideObject",
             QueryMachineExecuteQuestOnCollideObject);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure QueryMachineExecuteQuestOnUncollideObject",
             QueryMachineExecuteQuestOnUncollideObject);
  return 1;
}


// --- FUN_006e7cec  @006e7cec  body=1454  c=1/0 ---
//   callers: FUN_00706880


undefined4 FUN_006e7cec(int *param_1)

{
  (**(code **)(*param_1 + 0x30))
            (param_1," function ParserCreate(const aparser: String):Integer",ParserCreate);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure ParserClearByHandle(const aparser: Integer)",ParserClearByHandle);
  (**(code **)(*param_1 + 0x30))(param_1,"procedure ParserFree(const aparser: String)",ParserFree);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure ParserFreeByHandle(const aparser: Integer)",ParserFreeByHandle);
  (**(code **)(*param_1 + 0x30))(param_1,"procedure ParserFreeAll",ParserFreeAll);
  (**(code **)(*param_1 + 0x30))(param_1," function ParserSelectMap: Integer",ParserSelectMap);
  (**(code **)(*param_1 + 0x30))(param_1," function ParserSelectUser: Integer",ParserSelectUser);
  (**(code **)(*param_1 + 0x30))
            (param_1," function ParserSelectRecordManager: Integer",ParserSelectRecordManager);
  (**(code **)(*param_1 + 0x30))
            (param_1," function ParserSelectCurrentStateMachine: Integer",
             ParserSelectCurrentStateMachine);
  (**(code **)(*param_1 + 0x30))
            (param_1," function ParserSelectGameObject(const gohandle: Integer): Integer",
             ParserSelectGameObject);
  (**(code **)(*param_1 + 0x30))
            (param_1," function ParserSelectGroup(const grhandle: Integer): Integer",
             ParserSelectGroup);
  (**(code **)(*param_1 + 0x30))
            (param_1," function ParserSelectPlayer(const plhandle: Integer): Integer",
             ParserSelectPlayer);
  (**(code **)(*param_1 + 0x30))
            (param_1," function ParserCreateCurrentStateMachine: Integer",
             ParserCreateCurrentStateMachine);
  (**(code **)(*param_1 + 0x30))
            (param_1," function ParserCreateGameObject(const gohandle: Integer): Integer",
             ParserCreateGameObject);
  (**(code **)(*param_1 + 0x30))
            (param_1," function ParserCreateGroup(const grhandle: Integer): Integer",
             ParserCreateGroup);
  (**(code **)(*param_1 + 0x30))
            (param_1," function ParserCreatePlayer(const plhandle: Integer): Integer",
             ParserCreatePlayer);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure ParserFreeCurrentStateMachine",ParserFreeCurrentStateMachine);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure ParserFreeGameObject(const gohandle: Integer)",ParserFreeGameObject)
  ;
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure ParserFreeGroup(const grhandle: Integer)",ParserFreeGroup);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure ParserFreePlayer(const plhandle: Integer)",ParserFreePlayer);
  (**(code **)(*param_1 + 0x30))
            (param_1," function ParserSelectStateMachineByHandle(const handle: Integer): Integer",
             ParserSelectStateMachineByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1," function ParserCreateStateMachineByHandle(const handle: Integer): Integer",
             ParserCreateStateMachineByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure ParserFreeStateMachineByHandle(const handle: Integer)",
             ParserFreeStateMachineByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1," function ParserSelectByKey(const aparser: String):Integer",ParserSelectByKey)
  ;
  (**(code **)(*param_1 + 0x30))
            (param_1," function ParserSelectByHandle(const aparser: Integer):Integer",
             ParserSelectByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function ParserSelectByHandleByKey(const aparser: Integer; const akey: String):Integer"
             ,ParserSelectByHandleByKey);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function ParserSelectByHandleByIndex(const aparser: Integer; index: Integer):Integer"
             ,ParserSelectByHandleByIndex);
  (**(code **)(*param_1 + 0x30))
            (param_1," function ParserCopyFromByKey(const aparser: String):Boolean",
             ParserCopyFromByKey);
  (**(code **)(*param_1 + 0x30))
            (param_1," function ParserCopyToByKey(const aparser: String):Boolean",ParserCopyToByKey)
  ;
  (**(code **)(*param_1 + 0x30))
            (param_1," function ParserCopyFromByHandle(const aparser: Integer):Boolean",
             ParserCopyFromByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1," function ParserCopyToByHandle(const aparser: Integer):Boolean",
             ParserCopyToByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1," function ParserSaveToFile(const afilename: String): Boolean",ParserSaveToFile
            );
  (**(code **)(*param_1 + 0x30))
            (param_1," function ParserLoadFromFile(const afilename: String): Boolean",
             ParserLoadFromFile);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function ParserSaveToFileByHandle(const parser: Integer; const filename: String): Boolean"
             ,ParserSaveToFileByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function ParserLoadFromFileByHandle(const parser: Integer; const filename: String): Boolean"
             ,ParserLoadFromFileByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1," function ParserGetFilesInRoot(const aroot: String): Boolean",
             ParserGetFilesInRoot);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure ParserSetValueByKey(const akey: String; const avalue: String)",
             ParserSetValueByKey);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure ParserSetWideValueByKey(const akey: String; avaluearg: Integer)",
             ParserSetWideValueByKey);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure ParserSetIntValueByKey(const akey: String; const avalue: Integer)",
             ParserSetIntValueByKey);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure ParserSetFloatValueByKey(const akey: String; const avalue: Float)",
             ParserSetFloatValueByKey);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure ParserSetBoolValueByKey(const akey: String; const avalue: Boolean)",
             ParserSetBoolValueByKey);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure ParserSetValueByIndex(index: Integer; const avalue: String)",
             ParserSetValueByIndex);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure ParserSetWideValueByIndex(index: Integer; avaluearg: Integer)",
             ParserSetWideValueByIndex);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure ParserSetIntValueByIndex(index: Integer; const avalue: Integer)",
             ParserSetIntValueByIndex);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure ParserSetFloatValueByIndex(index: Integer; const avalue: Float)",
             ParserSetFloatValueByIndex);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure ParserSetBoolValueByIndex(index: Integer; const avalue: Boolean)",
             ParserSetBoolValueByIndex);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure ParserSetValueByKeyByHandle(aparser: Integer; const akey: String; const avalue: String)"
             ,ParserSetValueByKeyByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure ParserSetWideValueByKeyByHandle(aparser: Integer; const akey: String; avaluearg: Integer)"
             ,ParserSetWideValueByKeyByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure ParserSetIntValueByKeyByHandle(aparser: Integer; const akey: String; const avalue: Integer)"
             ,ParserSetIntValueByKeyByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure ParserSetFloatValueByKeyByHandle(aparser: Integer; const akey: String; const avalue: Float)"
             ,ParserSetFloatValueByKeyByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure ParserSetBoolValueByKeyByHandle(aparser: Integer; const akey: String; const avalue: Boolean)"
             ,ParserSetBoolValueByKeyByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1," function ParserGetValueByKey(const akey: String): String",ParserGetValueByKey
            );
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure ParserGetWideValueByKey(const akey: String; avaluearg: Integer)",
             ParserGetWideValueByKey);
  (**(code **)(*param_1 + 0x30))
            (param_1," function ParserGetIntValueByKey(const akey: String): Integer",
             ParserGetIntValueByKey);
  (**(code **)(*param_1 + 0x30))
            (param_1," function ParserGetFloatValueByKey(const akey: String): Float",
             ParserGetFloatValueByKey);
  (**(code **)(*param_1 + 0x30))
            (param_1," function ParserGetBoolValueByKey(const akey: String): Boolean",
             ParserGetBoolValueByKey);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function ParserGetValueByKeyByHandle(aparser: Integer; const akey: String): String",
             ParserGetValueByKeyByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure ParserGetWideValueByKeyByHandle(aparser: Integer; const akey: String; avaluearg: Integer)"
             ,ParserGetWideValueByKeyByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function ParserGetIntValueByKeyByHandle(aparser: Integer; const akey: String): Integer"
             ,ParserGetIntValueByKeyByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function ParserGetFloatValueByKeyByHandle(aparser: Integer; const akey: String): Float"
             ,ParserGetFloatValueByKeyByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function ParserGetBoolValueByKeyByHandle(aparser: Integer; const akey: String): Boolean"
             ,ParserGetBoolValueByKeyByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1," function ParserGetValueByIndex(index: Integer): String",ParserGetValueByIndex
            );
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure ParserGetWideValueByIndex(index: Integer; avaluearg: Integer)",
             ParserGetWideValueByIndex);
  (**(code **)(*param_1 + 0x30))
            (param_1," function ParserGetIntValueByIndex(index: Integer): Integer",
             ParserGetIntValueByIndex);
  (**(code **)(*param_1 + 0x30))
            (param_1," function ParserGetFloatValueByIndex(index: Integer): Float",
             ParserGetFloatValueByIndex);
  (**(code **)(*param_1 + 0x30))
            (param_1," function ParserGetBoolValueByIndex(index: Integer): Boolean",
             ParserGetBoolValueByIndex);
  (**(code **)(*param_1 + 0x30))
            (param_1," function ParserGetValueByIndexByHandle(parser, index: Integer): String",
             ParserGetValueByIndexByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure ParserGetWideValueByIndexByHandle(parser, index: Integer; ValueArg: Integer)"
             ,ParserGetWideValueByIndexByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1," function ParserGetIntValueByIndexByHandle(parser, index: Integer): Integer",
             ParserGetIntValueByIndexByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1," function ParserGetFloatValueByIndexByHandle(parser, index: Integer): Float",
             ParserGetFloatValueByIndexByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1," function ParserGetBoolValueByIndexByHandle(parser, index: Integer): Boolean",
             ParserGetBoolValueByIndexByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1," function ParserGetCountByHandle(handle: Integer): Integer",
             ParserGetCountByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1," function ParserGetCountByKey(const akey: String): Integer",
             ParserGetCountByKey);
  (**(code **)(*param_1 + 0x30))
            (param_1," function ParserGetCountByIndex(index: Integer): Integer",
             ParserGetCountByIndex);
  (**(code **)(*param_1 + 0x30))
            (param_1," function ParserGetKeyName(aparser: Integer): String",ParserGetKeyName);
  (**(code **)(*param_1 + 0x30))
            (param_1," function ParserGetKeyIndex(aparser: Integer; aIndex: Integer): String",
             ParserGetKeyIndex);
  (**(code **)(*param_1 + 0x30))
            (param_1," function ParserGetFullKeyName(aparser: Integer): String",ParserGetFullKeyName
            );
  (**(code **)(*param_1 + 0x30))
            (param_1," function ParserGetActiveParserHandle: Integer",ParserGetActiveParserHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1," function ParserGetMaxIntNameOfKey(aparser: Integer): Integer",
             ParserGetMaxIntNameOfKey);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function ParserFindChildIndexByEqualChildKey(const akey: String; const avalue: String):Integer"
             ,ParserFindChildIndexByEqualChildKey);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function ParserFindChildIndexByNotEqualChildKey(const akey: String; const avalue: String):Integer"
             ,ParserFindChildIndexByNotEqualChildKey);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function ParserAddChildByIndex(aparser: Integer; const achild: String): Integer",
             ParserAddChildByIndex);
  (**(code **)(*param_1 + 0x30))
            (param_1," function ParserGetIndexOf(aparser: Integer): Integer",ParserGetIndexOf);
  (**(code **)(*param_1 + 0x30))
            (param_1," function ParserGetParent(aparser: Integer): Integer",ParserGetParent);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "function ParserIsValueExistsByKeyByHandle(aparser: Integer; const akey: String): Boolean"
             ,ParserIsValueExistsByKeyByHandle);
  return 1;
}


// --- FUN_006eb640  @006eb640  body=230  c=1/0 ---
//   callers: FUN_00706880


undefined4 FUN_006eb640(int *param_1)

{
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure DebugDrawClean(const name: string)",DebugDrawClean);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure DebugDrawLine(const name: string; x1, y1, z1, x2, y2, z2: Float; r, g, b: Float)"
             ,DebugDrawLine);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure DebugDrawBox(const name: string; x, y, z, size, r, g, b: Float)",
             DebugDrawBox);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure DebugDrawSphere(const name: string; x, y, z, radius: Float; slices, stacks: Integer; r, g, b: Float)"
             ,DebugDrawSphere);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure DebugDrawAxis(const name: string; x, y, z, nx, ny, nz: Float; r, g, b: Float)"
             ,DebugDrawAxis);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure DebugTextWrite(const id, font, text: string; x, y, z, scale, r, g, b, a: Float; align, layout: Integer)"
             ,DebugTextWrite);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure DebugTextClean(const id: string)",DebugTextClean);
  (**(code **)(*param_1 + 0x30))(param_1," function DebugTextCount: Integer",DebugTextCount);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure DebugTextDelete(const index: Integer)",DebugTextDelete);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure DebugTextWriteByIndex(const index: Integer; id, font, text: string; x, y, z, scale, r, g, b, a: Float; align, layout: Integer)"
             ,DebugTextWriteByIndex);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure DebugTextReadByIndex(const index: Integer; var id, font, text: string; var x, y, z, scale, r, g, b, a: Float; var align, layout: Integer)"
             ,DebugTextReadByIndex);
  (**(code **)(*param_1 + 0x30))
            (param_1," function DebugTextIndexByID(const id: String): Integer",DebugTextIndexByID);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure DebugOGLInfo(var iglvendor: Integer; var iglversion: Integer; var iglrenderer: Integer)"
             ,DebugOGLInfo);
  return 1;
}


// --- FUN_006ebbe0  @006ebbe0  body=98  c=1/5 ---
//   callees: FUN_006ebc44, FUN_00882c50, _Collection_Add, _System_FinalizeRecord, _TObject_AfterConstructionFrame
//   callers: DebugDrawLine


undefined * FUN_006ebbe0(undefined *param_1,char param_2)

{
  undefined *value;
  char extraout_DL;
  char cVar1;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_20;
  
  cVar1 = '\0';
  if (param_2 != '\0') {
    param_1 = (undefined *)_TObject_AfterConstructionFrame();
    cVar1 = extraout_DL;
  }
  FUN_00882c50(param_1,0);
  param_1[0x58] = 0;
  value = (undefined *)FUN_006ebc44(&PTR_LAB_006eb540,1,param_1);
  *(undefined **)(param_1 + 0xf8) = value;
  _Collection_Add(*(TCollection_Internal **)(param_1 + 0x48),value);
  if (cVar1 != '\0') {
    _System_FinalizeRecord(param_1);
    *in_FS_OFFSET = uStack_20;
  }
  return param_1;
}


// --- FUN_006ebc44  @006ebc44  body=83  c=1/4 ---
//   callees: FUN_00881a10, _Collection_Create, _System_FinalizeRecord, _TObject_AfterConstructionFrame
//   callers: FUN_006ebbe0


undefined * FUN_006ebc44(undefined *param_1,char param_2)

{
  int iVar1;
  char extraout_DL;
  char cVar2;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_20;
  
  cVar2 = '\0';
  if (param_2 != '\0') {
    param_1 = (undefined *)_TObject_AfterConstructionFrame();
    cVar2 = extraout_DL;
  }
  FUN_00881a10(param_1,0);
  iVar1 = _Collection_Create(&PTR_FUN_0089d228,1);
  *(int *)(param_1 + 0x48) = iVar1;
  *(undefined1 *)(iVar1 + 0x18) = 0;
  if (cVar2 != '\0') {
    _System_FinalizeRecord(param_1);
    *in_FS_OFFSET = uStack_20;
  }
  return param_1;
}


// --- FUN_006ebe50  @006ebe50  body=47  c=2/1 ---
//   callees: DebugDrawLine
//   callers: DebugDrawBox, DebugDrawSphere


void FUN_006ebe50(void)

{
  char *in_stack_00000004;
  float *in_stack_00000008;
  float *in_stack_0000000c;
  float in_stack_00000010;
  float in_stack_00000014;
  float in_stack_00000018;
  
  DebugDrawLine(in_stack_00000004,*in_stack_00000008,in_stack_00000008[1],in_stack_00000008[2],
                *in_stack_0000000c,in_stack_0000000c[1],in_stack_0000000c[2],in_stack_00000010,
                in_stack_00000014,in_stack_00000018);
  return;
}


// --- FUN_006ecb9c  @006ecb9c  body=58  c=0/1 ---
//   callees: FUN_0089151c


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void FUN_006ecb9c(void)

{
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_10;
  undefined1 *puStack_c;
  undefined1 *puStack_8;
  
  puStack_8 = &stack0xfffffffc;
  puStack_c = &LAB_006ecbd6;
  uStack_10 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_10;
  _DAT_00904930 = _DAT_00904930 + 1;
  if ((_DAT_00904930 == 0) && (DAT_008fa4dc != 0)) {
    FUN_0089151c(&DAT_008fa4dc);
  }
  *in_FS_OFFSET = uStack_10;
  return;
}


// --- FUN_006ecbe8  @006ecbe8  body=3  c=2/0 ---
//   callers: SteamwrapGetAccountIDFromSteamID, SteamwrapGetSteamIDAcc


undefined4 FUN_006ecbe8(undefined4 *param_1)

{
  return *param_1;
}


// --- FUN_006ecbec  @006ecbec  body=24  c=2/0 ---
//   callers: SteamwrapGetAccountInstanceFromSteamID, SteamwrapGetSteamIDAcc


uint FUN_006ecbec(int param_1)

{
  return (uint)(*(uint3 *)(param_1 + 4) & 0xfffff);
}


// --- FUN_006ecc04  @006ecc04  body=8  c=2/0 ---
//   callers: SteamwrapGetAccountTypeFromSteamID, SteamwrapGetSteamIDAcc


byte FUN_006ecc04(int param_1)

{
  return *(byte *)(param_1 + 6) >> 4;
}


// --- FUN_006ecc0c  @006ecc0c  body=4  c=2/0 ---
//   callers: SteamwrapGetSteamIDAcc, SteamwrapGetUniverseFromSteamID


undefined1 FUN_006ecc0c(int param_1)

{
  return *(undefined1 *)(param_1 + 7);
}


// --- FUN_006ecc10  @006ecc10  body=37  c=0/0 ---


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void FUN_006ecc10(void)

{
  undefined4 uVar1;
  undefined4 *in_FS_OFFSET;
  undefined1 auStack_10 [12];
  
  uVar1 = *in_FS_OFFSET;
  *in_FS_OFFSET = auStack_10;
  _DAT_00904934 = _DAT_00904934 + 1;
  *in_FS_OFFSET = uVar1;
  return;
}


// --- FUN_006ecc98  @006ecc98  body=8  c=1/1 ---
//   callees: GetProcAddress
//   callers: FUN_006ecca0


void FUN_006ecc98(HMODULE param_1,LPCSTR param_2)

{
  GetProcAddress(param_1,param_2);
  return;
}


// --- FUN_006ecca0  @006ecca0  body=255  c=1/8 ---
//   callees: FUN_004055f8, FUN_0040ceb0, FUN_006ecc98, FUN_006ece00, LoadLibraryA, _PChar_NullToEmpty, _System_LStrArrayClr, _System_LStrLen
//   callers: SteamAPPLoad


void FUN_006ecca0(LPCSTR param_1)

{
  char cVar1;
  int iVar2;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_34;
  undefined1 *puStack_30;
  undefined1 *puStack_2c;
  undefined4 local_28;
  undefined1 *puStack_24;
  undefined1 *puStack_20;
  char *local_10;
  undefined4 local_c;
  undefined4 uStack_8;
  
  puStack_20 = &stack0xfffffffc;
  puStack_2c = &stack0xfffffffc;
  local_c = 0;
  local_10 = (char *)0x0;
  puStack_24 = &LAB_006ecdae;
  local_28 = *in_FS_OFFSET;
  *in_FS_OFFSET = &local_28;
  puStack_30 = &LAB_006ecd84;
  uStack_34 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_34;
  uStack_8 = 0;
  FUN_006ece00();
  FUN_004055f8(&local_c,param_1);
  iVar2 = _System_LStrLen(local_c);
  if (iVar2 == 0) {
    param_1 = (LPCSTR)_PChar_NullToEmpty(PTR_s_steamapp_dll_008fa4e4);
  }
  FUN_004055f8(&local_10,param_1);
  cVar1 = FUN_0040ceb0(local_10);
  if (cVar1 != '\0') {
    DAT_008fa4e8 = LoadLibraryA(param_1);
  }
  if (DAT_008fa4e8 == (HMODULE)0x0) {
    FUN_006ece00();
    *in_FS_OFFSET = uStack_34;
  }
  else {
    FUN_004055f8(&PTR_s_steamapp_dll_008fa4e4,param_1);
    DAT_00904940 = FUN_006ecc98(DAT_008fa4e8,"InitSteam");
    DAT_00904944 = FUN_006ecc98(DAT_008fa4e8,"SteamTriggerAchievements");
    DAT_00904948 = FUN_006ecc98(DAT_008fa4e8,"SteamClearAchievements");
    uStack_8 = CONCAT13(1,(undefined3)uStack_8);
    *in_FS_OFFSET = uStack_34;
  }
  *in_FS_OFFSET = local_28;
  puStack_20 = &LAB_006ecdb5;
  puStack_24 = (undefined1 *)0x6ecdad;
  _System_LStrArrayClr(&local_10,2);
  return;
}


// --- FUN_006ece00  @006ece00  body=79  c=2/1 ---
//   callees: FreeLibrary
//   callers: FUN_006ecca0, SteamAPPUnload


void FUN_006ece00(void)

{
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_10;
  undefined1 *puStack_c;
  undefined1 *puStack_8;
  
  puStack_8 = &stack0xfffffffc;
  puStack_c = &LAB_006ece4f;
  uStack_10 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_10;
  if (DAT_008fa4e8 != (HMODULE)0x0) {
    FreeLibrary(DAT_008fa4e8);
  }
  *in_FS_OFFSET = uStack_10;
  DAT_00904940 = 0;
  DAT_00904944 = 0;
  DAT_00904948 = 0;
  DAT_008fa4e8 = (HMODULE)0x0;
  return;
}


// --- FUN_006ece58  @006ece58  body=11  c=4/0 ---
//   callers: FUN_006ece64, FUN_006eceb8, FUN_006ecff8, IsSteamAPPLoaded


bool FUN_006ece58(void)

{
  return DAT_008fa4e8 != 0;
}


// --- FUN_006ece64  @006ece64  body=68  c=1/1 ---
//   callees: FUN_006ece58
//   callers: SteamAPPInit


undefined4 FUN_006ece64(void)

{
  char cVar1;
  undefined4 uVar2;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_1c;
  undefined1 *puStack_18;
  undefined1 *puStack_14;
  
  puStack_14 = &stack0xfffffffc;
  puStack_18 = &LAB_006ecea1;
  uStack_1c = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_1c;
  cVar1 = FUN_006ece58();
  if ((cVar1 == '\0') || (DAT_00904940 == (code *)0x0)) {
    uVar2 = 0xffffffff;
  }
  else {
    uVar2 = (*DAT_00904940)();
  }
  *in_FS_OFFSET = uStack_1c;
  return uVar2;
}


// --- FUN_006eceb8  @006eceb8  body=291  c=1/10 ---
//   callees: FUN_0040c9b4, FUN_004a96c4, FUN_004aa56c, FUN_006ece58, FUN_00848484, FUN_0089af80, FUN_0089afc0, FUN_0089b0b8, ... +2 more
//   callers: SteamAPPTriggerAchievements


void FUN_006eceb8(char *param_1,undefined4 param_2,undefined1 param_3)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  int *in_FS_OFFSET;
  char **ppcStack_34;
  undefined1 *puStack_30;
  undefined1 *puStack_2c;
  int iStack_28;
  undefined1 *puStack_24;
  undefined1 *puStack_20;
  char *local_10;
  undefined1 local_9;
  char *local_8;
  
  local_10 = (char *)0x0;
  puStack_20 = (undefined1 *)0x6eced6;
  local_9 = param_3;
  local_8 = param_1;
  _System_LStrAddRef(param_1);
  puStack_24 = &LAB_006ecfe8;
  iStack_28 = *in_FS_OFFSET;
  *in_FS_OFFSET = (int)&iStack_28;
  puStack_30 = &LAB_006ecfbd;
  ppcStack_34 = (char **)*in_FS_OFFSET;
  *in_FS_OFFSET = (int)&ppcStack_34;
  puStack_2c = &stack0xfffffffc;
  puStack_20 = &stack0xfffffffc;
  cVar1 = FUN_006ece58();
  if ((cVar1 != '\0') && (DAT_00904944 != (code *)0x0)) {
    FUN_004a96c4(DAT_0090493c);
    cVar1 = FUN_00848484(local_8);
    if (cVar1 == '\0') {
      cVar1 = FUN_0089af80(local_8,param_2);
      if ((cVar1 != '\0') && (iVar3 = FUN_0089afc0(local_8,param_2,local_9), -1 < iVar3 + -1)) {
        do {
          ppcStack_34 = &local_10;
          FUN_0089b0b8(local_8,param_2,local_9);
          uVar2 = FUN_0040c9b4(local_10,0);
          FUN_004aa56c(DAT_0090493c,uVar2);
          iVar3 = iVar3 + -1;
        } while (iVar3 != 0);
      }
    }
    else {
      uVar2 = FUN_0040c9b4(local_8,0);
      FUN_004aa56c(DAT_0090493c,uVar2);
    }
    if (0 < *(int *)(DAT_0090493c + 8)) {
      (*DAT_00904944)();
    }
  }
  *in_FS_OFFSET = (int)ppcStack_34;
  *in_FS_OFFSET = iStack_28;
  puStack_20 = &LAB_006ecfef;
  puStack_24 = (undefined1 *)0x6ecfdf;
  _System_LStrClr(&local_10);
  puStack_24 = (undefined1 *)0x6ecfe7;
  _System_LStrClr(&local_8);
  return;
}


// --- FUN_006ecff8  @006ecff8  body=291  c=1/10 ---
//   callees: FUN_0040c9b4, FUN_004a96c4, FUN_004aa56c, FUN_006ece58, FUN_00848484, FUN_0089af80, FUN_0089afc0, FUN_0089b0b8, ... +2 more
//   callers: SteamAPPClearAchievements


void FUN_006ecff8(char *param_1,undefined4 param_2,undefined1 param_3)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  int *in_FS_OFFSET;
  char **ppcStack_34;
  undefined1 *puStack_30;
  undefined1 *puStack_2c;
  int iStack_28;
  undefined1 *puStack_24;
  undefined1 *puStack_20;
  char *local_10;
  undefined1 local_9;
  char *local_8;
  
  local_10 = (char *)0x0;
  puStack_20 = (undefined1 *)0x6ed016;
  local_9 = param_3;
  local_8 = param_1;
  _System_LStrAddRef(param_1);
  puStack_24 = &LAB_006ed128;
  iStack_28 = *in_FS_OFFSET;
  *in_FS_OFFSET = (int)&iStack_28;
  puStack_30 = &LAB_006ed0fd;
  ppcStack_34 = (char **)*in_FS_OFFSET;
  *in_FS_OFFSET = (int)&ppcStack_34;
  puStack_2c = &stack0xfffffffc;
  puStack_20 = &stack0xfffffffc;
  cVar1 = FUN_006ece58();
  if ((cVar1 != '\0') && (DAT_00904948 != (code *)0x0)) {
    FUN_004a96c4(DAT_0090493c);
    cVar1 = FUN_00848484(local_8);
    if (cVar1 == '\0') {
      cVar1 = FUN_0089af80(local_8,param_2);
      if ((cVar1 != '\0') && (iVar3 = FUN_0089afc0(local_8,param_2,local_9), -1 < iVar3 + -1)) {
        do {
          ppcStack_34 = &local_10;
          FUN_0089b0b8(local_8,param_2,local_9);
          uVar2 = FUN_0040c9b4(local_10,0);
          FUN_004aa56c(DAT_0090493c,uVar2);
          iVar3 = iVar3 + -1;
        } while (iVar3 != 0);
      }
    }
    else {
      uVar2 = FUN_0040c9b4(local_8,0);
      FUN_004aa56c(DAT_0090493c,uVar2);
    }
    if (0 < *(int *)(DAT_0090493c + 8)) {
      (*DAT_00904948)();
    }
  }
  *in_FS_OFFSET = (int)ppcStack_34;
  *in_FS_OFFSET = iStack_28;
  puStack_20 = &LAB_006ed12f;
  puStack_24 = (undefined1 *)0x6ed11f;
  _System_LStrClr(&local_10);
  puStack_24 = (undefined1 *)0x6ed127;
  _System_LStrClr(&local_8);
  return;
}


// --- FUN_006ed1e0  @006ed1e0  body=13  c=1/1 ---
//   callees: GetProcAddress
//   callers: FUN_006ed1f0


void FUN_006ed1e0(LPCSTR param_1)

{
  GetProcAddress(DAT_008fa4f0,param_1);
  return;
}


// --- FUN_006ed1f0  @006ed1f0  body=7662  c=2/9 ---
//   callees: FUN_006ed1e0, FUN_006f3370, LoadLibraryA, _PChar_NullToEmpty, _System_IntfCopy, _System_LStrAddRef, _System_LStrAsg, _System_LStrClr, ... +1 more
//   callers: SteamwrapInit, SteamwrapInitSafe


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void FUN_006ed1f0(char *param_1)

{
  int iVar1;
  LPCSTR lpLibFileName;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_30;
  undefined1 *puStack_2c;
  undefined1 *puStack_28;
  undefined4 local_24;
  undefined1 *puStack_20;
  undefined1 *puStack_1c;
  char *local_8;
  
  puStack_1c = (undefined1 *)0x6ed204;
  local_8 = param_1;
  _System_LStrAddRef(param_1);
  puStack_20 = &LAB_006eefed;
  local_24 = *in_FS_OFFSET;
  *in_FS_OFFSET = &local_24;
  puStack_2c = &LAB_006eefc8;
  uStack_30 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_30;
  puStack_28 = &stack0xfffffffc;
  puStack_1c = &stack0xfffffffc;
  FUN_006f3370();
  iVar1 = _System_LStrLen(local_8);
  if (iVar1 == 0) {
    _System_IntfCopy(&local_8,"steamwrap.dll");
  }
  lpLibFileName = (LPCSTR)_PChar_NullToEmpty(local_8);
  DAT_008fa4f0 = LoadLibraryA(lpLibFileName);
  if (DAT_008fa4f0 == (HMODULE)0x0) {
    FUN_006f3370();
    *in_FS_OFFSET = uStack_30;
  }
  else {
    _System_LStrAsg(&PTR_s_steamwrap_dll_008fa4ec,local_8);
    DAT_00904954 = FUN_006ed1e0("System_InitWrapper");
    DAT_00904958 = FUN_006ed1e0("System_ShutdownWrapper");
    DAT_0090495c = FUN_006ed1e0("System_IsSteamRunning");
    DAT_00904960 = FUN_006ed1e0("System_RestartAppIfNecessary");
    DAT_00904964 = FUN_006ed1e0("System_WriteMiniDump");
    DAT_00904968 = FUN_006ed1e0("System_SetMiniDumpComment");
    DAT_0090496c = FUN_006ed1e0("System_RunCallbacks");
    DAT_00904970 = FUN_006ed1e0("System_RegisterCallbacks");
    _DAT_00904974 = FUN_006ed1e0("SteamMusic_IsEnabled");
    _DAT_00904978 = FUN_006ed1e0("SteamMusic_IsPlaying");
    _DAT_0090497c = FUN_006ed1e0("SteamMusic_GetPlaybackStatus");
    _DAT_00904980 = FUN_006ed1e0("SteamMusic_Play");
    _DAT_00904984 = FUN_006ed1e0("SteamMusic_Pause");
    _DAT_00904988 = FUN_006ed1e0("SteamMusic_PlayPrevious");
    _DAT_0090498c = FUN_006ed1e0("SteamMusic_PlayNext");
    _DAT_00904990 = FUN_006ed1e0("SteamMusic_SetVolume");
    _DAT_00904994 = FUN_006ed1e0("SteamMusic_GetVolume");
    _DAT_00904998 = FUN_006ed1e0("SteamMusicRemote_RegisterSteamMusicRemote");
    _DAT_0090499c = FUN_006ed1e0("SteamMusicRemote_DeregisterSteamMusicRemote");
    _DAT_009049a0 = FUN_006ed1e0("SteamMusicRemote_IsCurrentMusicRemote");
    _DAT_009049a4 = FUN_006ed1e0("SteamMusicRemote_ActivationSuccess");
    _DAT_009049a8 = FUN_006ed1e0("SteamMusicRemote_SetDisplayName");
    _DAT_009049ac = FUN_006ed1e0("SteamMusicRemote_SetPNGIcon_64x64");
    _DAT_009049b0 = FUN_006ed1e0("SteamMusicRemote_EnablePlayPrevious");
    _DAT_009049b4 = FUN_006ed1e0("SteamMusicRemote_EnablePlayNext");
    _DAT_009049b8 = FUN_006ed1e0("SteamMusicRemote_EnableShuffled");
    _DAT_009049bc = FUN_006ed1e0("SteamMusicRemote_EnableLooped");
    _DAT_009049c0 = FUN_006ed1e0("SteamMusicRemote_EnableQueue");
    _DAT_009049c4 = FUN_006ed1e0("SteamMusicRemote_EnablePlaylists");
    _DAT_009049c8 = FUN_006ed1e0("SteamMusicRemote_UpdatePlaybackStatus");
    _DAT_009049cc = FUN_006ed1e0("SteamMusicRemote_UpdateShuffled");
    _DAT_009049d0 = FUN_006ed1e0("SteamMusicRemote_UpdateLooped");
    _DAT_009049d4 = FUN_006ed1e0("SteamMusicRemote_UpdateVolume");
    _DAT_009049d8 = FUN_006ed1e0("SteamMusicRemote_CurrentEntryWillChange");
    _DAT_009049dc = FUN_006ed1e0("SteamMusicRemote_CurrentEntryIsAvailable");
    _DAT_009049e0 = FUN_006ed1e0("SteamMusicRemote_UpdateCurrentEntryText");
    _DAT_009049e4 = FUN_006ed1e0("SteamMusicRemote_UpdateCurrentEntryElapsedSeconds");
    _DAT_009049e8 = FUN_006ed1e0("SteamMusicRemote_UpdateCurrentEntryCoverArt");
    _DAT_009049ec = FUN_006ed1e0("SteamMusicRemote_CurrentEntryDidChange");
    _DAT_009049f0 = FUN_006ed1e0("SteamMusicRemote_QueueWillChange");
    _DAT_009049f4 = FUN_006ed1e0("SteamMusicRemote_ResetQueueEntries");
    _DAT_009049f8 = FUN_006ed1e0("SteamMusicRemote_SetQueueEntry");
    _DAT_009049fc = FUN_006ed1e0("SteamMusicRemote_SetCurrentQueueEntry");
    _DAT_00904a00 = FUN_006ed1e0("SteamMusicRemote_QueueDidChange");
    _DAT_00904a04 = FUN_006ed1e0("SteamMusicRemote_PlaylistWillChange");
    _DAT_00904a08 = FUN_006ed1e0("SteamMusicRemote_ResetPlaylistEntries");
    _DAT_00904a0c = FUN_006ed1e0("SteamMusicRemote_SetPlaylistEntry");
    _DAT_00904a10 = FUN_006ed1e0("SteamMusicRemote_SetCurrentPlaylistEntry");
    _DAT_00904a14 = FUN_006ed1e0("SteamMusicRemote_PlaylistDidChange");
    DAT_00904a18 = FUN_006ed1e0("SteamUtils_GetSecondsSinceAppActive");
    DAT_00904a1c = FUN_006ed1e0("SteamUtils_GetSecondsSinceComputerActive");
    DAT_00904a20 = FUN_006ed1e0("SteamUtils_GetConnectedUniverse");
    DAT_00904a24 = FUN_006ed1e0("SteamUtils_GetServerRealTime");
    DAT_00904a28 = FUN_006ed1e0("SteamUtils_GetIPCountry");
    DAT_00904a2c = FUN_006ed1e0("SteamUtils_GetImageSize");
    DAT_00904a30 = FUN_006ed1e0("SteamUtils_GetImageRGBA");
    _DAT_00904a34 = FUN_006ed1e0("SteamUtils_GetCSERIPPort");
    DAT_00904a38 = FUN_006ed1e0("SteamUtils_GetCurrentBatteryPower");
    DAT_00904a3c = FUN_006ed1e0("SteamUtils_GetAppID");
    DAT_00904a40 = FUN_006ed1e0("SteamUtils_SetOverlayNotificationPosition");
    DAT_00904a44 = FUN_006ed1e0("SteamUtils_IsAPICallCompleted");
    DAT_00904a48 = FUN_006ed1e0("SteamUtils_GetAPICallFailureReason");
    DAT_00904a4c = FUN_006ed1e0("SteamUtils_GetAPICallResult");
    DAT_00904a50 = FUN_006ed1e0("SteamUtils_GetIPCCallCount");
    DAT_00904a54 = FUN_006ed1e0("SteamUtils_SetWarningMessageHook");
    DAT_00904a58 = FUN_006ed1e0("SteamUtils_IsOverlayEnabled");
    DAT_00904a5c = FUN_006ed1e0("SteamUtils_OverlayNeedsPresent");
    DAT_00904a60 = FUN_006ed1e0("SteamUtils_ShowGamepadTextInput");
    DAT_00904a64 = FUN_006ed1e0("SteamUtils_GetEnteredGamepadTextLength");
    DAT_00904a68 = FUN_006ed1e0("SteamUtils_GetEnteredGamepadTextInput");
    DAT_00904a6c = FUN_006ed1e0("SteamUtils_GetSteamUILanguage");
    DAT_00904a70 = FUN_006ed1e0("SteamUtils_IsSteamRunningInVR");
    DAT_00904a74 = FUN_006ed1e0("SteamUser_GetSteamUser");
    DAT_00904a78 = FUN_006ed1e0("SteamUser_IsLoggedOn");
    DAT_00904a7c = FUN_006ed1e0("SteamUser_GetSteamID");
    DAT_00904a80 = FUN_006ed1e0("SteamUser_InitiateGameConnection");
    DAT_00904a84 = FUN_006ed1e0("SteamUser_TerminateGameConnection");
    DAT_00904a88 = FUN_006ed1e0("SteamUser_TrackAppUsageEvent");
    DAT_00904a8c = FUN_006ed1e0("SteamUser_GetUserDataFolder");
    DAT_00904a90 = FUN_006ed1e0("SteamUser_StartVoiceRecording");
    DAT_00904a94 = FUN_006ed1e0("SteamUser_StopVoiceRecording");
    DAT_00904a98 = FUN_006ed1e0("SteamUser_GetAvailableVoice");
    DAT_00904a9c = FUN_006ed1e0("SteamUser_GetVoice");
    DAT_00904aa0 = FUN_006ed1e0("SteamUser_DecompressVoice");
    DAT_00904aa4 = FUN_006ed1e0("SteamUser_GetVoiceOptimalSampleRate");
    DAT_00904aa8 = FUN_006ed1e0("SteamUser_GetAuthSessionTicket");
    DAT_00904aac = FUN_006ed1e0("SteamUser_BeginAuthSession");
    DAT_00904ab0 = FUN_006ed1e0("SteamUser_EndAuthSession");
    DAT_00904ab4 = FUN_006ed1e0("SteamUser_CancelAuthTicket");
    DAT_00904ab8 = FUN_006ed1e0("SteamUser_UserHasLicenseForApp");
    DAT_00904abc = FUN_006ed1e0("SteamUser_IsBehindNAT");
    DAT_00904ac0 = FUN_006ed1e0("SteamUser_AdvertiseGame");
    DAT_00904ac4 = FUN_006ed1e0("SteamUser_RequestEncryptedAppTicket");
    DAT_00904ac8 = FUN_006ed1e0("SteamUser_GetEncryptedAppTicket");
    DAT_00904acc = FUN_006ed1e0("SteamUser_GetGameBadgeLevel");
    DAT_00904ad0 = FUN_006ed1e0("SteamUser_GetPlayerSteamLevel");
    _DAT_00904ad4 = FUN_006ed1e0("SteamHTMLSurface_Init");
    _DAT_00904ad8 = FUN_006ed1e0("SteamHTMLSurface_Shutdown");
    _DAT_00904adc = FUN_006ed1e0("SteamHTMLSurface_CreateBrowser");
    _DAT_00904ae0 = FUN_006ed1e0("SteamHTMLSurface_LoadURL");
    _DAT_00904ae4 = FUN_006ed1e0("SteamHTMLSurface_Resize");
    _DAT_00904ae8 = FUN_006ed1e0("SteamHTMLSurface_RemoveBrowser");
    _DAT_00904aec = FUN_006ed1e0("SteamHTMLSurface_MouseUp");
    _DAT_00904af0 = FUN_006ed1e0("SteamHTMLSurface_MouseDown");
    _DAT_00904af4 = FUN_006ed1e0("SteamHTMLSurface_MouseDoubleClick");
    _DAT_00904af8 = FUN_006ed1e0("SteamHTMLSurface_MouseMove");
    _DAT_00904afc = FUN_006ed1e0("SteamHTMLSurface_MouseWheel");
    _DAT_00904b00 = FUN_006ed1e0("SteamHTMLSurface_KeyDown");
    _DAT_00904b04 = FUN_006ed1e0("SteamHTMLSurface_KeyUp");
    _DAT_00904b08 = FUN_006ed1e0("SteamHTMLSurface_KeyChar");
    _DAT_00904b0c = FUN_006ed1e0("SteamHTMLSurface_AllowStartRequest");
    _DAT_00904b10 = FUN_006ed1e0("SteamHTMLSurface_JSDialogResponse");
    _DAT_00904b14 = FUN_006ed1e0("SteamHTMLSurface_FileLoadDialogResponse");
    _DAT_00904b18 = FUN_006ed1e0("SteamHTMLSurface_StopLoad");
    _DAT_00904b1c = FUN_006ed1e0("SteamHTMLSurface_Reload");
    _DAT_00904b20 = FUN_006ed1e0("SteamHTMLSurface_GoBack");
    _DAT_00904b24 = FUN_006ed1e0("SteamHTMLSurface_GoForward");
    _DAT_00904b28 = FUN_006ed1e0("SteamHTMLSurface_AddHeader");
    _DAT_00904b2c = FUN_006ed1e0("SteamHTMLSurface_ExecuteJavascript");
    _DAT_00904b30 = FUN_006ed1e0("SteamHTMLSurface_SetHorizontalScroll");
    _DAT_00904b34 = FUN_006ed1e0("SteamHTMLSurface_SetVerticalScroll");
    _DAT_00904b38 = FUN_006ed1e0("SteamHTMLSurface_SetKeyFocus");
    _DAT_00904b3c = FUN_006ed1e0("SteamHTMLSurface_ViewSource");
    _DAT_00904b40 = FUN_006ed1e0("SteamHTMLSurface_CopyToClipboard");
    _DAT_00904b44 = FUN_006ed1e0("SteamHTMLSurface_PasteFromClipboard");
    _DAT_00904b48 = FUN_006ed1e0("SteamHTMLSurface_Find");
    _DAT_00904b4c = FUN_006ed1e0("SteamHTMLSurface_StopFind");
    _DAT_00904b50 = FUN_006ed1e0("SteamHTMLSurface_GetLinkAtPosition");
    _DAT_00904b54 = FUN_006ed1e0("SteamHTMLSurface_SetCookie");
    _DAT_00904b58 = FUN_006ed1e0("SteamHTMLSurface_SetPageScaleFactor");
    DAT_00904b5c = FUN_006ed1e0("SteamUserStats_RequestCurrentStats");
    DAT_00904b60 = FUN_006ed1e0("SteamUserStats_GetStatInt32");
    DAT_00904b64 = FUN_006ed1e0("SteamUserStats_GetStatFloat");
    DAT_00904b68 = FUN_006ed1e0("SteamUserStats_SetStatInt32");
    DAT_00904b6c = FUN_006ed1e0("SteamUserStats_SetStatFloat");
    DAT_00904b70 = FUN_006ed1e0("SteamUserStats_UpdateAvgRateStat");
    DAT_00904b74 = FUN_006ed1e0("SteamUserStats_GetAchievement");
    DAT_00904b78 = FUN_006ed1e0("SteamUserStats_SetAchievement");
    DAT_00904b7c = FUN_006ed1e0("SteamUserStats_ClearAchievement");
    DAT_00904b80 = FUN_006ed1e0("SteamUserStats_GetAchievementAndUnlockTime");
    DAT_00904b84 = FUN_006ed1e0("SteamUserStats_StoreStats");
    DAT_00904b88 = FUN_006ed1e0("SteamUserStats_GetAchievementIcon");
    DAT_00904b8c = FUN_006ed1e0("SteamUserStats_GetAchievementDisplayAttribute");
    DAT_00904b90 = FUN_006ed1e0("SteamUserStats_IndicateAchievementProgress");
    DAT_00904b94 = FUN_006ed1e0("SteamUserStats_GetNumAchievements");
    DAT_00904b98 = FUN_006ed1e0("SteamUserStats_GetAchievementName");
    DAT_00904b9c = FUN_006ed1e0("SteamUserStats_RequestUserStats");
    DAT_00904ba0 = FUN_006ed1e0("SteamUserStats_GetUserStatInt32");
    DAT_00904ba4 = FUN_006ed1e0("SteamUserStats_GetUserStatFloat");
    DAT_00904ba8 = FUN_006ed1e0("SteamUserStats_GetUserAchievement");
    DAT_00904bac = FUN_006ed1e0("SteamUserStats_GetUserAchievementAndUnlockTime");
    DAT_00904bb0 = FUN_006ed1e0("SteamUserStats_ResetAllStats");
    DAT_00904bb4 = FUN_006ed1e0("SteamUserStats_FindOrCreateLeaderboard");
    DAT_00904bb8 = FUN_006ed1e0("SteamUserStats_FindLeaderboard");
    DAT_00904bbc = FUN_006ed1e0("SteamUserStats_GetLeaderboardName");
    DAT_00904bc0 = FUN_006ed1e0("SteamUserStats_GetLeaderboardEntryCount");
    DAT_00904bc4 = FUN_006ed1e0("SteamUserStats_GetLeaderboardSortMethod");
    DAT_00904bc8 = FUN_006ed1e0("SteamUserStats_GetLeaderboardDisplayType");
    DAT_00904bcc = FUN_006ed1e0("SteamUserStats_DownloadLeaderboardEntries");
    DAT_00904bd0 = FUN_006ed1e0("SteamUserStats_DownloadLeaderboardEntriesForUsers");
    DAT_00904bd4 = FUN_006ed1e0("SteamUserStats_GetDownloadedLeaderboardEntry");
    DAT_00904bd8 = FUN_006ed1e0("SteamUserStats_UploadLeaderboardScore");
    DAT_00904bdc = FUN_006ed1e0("SteamUserStats_AttachLeaderboardUGC");
    DAT_00904be0 = FUN_006ed1e0("SteamUserStats_GetNumberOfCurrentPlayers");
    DAT_00904be4 = FUN_006ed1e0("SteamUserStats_RequestGlobalAchievementPercentages");
    DAT_00904be8 = FUN_006ed1e0("SteamUserStats_GetMostAchievedAchievementInfo");
    _DAT_00904bec = FUN_006ed1e0("SteamUserStats_GetNextMostAchievedAchievementInfo");
    DAT_00904bf0 = FUN_006ed1e0("SteamUserStats_GetAchievementAchievedPercent");
    DAT_00904bf4 = FUN_006ed1e0("SteamUserStats_RequestGlobalStats");
    DAT_00904bf8 = FUN_006ed1e0("SteamUserStats_GetGlobalStatInt64");
    DAT_00904bfc = FUN_006ed1e0("SteamUserStats_GetGlobalStatDouble");
    DAT_00904c00 = FUN_006ed1e0("SteamUserStats_GetGlobalStatHistoryInt64");
    DAT_00904c04 = FUN_006ed1e0("SteamUserStats_GetGlobalStatHistoryDouble");
    _DAT_00904c08 = FUN_006ed1e0("SteamUnifiedMessages_SendMethod");
    _DAT_00904c0c = FUN_006ed1e0("SteamUnifiedMessages_GetMethodResponseInfo");
    _DAT_00904c10 = FUN_006ed1e0("SteamUnifiedMessages_GetMethodResponseData");
    _DAT_00904c14 = FUN_006ed1e0("SteamUnifiedMessages_ReleaseMethod");
    _DAT_00904c18 = FUN_006ed1e0("SteamUnifiedMessages_SendNotification");
    _DAT_00904c1c = FUN_006ed1e0("SteamUGC_CreateQueryUserUGCRequest");
    _DAT_00904c20 = FUN_006ed1e0("SteamUGC_CreateQueryAllUGCRequest");
    _DAT_00904c24 = FUN_006ed1e0("SteamUGC_SendQueryUGCRequest");
    _DAT_00904c28 = FUN_006ed1e0("SteamUGC_GetQueryUGCResult");
    _DAT_00904c2c = FUN_006ed1e0("SteamUGC_ReleaseQueryUGCRequest");
    _DAT_00904c30 = FUN_006ed1e0("SteamUGC_AddRequiredTag");
    _DAT_00904c34 = FUN_006ed1e0("SteamUGC_AddExcludedTag");
    _DAT_00904c38 = FUN_006ed1e0("SteamUGC_SetReturnLongDescription");
    _DAT_00904c3c = FUN_006ed1e0("SteamUGC_SetReturnTotalOnly");
    _DAT_00904c40 = FUN_006ed1e0("SteamUGC_SetAllowCachedResponse");
    _DAT_00904c44 = FUN_006ed1e0("SteamUGC_SetCloudFileNameFilter");
    _DAT_00904c48 = FUN_006ed1e0("SteamUGC_SetMatchAnyTag");
    _DAT_00904c4c = FUN_006ed1e0("SteamUGC_SetSearchText");
    _DAT_00904c50 = FUN_006ed1e0("SteamUGC_SetRankedByTrendDays");
    DAT_00904c54 = FUN_006ed1e0("SteamUGC_RequestUGCDetails");
    _DAT_00904c58 = FUN_006ed1e0("SteamUGC_CreateItem");
    DAT_00904c5c = FUN_006ed1e0("SteamUGC_StartItemUpdate");
    DAT_00904c60 = FUN_006ed1e0("SteamUGC_SetItemTitle");
    DAT_00904c64 = FUN_006ed1e0("SteamUGC_SetItemDescription");
    DAT_00904c68 = FUN_006ed1e0("SteamUGC_SetItemVisibility");
    DAT_00904c6c = FUN_006ed1e0("SteamUGC_SetItemTags");
    DAT_00904c70 = FUN_006ed1e0("SteamUGC_SetItemContent");
    DAT_00904c74 = FUN_006ed1e0("SteamUGC_SetItemPreview");
    DAT_00904c78 = FUN_006ed1e0("SteamUGC_SubmitItemUpdate");
    DAT_00904c7c = FUN_006ed1e0("SteamUGC_GetItemUpdateProgress");
    DAT_00904c80 = FUN_006ed1e0("SteamUGC_SubscribeItem");
    _DAT_00904c84 = FUN_006ed1e0("SteamUGC_UnsubscribeItem");
    DAT_00904c88 = FUN_006ed1e0("SteamUGC_GetNumSubscribedItems");
    DAT_00904c8c = FUN_006ed1e0("SteamUGC_GetSubscribedItems");
    DAT_00904c90 = FUN_006ed1e0("SteamUGC_GetItemState");
    DAT_00904c94 = FUN_006ed1e0("SteamUGC_GetItemInstallInfo");
    _DAT_00904c98 = FUN_006ed1e0("SteamScreenshots_WriteScreenshot");
    _DAT_00904c9c = FUN_006ed1e0("SteamScreenshots_AddScreenshotToLibrary");
    _DAT_00904ca0 = FUN_006ed1e0("SteamScreenshots_TriggerScreenshot");
    _DAT_00904ca4 = FUN_006ed1e0("SteamScreenshots_HookScreenshots");
    _DAT_00904ca8 = FUN_006ed1e0("SteamScreenshots_SetLocation");
    _DAT_00904cac = FUN_006ed1e0("SteamScreenshots_TagUser");
    _DAT_00904cb0 = FUN_006ed1e0("SteamScreenshots_TagPublishedFile");
    _DAT_00904cb4 = FUN_006ed1e0("SteamRemoteStorage_FileWrite");
    _DAT_00904cb8 = FUN_006ed1e0("SteamRemoteStorage_FileRead");
    _DAT_00904cbc = FUN_006ed1e0("SteamRemoteStorage_FileForget");
    _DAT_00904cc0 = FUN_006ed1e0("SteamRemoteStorage_FileDelete");
    _DAT_00904cc4 = FUN_006ed1e0("SteamRemoteStorage_FileShare");
    _DAT_00904cc8 = FUN_006ed1e0("SteamRemoteStorage_SetSyncPlatforms");
    _DAT_00904ccc = FUN_006ed1e0("SteamRemoteStorage_FileWriteStreamOpen");
    _DAT_00904cd0 = FUN_006ed1e0("SteamRemoteStorage_FileWriteStreamWriteChunk");
    _DAT_00904cd4 = FUN_006ed1e0("SteamRemoteStorage_FileWriteStreamClose");
    _DAT_00904cd8 = FUN_006ed1e0("SteamRemoteStorage_FileWriteStreamCancel");
    _DAT_00904cdc = FUN_006ed1e0("SteamRemoteStorage_FileExists");
    _DAT_00904ce0 = FUN_006ed1e0("SteamRemoteStorage_FilePersisted");
    _DAT_00904ce4 = FUN_006ed1e0("SteamRemoteStorage_GetFileSize");
    _DAT_00904ce8 = FUN_006ed1e0("SteamRemoteStorage_GetFileTimestamp");
    _DAT_00904cec = FUN_006ed1e0("SteamRemoteStorage_GetSyncPlatforms");
    _DAT_00904cf0 = FUN_006ed1e0("SteamRemoteStorage_GetFileCount");
    _DAT_00904cf4 = FUN_006ed1e0("SteamRemoteStorage_GetFileNameAndSize");
    _DAT_00904cf8 = FUN_006ed1e0("SteamRemoteStorage_GetQuota");
    _DAT_00904cfc = FUN_006ed1e0("SteamRemoteStorage_IsCloudEnabledForAccount");
    _DAT_00904d00 = FUN_006ed1e0("SteamRemoteStorage_IsCloudEnabledForApp");
    _DAT_00904d04 = FUN_006ed1e0("SteamRemoteStorage_SetCloudEnabledForApp");
    _DAT_00904d08 = FUN_006ed1e0("SteamRemoteStorage_UGCDownload");
    _DAT_00904d0c = FUN_006ed1e0("SteamRemoteStorage_GetUGCDownloadProgress");
    _DAT_00904d10 = FUN_006ed1e0("SteamRemoteStorage_GetUGCDetails");
    _DAT_00904d14 = FUN_006ed1e0("SteamRemoteStorage_UGCRead");
    _DAT_00904d18 = FUN_006ed1e0("SteamRemoteStorage_GetCachedUGCCount");
    _DAT_00904d1c = FUN_006ed1e0("SteamRemoteStorage_GetCachedUGCHandle");
    _DAT_00904d20 = FUN_006ed1e0("SteamRemoteStorage_PublishWorkshopFile");
    _DAT_00904d24 = FUN_006ed1e0("SteamRemoteStorage_CreatePublishedFileUpdateRequest");
    _DAT_00904d28 = FUN_006ed1e0("SteamRemoteStorage_UpdatePublishedFileFile");
    _DAT_00904d2c = FUN_006ed1e0("SteamRemoteStorage_UpdatePublishedFilePreviewFile");
    _DAT_00904d30 = FUN_006ed1e0("SteamRemoteStorage_UpdatePublishedFileTitle");
    _DAT_00904d34 = FUN_006ed1e0("SteamRemoteStorage_UpdatePublishedFileDescription");
    _DAT_00904d38 = FUN_006ed1e0("SteamRemoteStorage_UpdatePublishedFileVisibility");
    _DAT_00904d3c = FUN_006ed1e0("SteamRemoteStorage_UpdatePublishedFileTags");
    _DAT_00904d40 = FUN_006ed1e0("SteamRemoteStorage_CommitPublishedFileUpdate");
    _DAT_00904d44 = FUN_006ed1e0("SteamRemoteStorage_GetPublishedFileDetails");
    _DAT_00904d48 = FUN_006ed1e0("SteamRemoteStorage_DeletePublishedFile");
    _DAT_00904d4c = FUN_006ed1e0("SteamRemoteStorage_EnumerateUserPublishedFiles");
    _DAT_00904d50 = FUN_006ed1e0("SteamRemoteStorage_SubscribePublishedFile");
    _DAT_00904d54 = FUN_006ed1e0("SteamRemoteStorage_EnumerateUserSubscribedFiles");
    _DAT_00904d58 = FUN_006ed1e0("SteamRemoteStorage_UnsubscribePublishedFile");
    _DAT_00904d5c = FUN_006ed1e0("SteamRemoteStorage_UpdatePublishedFileSetChangeDescription");
    _DAT_00904d60 = FUN_006ed1e0("SteamRemoteStorage_GetPublishedItemVoteDetails");
    _DAT_00904d64 = FUN_006ed1e0("SteamRemoteStorage_UpdateUserPublishedItemVote");
    _DAT_00904d68 = FUN_006ed1e0("SteamRemoteStorage_GetUserPublishedItemVoteDetails");
    _DAT_00904d6c = FUN_006ed1e0("SteamRemoteStorage_EnumerateUserSharedWorkshopFiles");
    _DAT_00904d70 = FUN_006ed1e0("SteamRemoteStorage_PublishVideo");
    _DAT_00904d74 = FUN_006ed1e0("SteamRemoteStorage_SetUserPublishedFileAction");
    _DAT_00904d78 = FUN_006ed1e0("SteamRemoteStorage_EnumeratePublishedFilesByUserAction");
    _DAT_00904d7c = FUN_006ed1e0("SteamRemoteStorage_EnumeratePublishedWorkshopFiles");
    _DAT_00904d80 = FUN_006ed1e0("SteamRemoteStorage_UGCDownloadToLocation");
    _DAT_00904d84 = FUN_006ed1e0("SteamNetworking_SendP2PPacket");
    _DAT_00904d88 = FUN_006ed1e0("SteamNetworking_IsP2PPacketAvailable");
    _DAT_00904d8c = FUN_006ed1e0("SteamNetworking_ReadP2PPacket");
    _DAT_00904d90 = FUN_006ed1e0("SteamNetworking_AcceptP2PSessionWithUser");
    _DAT_00904d94 = FUN_006ed1e0("SteamNetworking_CloseP2PSessionWithUser");
    _DAT_00904d98 = FUN_006ed1e0("SteamNetworking_CloseP2PChannelWithUser");
    _DAT_00904d9c = FUN_006ed1e0("SteamNetworking_GetP2PSessionState");
    _DAT_00904da0 = FUN_006ed1e0("SteamNetworking_AllowP2PPacketRelay");
    _DAT_00904da4 = FUN_006ed1e0("SteamNetworking_CreateListenSocket");
    _DAT_00904da8 = FUN_006ed1e0("SteamNetworking_CreateP2PConnectionSocket");
    _DAT_00904dac = FUN_006ed1e0("SteamNetworking_CreateConnectionSocket");
    _DAT_00904db0 = FUN_006ed1e0("SteamNetworking_DestroySocket");
    _DAT_00904db4 = FUN_006ed1e0("SteamNetworking_DestroyListenSocket");
    _DAT_00904db8 = FUN_006ed1e0("SteamNetworking_SendDataOnSocket");
    _DAT_00904dbc = FUN_006ed1e0("SteamNetworking_IsDataAvailableOnSocket");
    _DAT_00904dc0 = FUN_006ed1e0("SteamNetworking_RetrieveDataFromSocket");
    _DAT_00904dc4 = FUN_006ed1e0("SteamNetworking_IsDataAvailable");
    _DAT_00904dc8 = FUN_006ed1e0("SteamNetworking_RetrieveData");
    _DAT_00904dcc = FUN_006ed1e0("SteamNetworking_GetSocketInfo");
    _DAT_00904dd0 = FUN_006ed1e0("SteamNetworking_GetListenSocketInfo");
    _DAT_00904dd4 = FUN_006ed1e0("SteamNetworking_GetSocketConnectionType");
    _DAT_00904dd8 = FUN_006ed1e0("SteamNetworking_GetMaxPacketSize");
    _DAT_00904ddc = FUN_006ed1e0("SteamMatchmaking_GetFavoriteGameCount");
    _DAT_00904de0 = FUN_006ed1e0("SteamMatchmaking_GetFavoriteGame");
    _DAT_00904de4 = FUN_006ed1e0("SteamMatchmaking_AddFavoriteGame");
    _DAT_00904de8 = FUN_006ed1e0("SteamMatchmaking_RemoveFavoriteGame");
    _DAT_00904dec = FUN_006ed1e0("SteamMatchmaking_RequestLobbyList");
    _DAT_00904df0 = FUN_006ed1e0("SteamMatchmaking_AddRequestLobbyListStringFilter");
    _DAT_00904df4 = FUN_006ed1e0("SteamMatchmaking_AddRequestLobbyListNumericalFilter");
    _DAT_00904df8 = FUN_006ed1e0("SteamMatchmaking_AddRequestLobbyListNearValueFilter");
    _DAT_00904dfc = FUN_006ed1e0("SteamMatchmaking_AddRequestLobbyListFilterSlotsAvailable");
    _DAT_00904e00 = FUN_006ed1e0("SteamMatchmaking_AddRequestLobbyListDistanceFilter");
    _DAT_00904e04 = FUN_006ed1e0("SteamMatchmaking_AddRequestLobbyListResultCountFilter");
    _DAT_00904e08 = FUN_006ed1e0("SteamMatchmaking_AddRequestLobbyListCompatibleMembersFilter");
    _DAT_00904e0c = FUN_006ed1e0("SteamMatchmaking_GetLobbyByIndex");
    _DAT_00904e10 = FUN_006ed1e0("SteamMatchmaking_CreateLobby");
    _DAT_00904e14 = FUN_006ed1e0("SteamMatchmaking_JoinLobby");
    _DAT_00904e18 = FUN_006ed1e0("SteamMatchmaking_LeaveLobby");
    _DAT_00904e1c = FUN_006ed1e0("SteamMatchmaking_InviteUserToLobby");
    _DAT_00904e20 = FUN_006ed1e0("SteamMatchmaking_GetNumLobbyMembers");
    _DAT_00904e24 = FUN_006ed1e0("SteamMatchmaking_GetLobbyMemberByIndex");
    _DAT_00904e28 = FUN_006ed1e0("SteamMatchmaking_GetLobbyData");
    _DAT_00904e2c = FUN_006ed1e0("SteamMatchmaking_SetLobbyData");
    _DAT_00904e30 = FUN_006ed1e0("SteamMatchmaking_GetLobbyDataCount");
    _DAT_00904e34 = FUN_006ed1e0("SteamMatchmaking_GetLobbyDataByIndex");
    _DAT_00904e38 = FUN_006ed1e0("SteamMatchmaking_DeleteLobbyData");
    _DAT_00904e3c = FUN_006ed1e0("SteamMatchmaking_GetLobbyMemberData");
    _DAT_00904e40 = FUN_006ed1e0("SteamMatchmaking_SetLobbyMemberData");
    _DAT_00904e44 = FUN_006ed1e0("SteamMatchmaking_SendLobbyChatMsg");
    _DAT_00904e48 = FUN_006ed1e0("SteamMatchmaking_GetLobbyChatEntry");
    _DAT_00904e4c = FUN_006ed1e0("SteamMatchmaking_RequestLobbyData");
    _DAT_00904e50 = FUN_006ed1e0("SteamMatchmaking_SetLobbyGameServer");
    _DAT_00904e54 = FUN_006ed1e0("SteamMatchmaking_GetLobbyGameServer");
    _DAT_00904e58 = FUN_006ed1e0("SteamMatchmaking_SetLobbyMemberLimit");
    _DAT_00904e5c = FUN_006ed1e0("SteamMatchmaking_GetLobbyMemberLimit");
    _DAT_00904e60 = FUN_006ed1e0("SteamMatchmaking_SetLobbyType");
    _DAT_00904e64 = FUN_006ed1e0("SteamMatchmaking_SetLobbyJoinable");
    _DAT_00904e68 = FUN_006ed1e0("SteamMatchmaking_GetLobbyOwner");
    _DAT_00904e6c = FUN_006ed1e0("SteamMatchmaking_SetLobbyOwner");
    _DAT_00904e70 = FUN_006ed1e0("SteamMatchmaking_SetLinkedLobby");
    _DAT_00904e74 = FUN_006ed1e0("SteamMatchmakingServers_RequestInternetServerList");
    _DAT_00904e78 = FUN_006ed1e0("SteamMatchmakingServers_RequestLANServerList");
    _DAT_00904e7c = FUN_006ed1e0("SteamMatchmakingServers_RequestFriendsServerList");
    _DAT_00904e80 = FUN_006ed1e0("SteamMatchmakingServers_RequestFavoritesServerList");
    _DAT_00904e84 = FUN_006ed1e0("SteamMatchmakingServers_RequestHistoryServerList");
    _DAT_00904e88 = FUN_006ed1e0("SteamMatchmakingServers_RequestSpectatorServerList");
    _DAT_00904e8c = FUN_006ed1e0("SteamMathmaking_ReleaseRequest");
    _DAT_00904e90 = FUN_006ed1e0("SteamMathmaking_GetServerDetails");
    _DAT_00904e94 = FUN_006ed1e0("SteamMathmaking_SetServerDetails");
    _DAT_00904e98 = FUN_006ed1e0("SteamMathmaking_CancelQuery");
    _DAT_00904e9c = FUN_006ed1e0("SteamMathmaking_RefreshQuery");
    _DAT_00904ea0 = FUN_006ed1e0("SteamMathmaking_IsRefreshing");
    _DAT_00904ea4 = FUN_006ed1e0("SteamMathmaking_GetServerCount");
    _DAT_00904ea8 = FUN_006ed1e0("SteamMathmaking_RefreshServer");
    _DAT_00904eac = FUN_006ed1e0("SteamMathmaking_GetPingServer");
    _DAT_00904eb0 = FUN_006ed1e0("SteamMathmaking_GetPlayerDetails");
    _DAT_00904eb4 = FUN_006ed1e0("SteamMathmaking_GetServerRules");
    _DAT_00904eb8 = FUN_006ed1e0("SteamMathmaking_CancelServerQuery");
    _DAT_00904ebc = FUN_006ed1e0("SteamHTTP_CreateHTTPRequest");
    _DAT_00904ec0 = FUN_006ed1e0("SteamHTTP_SetHTTPRequestContextValue");
    _DAT_00904ec4 = FUN_006ed1e0("SteamHTTP_SetHTTPRequestNetworkActivityTimeout");
    _DAT_00904ec8 = FUN_006ed1e0("SteamHTTP_SetHTTPRequestHeaderValue");
    _DAT_00904ecc = FUN_006ed1e0("SteamHTTP_SetHTTPRequestGetOrPostParameter");
    _DAT_00904ed0 = FUN_006ed1e0("SteamHTTP_SendHTTPRequest");
    _DAT_00904ed4 = FUN_006ed1e0("SteamHTTP_SendHTTPRequestAndStreamResponse");
    _DAT_00904ed8 = FUN_006ed1e0("SteamHTTP_DeferHTTPRequest");
    _DAT_00904edc = FUN_006ed1e0("SteamHTTP_PrioritizeHTTPRequest");
    _DAT_00904ee0 = FUN_006ed1e0("SteamHTTP_GetHTTPResponseHeaderSize");
    _DAT_00904ee4 = FUN_006ed1e0("SteamHTTP_GetHTTPResponseHeaderValue");
    _DAT_00904ee8 = FUN_006ed1e0("SteamHTTP_GetHTTPResponseBodySize");
    _DAT_00904eec = FUN_006ed1e0("SteamHTTP_GetHTTPResponseBodyData");
    _DAT_00904ef0 = FUN_006ed1e0("SteamHTTP_GetHTTPStreamingResponseBodyData");
    _DAT_00904ef4 = FUN_006ed1e0("SteamHTTP_ReleaseHTTPRequest");
    _DAT_00904ef8 = FUN_006ed1e0("SteamHTTP_GetHTTPDownloadProgressPct");
    _DAT_00904efc = FUN_006ed1e0("SteamHTTP_SetHTTPRequestRawPostBody");
    _DAT_00904f00 = FUN_006ed1e0("SteamServer_Init");
    _DAT_00904f04 = FUN_006ed1e0("SteamServer_SetProduct");
    _DAT_00904f08 = FUN_006ed1e0("SteamServer_SetGameDescription");
    _DAT_00904f0c = FUN_006ed1e0("SteamServer_SetModDir");
    _DAT_00904f10 = FUN_006ed1e0("SetDedicatedServer");
    _DAT_00904f14 = FUN_006ed1e0("SteamServer_LogOn");
    _DAT_00904f18 = FUN_006ed1e0("SteamServer_LogOnAnonymous");
    _DAT_00904f1c = FUN_006ed1e0("SteamServer_LogOff");
    _DAT_00904f20 = FUN_006ed1e0("SteamServer_IsLoggedOn");
    _DAT_00904f24 = FUN_006ed1e0("SteamServer_IsSecure");
    _DAT_00904f28 = FUN_006ed1e0("SteamServer_GetSteamID");
    _DAT_00904f2c = FUN_006ed1e0("SteamServer_WasRestartRequested");
    _DAT_00904f30 = FUN_006ed1e0("SteamServer_SetMaxPlayerCount");
    _DAT_00904f34 = FUN_006ed1e0("SteamServer_SetBotPlayerCount");
    _DAT_00904f38 = FUN_006ed1e0("SteamServer_SetServerName");
    _DAT_00904f3c = FUN_006ed1e0("SteamServer_SetMapName");
    _DAT_00904f40 = FUN_006ed1e0("SteamServer_SetPasswordProtected");
    _DAT_00904f44 = FUN_006ed1e0("SteamServer_SetSpectatorPort");
    _DAT_00904f48 = FUN_006ed1e0("SteamServer_SetSpectatorServerName");
    _DAT_00904f4c = FUN_006ed1e0("SteamServer_ClearAllKeyValues");
    _DAT_00904f50 = FUN_006ed1e0("SteamServer_SetKeyValue");
    _DAT_00904f54 = FUN_006ed1e0("SteamServer_SetGameTags");
    _DAT_00904f58 = FUN_006ed1e0("SteamServer_SetGameData");
    _DAT_00904f5c = FUN_006ed1e0("SteamServer_SetRegion");
    _DAT_00904f60 = FUN_006ed1e0("SteamServer_SendUserConnectAndAuthenticate");
    _DAT_00904f64 = FUN_006ed1e0("SteamServer_CreateUnauthenticatedUserConnection");
    _DAT_00904f68 = FUN_006ed1e0("SteamServer_SendUserDisconnect");
    _DAT_00904f6c = FUN_006ed1e0("SteamServer_UpdateUserData");
    _DAT_00904f70 = FUN_006ed1e0("SteamServer_GetAuthSessionTicket");
    _DAT_00904f74 = FUN_006ed1e0("SteamServer_BeginAuthSession");
    _DAT_00904f78 = FUN_006ed1e0("SteamServer_EndAuthSession");
    _DAT_00904f7c = FUN_006ed1e0("SteamServer_CancelAuthTicket");
    _DAT_00904f80 = FUN_006ed1e0("SteamServer_UserHasLicenseForApp");
    _DAT_00904f84 = FUN_006ed1e0("SteamServer_RequestUserGroupStatus");
    _DAT_00904f88 = FUN_006ed1e0("SteamServer_GetPublicIP");
    _DAT_00904f8c = FUN_006ed1e0("SteamServer_HandleIncomingPacket");
    _DAT_00904f90 = FUN_006ed1e0("SteamServer_GetNextOutgoingPacket");
    _DAT_00904f94 = FUN_006ed1e0("SteamServer_EnableHeartbeats");
    _DAT_00904f98 = FUN_006ed1e0("SteamServer_SetHeartbeatInterval");
    _DAT_00904f9c = FUN_006ed1e0("SteamServer_ForceHeartbeat");
    _DAT_00904fa0 = FUN_006ed1e0("SteamServer_AssociateWithClan");
    _DAT_00904fa4 = FUN_006ed1e0("SteamServer_ComputeNewPlayerCompatibility");
    DAT_00904fa8 = FUN_006ed1e0("SteamFriends_GetPersonaName");
    DAT_00904fac = FUN_006ed1e0("SteamFriends_SetPersonaName");
    DAT_00904fb0 = FUN_006ed1e0("SteamFriends_GetPersonaState");
    DAT_00904fb4 = FUN_006ed1e0("SteamFriends_GetFriendCount");
    DAT_00904fb8 = FUN_006ed1e0("SteamFriends_GetFriendByIndex");
    DAT_00904fbc = FUN_006ed1e0("SteamFriends_GetFriendRelationship");
    DAT_00904fc0 = FUN_006ed1e0("SteamFriends_GetFriendPersonaState");
    DAT_00904fc4 = FUN_006ed1e0("SteamFriends_GetFriendPersonaName");
    DAT_00904fc8 = FUN_006ed1e0("SteamFriends_GetFriendGamePlayed");
    DAT_00904fcc = FUN_006ed1e0("SteamFriends_GetFriendPersonaNameHistory");
    DAT_00904fd0 = FUN_006ed1e0("SteamFriends_GetPlayerNickname");
    DAT_00904fd4 = FUN_006ed1e0("SteamFriends_HasFriend");
    _DAT_00904fd8 = FUN_006ed1e0("SteamFriends_GetClanCount");
    _DAT_00904fdc = FUN_006ed1e0("SteamFriends_GetClanByIndex");
    _DAT_00904fe0 = FUN_006ed1e0("SteamFriends_GetClanName");
    _DAT_00904fe4 = FUN_006ed1e0("SteamFriends_GetClanTag");
    _DAT_00904fe8 = FUN_006ed1e0("SteamFriends_GetClanActivityCounts");
    _DAT_00904fec = FUN_006ed1e0("SteamFriends_DownloadClanActivityCounts");
    _DAT_00904ff0 = FUN_006ed1e0("SteamFriends_GetFriendCountFromSource");
    _DAT_00904ff4 = FUN_006ed1e0("SteamFriends_GetFriendFromSourceByIndex");
    _DAT_00904ff8 = FUN_006ed1e0("SteamFriends_IsUserInSource");
    _DAT_00904ffc = FUN_006ed1e0("SteamFriends_SetInGameVoiceSpeaking");
    _DAT_00905000 = FUN_006ed1e0("SteamFriends_ActivateGameOverlay");
    _DAT_00905004 = FUN_006ed1e0("SteamFriends_ActivateGameOverlayToUser");
    _DAT_00905008 = FUN_006ed1e0("SteamFriends_ActivateGameOverlayToWebPage");
    _DAT_0090500c = FUN_006ed1e0("SteamFriends_ActivateGameOverlayToStore");
    _DAT_00905010 = FUN_006ed1e0("SteamFriends_SetPlayedWith");
    _DAT_00905014 = FUN_006ed1e0("SteamFriends_ActivateGameOverlayInviteDialog");
    _DAT_00905018 = FUN_006ed1e0("SteamFriends_GetSmallFriendAvatar");
    _DAT_0090501c = FUN_006ed1e0("SteamFriends_GetMediumFriendAvatar");
    _DAT_00905020 = FUN_006ed1e0("SteamFriends_GetLargeFriendAvatar");
    _DAT_00905024 = FUN_006ed1e0("SteamFriends_RequestUserInformation");
    _DAT_00905028 = FUN_006ed1e0("SteamFriends_RequestClanOfficerList");
    _DAT_0090502c = FUN_006ed1e0("SteamFriends_GetClanOwner");
    _DAT_00905030 = FUN_006ed1e0("SteamFriends_GetClanOfficerCount");
    _DAT_00905034 = FUN_006ed1e0("SteamFriends_GetClanOfficerByIndex");
    _DAT_00905038 = FUN_006ed1e0("SteamFriends_GetUserRestrictions");
    _DAT_0090503c = FUN_006ed1e0("SteamFriends_SetRichPresence");
    _DAT_00905040 = FUN_006ed1e0("SteamFriends_ClearRichPresence");
    _DAT_00905044 = FUN_006ed1e0("SteamFriends_GetFriendRichPresence");
    _DAT_00905048 = FUN_006ed1e0("SteamFriends_GetFriendRichPresenceKeyCount");
    _DAT_0090504c = FUN_006ed1e0("SteamFriends_GetFriendRichPresenceKeyByIndex");
    _DAT_00905050 = FUN_006ed1e0("SteamFriends_RequestFriendRichPresence");
    _DAT_00905054 = FUN_006ed1e0("SteamFriends_InviteUserToGame");
    _DAT_00905058 = FUN_006ed1e0("SteamFriends_GetCoplayFriendCount");
    _DAT_0090505c = FUN_006ed1e0("SteamFriends_GetCoplayFriend");
    _DAT_00905060 = FUN_006ed1e0("SteamFriends_GetFriendCoplayTime");
    _DAT_00905064 = FUN_006ed1e0("SteamFriends_GetFriendCoplayGame");
    _DAT_00905068 = FUN_006ed1e0("SteamFriends_JoinClanChatRoom");
    _DAT_0090506c = FUN_006ed1e0("SteamFriends_LeaveClanChatRoom");
    _DAT_00905070 = FUN_006ed1e0("SteamFriends_GetClanChatMemberCount");
    _DAT_00905074 = FUN_006ed1e0("SteamFriends_GetChatMemberByIndex");
    _DAT_00905078 = FUN_006ed1e0("SteamFriends_SendClanChatMessage");
    _DAT_0090507c = FUN_006ed1e0("SteamFriends_GetClanChatMessage");
    _DAT_00905080 = FUN_006ed1e0("SteamFriends_IsClanChatAdmin");
    _DAT_00905084 = FUN_006ed1e0("SteamFriends_IsClanChatWindowOpenInSteam");
    _DAT_00905088 = FUN_006ed1e0("SteamFriends_OpenClanChatWindowInSteam");
    _DAT_0090508c = FUN_006ed1e0("SteamFriends_CloseClanChatWindowInSteam");
    _DAT_00905090 = FUN_006ed1e0("SteamFriends_SetListenForFriendsMessages");
    _DAT_00905094 = FUN_006ed1e0("SteamFriends_ReplyToFriendMessage");
    _DAT_00905098 = FUN_006ed1e0("SteamFriends_GetFriendMessage");
    _DAT_0090509c = FUN_006ed1e0("SteamFriends_GetFollowerCount");
    _DAT_009050a0 = FUN_006ed1e0("SteamFriends_IsFollowing");
    _DAT_009050a4 = FUN_006ed1e0("SteamFriends_EnumerateFollowingList");
    _DAT_009050a8 = FUN_006ed1e0("SteamController_Init");
    _DAT_009050ac = FUN_006ed1e0("SteamController_Shutdown");
    _DAT_009050b0 = FUN_006ed1e0("SteamController_TriggerHapticPulse");
    DAT_009050b4 = FUN_006ed1e0("SteamApps_IsSubscribed");
    DAT_009050b8 = FUN_006ed1e0("SteamApps_IsLowViolence");
    DAT_009050bc = FUN_006ed1e0("SteamApps_IsCybercafe");
    DAT_009050c0 = FUN_006ed1e0("SteamApps_IsVACBanned");
    DAT_009050c4 = FUN_006ed1e0("SteamApps_GetCurrentGameLanguage");
    DAT_009050c8 = FUN_006ed1e0("SteamApps_GetAvailableGameLanguages");
    DAT_009050cc = FUN_006ed1e0("SteamApps_IsSubscribedApp");
    DAT_009050d0 = FUN_006ed1e0("SteamApps_IsDlcInstalled");
    DAT_009050d4 = FUN_006ed1e0("SteamApps_GetEarliestPurchaseUnixTime");
    DAT_009050d8 = FUN_006ed1e0("SteamApps_IsSubscribedFromFreeWeekend");
    DAT_009050dc = FUN_006ed1e0("SteamApps_GetDLCCount");
    DAT_009050e0 = FUN_006ed1e0("SteamApps_GetDLCDataByIndex");
    DAT_009050e4 = FUN_006ed1e0("SteamApps_InstallDLC");
    DAT_009050e8 = FUN_006ed1e0("SteamApps_UninstallDLC");
    DAT_009050ec = FUN_006ed1e0("SteamApps_RequestAppProofOfPurchaseKey");
    DAT_009050f0 = FUN_006ed1e0("SteamApps_GetCurrentBetaName");
    DAT_009050f4 = FUN_006ed1e0("SteamApps_MarkContentCorrupt");
    DAT_009050f8 = FUN_006ed1e0("SteamApps_GetInstalledDepots");
    DAT_009050fc = FUN_006ed1e0("SteamApps_GetAppInstallDir");
    DAT_00905100 = FUN_006ed1e0("SteamApps_IsAppInstalled");
    DAT_00905104 = FUN_006ed1e0("SteamApps_GetAppOwner");
    DAT_00905108 = FUN_006ed1e0("SteamApps_GetLaunchQueryParam");
    DAT_0090510c = FUN_006ed1e0("SteamAppList_GetNumInstalledApps");
    DAT_00905110 = FUN_006ed1e0("SteamAppList_GetInstalledApps");
    DAT_00905114 = FUN_006ed1e0("SteamAppList_GetAppName");
    DAT_00905118 = FUN_006ed1e0("SteamAppList_GetAppInstallDir");
    DAT_0090511c = FUN_006ed1e0("SteamAppList_GetAppBuildId");
    *in_FS_OFFSET = uStack_30;
  }
  *in_FS_OFFSET = local_24;
  puStack_1c = &LAB_006eeff4;
  puStack_20 = (undefined1 *)0x6eefec;
  _System_LStrClr(&local_8);
  return;
}


