// addr:     006b66d4
// name:     TopologyUpdate
// signature: DWS-native: procedure TopologyUpdate(minx, miny, maxx, maxy: Float)
// body_size: 224
// callers:   (none)
// callees:   FUN_004a6aa0, FUN_007de2c0, GetDMScriptRoot
// ----------------------------------------------------------------------


/* DWS-native: procedure TopologyUpdate(minx, miny, maxx, maxy: Float) */

void __stdcall TopologyUpdate(float minx,float miny,float maxx,float maxy)

{
  undefined *puVar1;
  undefined4 uVar2;
  undefined4 uVar3;
  undefined4 uVar4;
  undefined4 uVar5;
  
  puVar1 = GetDMScriptRoot();
  if (*(int *)(*(int *)(*(int *)(*(int *)(puVar1 + 0x4c) + 0x5c) + 4) + 0x60) != 0) {
    GetDMScriptRoot();
    uVar2 = FUN_004a6aa0();
    uVar3 = FUN_004a6aa0();
    uVar4 = FUN_004a6aa0();
    uVar5 = FUN_004a6aa0();
    puVar1 = GetDMScriptRoot();
    FUN_007de2c0(*(undefined4 *)(*(int *)(*(int *)(*(int *)(puVar1 + 0x4c) + 0x5c) + 4) + 0x60),
                 uVar2,uVar3,uVar5,uVar4);
  }
  return;
}

