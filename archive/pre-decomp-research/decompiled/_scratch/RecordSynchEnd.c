// addr:     00685948
// name:     RecordSynchEnd
// signature: DWS-native: procedure RecordSynchEnd()
// body_size: 17
// callers:   (none)
// callees:   FUN_00733b68, GetDMScriptRoot
// ----------------------------------------------------------------------


/* DWS-native: procedure RecordSynchEnd() */

void __stdcall RecordSynchEnd(void)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  FUN_00733b68(pDVar1->submanager->record_manager);
  return;
}

