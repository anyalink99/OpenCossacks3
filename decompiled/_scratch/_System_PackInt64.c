// addr:     008484ac
// name:     _System_PackInt64
// signature: anonymous-named: Delphi RTL helper for packing two 32-bit halves into an Int64 in EDX:EAX (low + high -> Int64).
// body_size: 34
// callers:   DecalSetManagerBuildConnections64, GenerateMapNeeded, GenerateMapNeededExt, GenerateMapNeededExtBorder, SetGlobalMapGeneratorRandomKey, SetMapGeneratorRandomKey, SetMapNeeded, SetRandomExtKey64
// callees:   (none)
// ----------------------------------------------------------------------


/* WARNING: Unknown calling convention -- yet parameter storage is locked */
/* anonymous-named: Delphi RTL helper for packing two 32-bit halves into an Int64 in EDX:EAX (low +
   high -> Int64). */

longlong * _System_PackInt64(longlong *__return_storage_ptr__,int lo,int hi)

{
  return (longlong *)lo;
}

