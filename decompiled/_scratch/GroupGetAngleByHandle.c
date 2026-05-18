// addr:     006616fc
// name:     GroupGetAngleByHandle
// signature: DWS-native: function GroupGetAngleByHandle(grhandle: Integer): Float
// body_size: 38
// callers:   (none)
// callees:   GetDMScriptRoot, ResolveTaggedHandle
// ----------------------------------------------------------------------


/* DWS-native: function GroupGetAngleByHandle(grhandle: Integer): Float */

float __stdcall GroupGetAngleByHandle(int grhandle)

{
  undefined *puVar1;
  float fVar2;
  
  puVar1 = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle(puVar1,grhandle);
  fVar2 = 0.0;
  if (puVar1 != (undefined *)0x0) {
    fVar2 = *(float *)(puVar1 + 0x9c);
  }
  return fVar2;
}

