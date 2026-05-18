// addr:     00661be0
// name:     GroupGetPositionZByHandle
// signature: DWS-native: function GroupGetPositionZByHandle(grhandle: Integer): Float
// body_size: 42
// callers:   (none)
// callees:   GetDMScriptRoot, ResolveTaggedHandle
// ----------------------------------------------------------------------


/* DWS-native: function GroupGetPositionZByHandle(grhandle: Integer): Float */

float __stdcall GroupGetPositionZByHandle(int grhandle)

{
  undefined *puVar1;
  float fVar2;
  
  puVar1 = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle(puVar1,grhandle);
  if (puVar1 == (undefined *)0x0) {
    fVar2 = 0.0;
  }
  else {
    fVar2 = *(float *)(puVar1 + 0x6c);
  }
  return fVar2;
}

