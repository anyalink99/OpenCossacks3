// addr:     00405498
// name:     FUN_00405498
// signature: (none)
// body_size: 41
// callers:   CreateSnapShotExt, DeleteCameraInfo, FUN_0040f1c4, FUN_0040f330, FUN_004110a8, FUN_00411674, FUN_0041208c, FUN_00412404, FUN_004256ac, FUN_00426754, FUN_004269fc, FUN_00429284, FUN_0042cff8, FUN_004347c0, FUN_0043f0a0, FUN_00440254, FUN_0044a038, FUN_0044a15c, FUN_0045b468, FUN_0045b654, FUN_0046e534, FUN_0047cb7c, FUN_0047d894, FUN_00480aa8, FUN_00481444, FUN_004819e4, FUN_00483054, FUN_00483e08, FUN_00483fec, FUN_004a0d74, FUN_004c322c, FUN_004cf7ec, FUN_004ea144, FUN_004ea9b0, FUN_004f1a78, FUN_004f7194, FUN_0050c7bc, FUN_0050cf2c, FUN_005137fc, FUN_005184f0, FUN_0051a538, FUN_0051a78c, FUN_0051bd90, FUN_00534f30, FUN_00536038, FUN_005362fc, FUN_00536c4c, FUN_00537534, FUN_00537844, FUN_00538690, FUN_0053cbac, FUN_0053f068, FUN_00543620, FUN_00544be8, FUN_00545148, FUN_0054b248, FUN_00557918, FUN_00559a74, FUN_0055ab14, FUN_00561b80, FUN_0056457c, FUN_0058e460, FUN_005930a8, FUN_00595078, FUN_005a261c, FUN_005a730c, FUN_005af5b8, FUN_005b2740, FUN_005cf578, FUN_005d4604, FUN_005ddc04, FUN_005de2d8, FUN_005e5c4c, FUN_005e5e7c, FUN_005e6fe4, FUN_005e7400, FUN_00606500, FUN_0067e180, FUN_006ed1f0, FUN_00705024, FUN_00706a80, FUN_00706c9c, FUN_007098a8, FUN_007102ac, FUN_00725a68, FUN_00726488, FUN_00727504, FUN_0072db2c, FUN_00737ccc, FUN_00737e48, FUN_0073807c, FUN_007456e4, FUN_00746b04, FUN_0074702c, FUN_00749a88, FUN_0074ac4c, FUN_0076aac4, FUN_007701f0, FUN_007c5958, FUN_007c5c68, FUN_007c81a4, FUN_007d8a14, FUN_007f16c8, FUN_0080d62c, FUN_0082e6e0, FUN_008360e0, FUN_0084312c, FUN_008442b8, FUN_00844f5c, FUN_0084f088, FUN_008619d0, FUN_00865b5c, FUN_00865cd8, FUN_00870bdc, FUN_00892c68, FUN_008935f4, FUN_00895430, FUN_008959f8, FUN_00895b5c, FUN_008960f4, FUN_0089630c, FUN_008978c0, FUN_00898004, FUN_00899adc, FUN_00899f88, FUN_0089b208, FUN_008a041c, FUN_008a226c, FUN_008ae71c, FUN_008af048, FUN_008b0f7c, FUN_008b1304, FUN_008b16c0, FUN_008b9ca4, FUN_008ba028, FUN_008bad44, FUN_008c0dcc, FUN_008c3f78, FUN_008e998c, FUN_008ed914, GameObjectByIndexSwitchToState, GameObjectExecuteStateByHandle, GameObjectMyExecuteState, GameObjectMySwitchToState, GameObjectSwitchToStateByHandle, GetPlayerArmyFloatValueByHandle, GetPlayerArmyIndexOfNameByHandle, GetPlayerArmyIntValueByHandle, GetPlayerArmyValueByHandle, GroupExecuteStateByHandle, IsFunctionExists, IsProcessesExist, MapExecuteState, PlayerExecuteStateByHandle, PlayerGameObjectByBaseNameSwitchToState, RemoveFunction, SaveLocaleTableList, SetCameraTrackMovementMode, SetGUIElementEditChar, SetGameObjectExecuteStateCollidedGameObjectsByHandle, SetGameObjectMyExecuteStateCollidedGameObjects, SetGroupCollidedStateNameByHandle, SetGroupGameObjectsExecuteStateByCollideTagByHandle, SetGroupGameObjectsExecuteStateByHandle, SetGroupGameObjectsSwitchToStateByHandle, SetGroupUncollidedStateNameByHandle, SetPlayerArmyFloatValueByHandle, SetPlayerArmyIntValueByHandle, SetPlayerArmyValueByHandle, SetPlayerArmyValueIndByHandle, StandPatternAdv, StandPatternWithAngleAdv, UserExecuteState
// callees:   FUN_00402eac
// ----------------------------------------------------------------------


void FUN_00405498(int *param_1,int param_2)

{
  int *piVar1;
  int iVar2;
  
  if ((param_2 != 0) && (-1 < *(int *)(param_2 + -8))) {
    LOCK();
    *(int *)(param_2 + -8) = *(int *)(param_2 + -8) + 1;
    UNLOCK();
  }
  LOCK();
  iVar2 = *param_1;
  *param_1 = param_2;
  UNLOCK();
  if ((iVar2 != 0) && (0 < *(int *)(iVar2 + -8))) {
    LOCK();
    piVar1 = (int *)(iVar2 + -8);
    *piVar1 = *piVar1 + -1;
    UNLOCK();
    if (*piVar1 == 0) {
      FUN_00402eac(iVar2 + -8);
    }
  }
  return;
}

