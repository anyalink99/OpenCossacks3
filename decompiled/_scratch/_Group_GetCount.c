// addr:     007b1f4c
// name:     _Group_GetCount
// signature: anonymous-named: Count of GameObjects in a TGroup. Used by GetGroupCountGameObjectsByHandle.
// body_size: 7
// callers:   CalcGroupUnitsMinMaxDistanceByHandle, CreatePoolGameObjectHandle, DoGroupProcLogic0, FUN_005d71a0, FUN_005d8970, FUN_005d8a10, FUN_00732ef8, FUN_00734bfc, FUN_00742918, FUN_0078a43c, FUN_0078a580, FUN_0078ac34, FUN_0078ad9c, FUN_0078b8a8, FUN_00791de8, FUN_00791ea4, FUN_0079e0bc, FUN_0079f9fc, FUN_007a1bb0, FUN_007b0e38, FUN_007b1f20, FUN_007b2100, FUN_007b2354, FUN_007b3958, FUN_007b39f0, FUN_007b3a80, FUN_007b50b8, FUN_007b65fc, FUN_007b7264, FUN_007b7d4c, FUN_007bdcfc, FUN_007be014, FUN_007be054, FUN_007be0b4, FUN_007be14c, FUN_007bed44, FUN_007bff48, FUN_007c0850, FUN_007c0ff8, FUN_007c1578, FUN_007c2238, FUN_007c2328, FUN_007c2390, FUN_007c2438, FUN_007c256c, GetGroupCountGameObjectsByHandle, GetGroupEndPointsCount, GroupExecuteStateForCirclesByHandle, GroupGameObjectsGridGetCountNullCellsHandle, SetGroupCollidedStateNameByHandle, SetGroupCollisionDetectionByHandle, SetGroupCollisionStateNamesByHandle, SetGroupGameObjectsBoolValueByHandle, SetGroupGameObjectsBoolValueIndByHandle, SetGroupGameObjectsCurrentPointByHandle, SetGroupGameObjectsDelayExecuteStateByHandle, SetGroupGameObjectsExecuteStateByCollideTagByHandle, SetGroupGameObjectsExecuteStateByHandle, SetGroupGameObjectsExecuteStateResetTrackPointByHandle, SetGroupGameObjectsFloatValueByHandle, SetGroupGameObjectsFloatValueIndByHandle, SetGroupGameObjectsIntValueByHandle, SetGroupGameObjectsIntValueIndByHandle, SetGroupGameObjectsSwitchToStateByHandle, SetGroupGameObjectsTrackPointClearByHandle, SetGroupGameObjectsValueByHandle, SetGroupGameObjectsValueIndByHandle, SetGroupUncollidedStateNameByHandle
// callees:   (none)
// ----------------------------------------------------------------------


/* anonymous-named: Count of GameObjects in a TGroup. Used by GetGroupCountGameObjectsByHandle. */

undefined4 _Group_GetCount(int param_1)

{
  return *(undefined4 *)(*(int *)(param_1 + 0x10) + 0xc);
}

