// addr:     00705de0
// name:     FUN_00705de0
// signature: (none)
// body_size: 18
// callers:   AIRegionDoClearObjects, AIRegionDoScanObjects, AIRegionDoUpdateObject, AIRegionFromParserStruct, AIRegionLoadFromTextFile, AIRegionSaveToTextFile, AIRegionToParserStruct, AutoScanAIRegionEvadePortal, CountOfAIRegions, CreateAIRegion, DeleteAIRegionByHandle, DeleteAIRegionByIndex, FUN_006a9360, GetAIRegionCountOfGameObjects, GetAIRegionCountOfGroups, GetAIRegionCustomNameByIndex, GetAIRegionEnabled, GetAIRegionExtends, GetAIRegionGRHandleByGroupIndex, GetAIRegionGroupExists, GetAIRegionGroupExists2, GetAIRegionGroupIndex, GetAIRegionGroupNameByGroupIndex, GetAIRegionHandleByIndex, GetAIRegionHandleByName, GetAIRegionManagerEnabled, GetAIRegionNameByIndex, GetAIRegionNotifyStateName, GetAIRegionObjectExists, GetAIRegionObjectExists2, GetAIRegionObjectIndex, GetAIRegionPlayerNameByGroupIndex, GetAIRegionPlayerNameByIndex, GetAIRegionStateMachineHandleByName, GetCurrentAIRegionHandle, GetCurrentAIRegionIncludeEvent, GetCurrentAIRegionName, SetAIRegionEnabled, SetAIRegionManager
// callees:   FUN_00710260
// ----------------------------------------------------------------------


undefined4 FUN_00705de0(int param_1)

{
  undefined4 uVar1;
  
  if (*(int *)(param_1 + 0x4c) != 0) {
    uVar1 = FUN_00710260(*(int *)(param_1 + 0x4c));
    return uVar1;
  }
  return 0;
}

