// addr:     00685c38
// name:     RecordCustomBegin
// signature: DWS-native: function RecordCustomBegin(const state: String): Boolean
// body_size: 51
// callers:   (none)
// callees:   GetDMScriptRoot, _RecordManager_BeginTagWrite, _StateMachine_GetStateByName
// ----------------------------------------------------------------------


/* DWS-native: function RecordCustomBegin(const state: String): Boolean */

bool __stdcall RecordCustomBegin(char *state)

{
  undefined *puVar1;
  undefined1 uVar2;
  DMScriptRoot *pDVar3;
  undefined4 uVar4;
  
  pDVar3 = GetDMScriptRoot();
  uVar4 = _StateMachine_GetStateByName(pDVar3->exec_context,state);
  pDVar3 = GetDMScriptRoot();
  puVar1 = pDVar3->exec_context;
  pDVar3 = GetDMScriptRoot();
  uVar2 = _RecordManager_BeginTagWrite(pDVar3->submanager->record_manager,puVar1,uVar4);
  return (bool)uVar2;
}

