// addr:     004a328c
// name:     FUN_004a328c
// signature: (none)
// body_size: 123
// callers:   DebugDrawAxis, FUN_004a5654, FUN_004a569c, FUN_004a56e4, FUN_004a994c, FUN_004a9ff8, FUN_004c5798, FUN_004ca980, FUN_004f33e0, FUN_004f34e8, FUN_004f75bc, FUN_00510c60, FUN_00510d6c, FUN_0055ce08, FUN_00591534, FUN_0059a32c, FUN_006203cc, FUN_00620554, FUN_0062098c, FUN_00623f84, FUN_00624398, FUN_00726488, FUN_00744564, FUN_00745b10, FUN_007464e0, FUN_00747610, FUN_00747a50, FUN_007829a4, FUN_0078b8a8, FUN_0078c3fc, FUN_0078c694, FUN_0078c888, FUN_0078ca78, FUN_0078cc6c, FUN_0079b7a8, FUN_0079f9fc, FUN_007a1bb0, FUN_007a5d44, FUN_007a7048, FUN_007a79b8, FUN_007a8124, FUN_007a8388, FUN_007a9228, FUN_007ac3a4, FUN_007ac598, FUN_007acaf4, FUN_007ae178, FUN_007ae2a4, FUN_007ae320, FUN_007aef44, FUN_007b3010, FUN_007b3490, FUN_007b3958, FUN_007b3a80, FUN_007b3c28, FUN_007b65fc, FUN_007b7264, FUN_007b7d4c, FUN_007bf7f0, FUN_007c0ff8, FUN_007cc1b8, FUN_007cc714, FUN_007cc808, FUN_007cc928, FUN_007cef80, FUN_007cf914, FUN_007d0ad4, FUN_007d0be4, FUN_007d0ce0, FUN_007d14a0, FUN_007d31f8, FUN_007d3f00, FUN_007d40e8, FUN_007d496c, FUN_007d4c44, FUN_007d4d78, FUN_007d5ddc, FUN_007d6968, FUN_007d8a14, FUN_007db9c8, FUN_008028ec, FUN_00808370, FUN_00808580, FUN_0082176c, FUN_00821bb8, FUN_008242a8, FUN_00828914, FUN_0082943c, FUN_0082bbf0, FUN_0082bc98, FUN_0082c320, FUN_0082c5c4, FUN_0082c86c, FUN_0082cf18, FUN_008328c0, FUN_00832a2c, FUN_0084757c, FUN_0084c254, FUN_0087aa58, FUN_0088a56c, GetCastlePlayerOuterBarbakanHandle, GetMapAverageAngle, GetPlayerArmyDirectionToArmyByHandle, GetPlayerArmyDirectionToEnemyArmyByHandle, GetPlayerArmyDirectionToGroupByHandle, GetPlayerArmyFrontCenterDirToArmyByHandle, GetPlayerArmyFrontCenterDirToEnemyArmyByHandle, GetSLogicTestLineDistance, PlayerArmyGroupSideLeftRight, SetGameObjectArrowTargetCoordsAngleByHandle, SetGameObjectArrowTargetCoordsAngleExByHandle, SetGameObjectArrowTargetCoordsByHandle, SetGameObjectMyArrowTargetCoords, SetGameObjectMyArrowTargetCoordsAngle
// callees:   (none)
// ----------------------------------------------------------------------


void FUN_004a328c(float *param_1)

{
  float fVar1;
  undefined8 uVar2;
  ulonglong uVar3;
  undefined8 uVar4;
  undefined8 uVar5;
  undefined8 uVar6;
  
  if ((DAT_008f4c08 & 1) != 0) {
    uVar6 = *(undefined8 *)param_1;
    uVar3 = (ulonglong)(uint)param_1[2];
    uVar2 = PackedFloatingMUL(uVar6,uVar6);
    uVar4 = PackedFloatingMUL(uVar3,uVar3);
    uVar2 = PackedFloatingAccumulate(uVar2,uVar2);
    uVar2 = PackedFloatingADD(uVar2,uVar4);
    uVar4 = PackedFloatingReciprocalSQRAprox(uVar4,uVar2);
    uVar5 = PackedFloatingMUL(uVar4,uVar4);
    uVar2 = PackedFloatingReciprocalSQRIter1(uVar5,uVar2);
    uVar2 = PackedFloatingReciprocalIter2(uVar2,uVar4);
    uVar2 = CONCAT44((int)uVar2,(int)uVar2);
    uVar4 = PackedFloatingMUL(uVar3,uVar2);
    uVar6 = PackedFloatingMUL(uVar6,uVar2);
    param_1[2] = (float)uVar4;
    *(undefined8 *)param_1 = uVar6;
    FastExitMediaState();
    return;
  }
  fVar1 = 1.0 / SQRT(param_1[2] * param_1[2] + param_1[1] * param_1[1] + *param_1 * *param_1);
  *param_1 = fVar1 * *param_1;
  param_1[1] = fVar1 * param_1[1];
  param_1[2] = fVar1 * param_1[2];
  return;
}

