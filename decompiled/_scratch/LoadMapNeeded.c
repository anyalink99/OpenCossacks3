// addr:     006ab810
// name:     LoadMapNeeded
// signature: DWS-native: procedure LoadMapNeeded(const filename: String)
// body_size: 43
// callers:   (none)
// callees:   GetDMScriptRoot, _System_LStrAsg
// ----------------------------------------------------------------------


/* DWS-native: procedure LoadMapNeeded(const filename: String) */

void __stdcall LoadMapNeeded(char *filename)

{
  undefined *puVar1;
  
  puVar1 = GetDMScriptRoot();
  _System_LStrAsg((char **)(*(int *)(puVar1 + 0x4c) + 0xec),filename);
  puVar1 = GetDMScriptRoot();
  *(undefined1 *)(*(int *)(puVar1 + 0x4c) + 0xea) = 1;
  return;
}

