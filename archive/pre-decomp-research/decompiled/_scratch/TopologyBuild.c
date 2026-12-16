// addr:     006b6670
// name:     TopologyBuild
// signature: DWS-native: procedure TopologyBuild
// body_size: 43
// callers:   (none)
// callees:   GetDMScriptRoot, _Topology_Build
// ----------------------------------------------------------------------


/* DWS-native: procedure TopologyBuild */

void __stdcall TopologyBuild(void)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  if (*(int *)(*(int *)(pDVar1->submanager->path_pool_holder + 4) + 0x60) != 0) {
    pDVar1 = GetDMScriptRoot();
    _Topology_Build(*(undefined4 *)(*(int *)(pDVar1->submanager->path_pool_holder + 4) + 0x60));
  }
  return;
}

