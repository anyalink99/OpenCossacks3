// addr:     00685858
// name:     RecordSynchBegin
// signature: DWS-native: procedure RecordSynchBegin()
// body_size: 27
// callers:   (none)
// callees:   FUN_00733828, GetDMScriptRoot
// ----------------------------------------------------------------------


/* DWS-native: procedure RecordSynchBegin() */

void __stdcall RecordSynchBegin(void)

{
  undefined *puVar1;
  DMScriptRoot *pDVar2;
  
  pDVar2 = GetDMScriptRoot();
  puVar1 = pDVar2->exec_context;
  pDVar2 = GetDMScriptRoot();
  FUN_00733828(pDVar2->submanager->record_manager,puVar1);
  return;
}

