// addr:     0050b6d4
// name:     FUN_0050b6d4
// signature: (none)
// body_size: 36
// callers:   BehaviourInertiaApplyForce, BehaviourInertiaApplyTorque, BehaviourInertiaApplyTranslationAcceleration, FUN_007c34c8, FUN_007c4798, FUN_007cbfe4, GameObjectDoFastFrmAnimProgressChildrenByHandle, GameObjectDoProgressByHandle, GameObjectDoProgressDeltaByHandle
// callees:   (none)
// ----------------------------------------------------------------------


void FUN_0050b6d4(int param_1,undefined4 *param_2)

{
  *param_2 = *(undefined4 *)(param_1 + 0xc0);
  param_2[1] = *(undefined4 *)(param_1 + 0xc4);
  param_2[2] = *(undefined4 *)(param_1 + 200);
  param_2[3] = *(undefined4 *)(param_1 + 0xcc);
  return;
}

