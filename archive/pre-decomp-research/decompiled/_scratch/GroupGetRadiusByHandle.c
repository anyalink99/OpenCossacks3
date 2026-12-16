// addr:     00661b60
// name:     GroupGetRadiusByHandle
// signature: DWS-native: function GroupGetRadiusByHandle(grhandle: Integer): Float
// body_size: 38
// callers:   (none)
// callees:   FUN_007bfc9c, GetDMScriptRoot, ResolveTaggedHandle
// ----------------------------------------------------------------------


/* DWS-native: function GroupGetRadiusByHandle(grhandle: Integer): Float */

float __stdcall GroupGetRadiusByHandle(int grhandle)

{
  undefined *puVar1;
  float fVar2;
  
  puVar1 = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle(puVar1,grhandle);
  fVar2 = 0.0;
  if (puVar1 != (undefined *)0x0) {
    fVar2 = (float)FUN_007bfc9c();
  }
  return fVar2;
}

