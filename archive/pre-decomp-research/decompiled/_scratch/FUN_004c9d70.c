// addr:     004c9d70
// name:     FUN_004c9d70
// signature: (none)
// body_size: 31
// callers:   DebugTextClean, DebugTextDelete, DebugTextIndexByID, DebugTextReadByIndex, DebugTextWriteByIndex, DestroyGUIChildren, FUN_004c99b8, FUN_004cbc20, FUN_004cc470, FUN_004cfd2c, FUN_004cfd7c, FUN_004d0714, FUN_00590e00, FUN_00591534, FUN_00591ffc, FUN_0059216c, FUN_005a9588, FUN_005f3aac, FUN_005f3b58, FUN_005f3ba8, FUN_005f40e4, FUN_005f4140, FUN_005f6bf0, FUN_00614ee4, FUN_006d5c0c, FUN_006d6098, FUN_006d62ec, FUN_007164f4, FUN_007391f8, FUN_0073f8f8, FUN_00741c90, FUN_0076aac4, FUN_0076bfe4, FUN_0076c728, FUN_0076fd50, FUN_007af270, FUN_007c39a0, FUN_007c48b4, FUN_007c501c, FUN_007c7794, FUN_007c78b0, FUN_007c7ab0, FUN_007c80d8, FUN_007c8170, FUN_007c81a4, FUN_007c965c, FUN_007ca8d8, FUN_007cab64, FUN_007cb48c, FUN_007cbeb4, FUN_007ccc28, FUN_007ccd38, FUN_007cce00, FUN_007cd1fc, FUN_007cd2e8, FUN_007ce88c, FUN_007ced7c, FUN_007cedb4, FUN_007cedec, FUN_007cee34, FUN_007cfa9c, FUN_007cfd4c, FUN_007cfde0, FUN_00822300, FUN_0082817c, FUN_00828630, FUN_0083456c, FUN_008345c4, FUN_0083461c, FUN_00834674, FUN_00834898, FUN_008348d8, FUN_0086973c, FUN_00869804, FUN_008698cc, FUN_00869acc, FUN_00869c40, FUN_00869d10, FUN_0086a124, FUN_0086a5fc, FUN_0086a67c, FUN_0086a8dc, FUN_0086aa7c, FUN_00875664, GetGUIElementChildrenByIndex, GetGameObjectAllChildByCustomNameToArrayByHandle, RemoveGUIChildren, SetGameObjectMyUniform1f, SetGameObjectMyUniform4f, SetGameObjectUniform1f, SetGameObjectUniform1fByHandle, SetGameObjectUniform3fByHandle, SetGameObjectUniform4f, SetGameObjectUniform4fByHandle, _TGameObject_DoFastFrmAnimProgressChildren
// callees:   FUN_0089df30
// ----------------------------------------------------------------------


undefined4 FUN_004c9d70(int param_1,undefined4 param_2)

{
  undefined4 uVar1;
  
  if (*(int *)(param_1 + 0x60) == 0) {
    uVar1 = 0;
  }
  else {
    uVar1 = FUN_0089df30(*(int *)(param_1 + 0x60),param_2);
  }
  return uVar1;
}

