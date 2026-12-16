// addr:     00685e00
// name:     RecordCustomEnd
// signature: DWS-native: procedure RecordCustomEnd
// body_size: 17
// callers:   (none)
// callees:   FUN_007337dc, GetDMScriptRoot
// ----------------------------------------------------------------------


/* DWS-native: procedure RecordCustomEnd */

void __stdcall RecordCustomEnd(void)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  FUN_007337dc(pDVar1->submanager->record_manager);
  return;
}

