// addr:     007dc60c
// name:     FUN_007dc60c
// signature: (none)
// body_size: 36
// callers:   TopologyAddPathGameObjectByHandle
// callees:   FUN_0089dd90, _System_IsClass
// ----------------------------------------------------------------------


void FUN_007dc60c(int param_1,undefined *param_2)

{
  bool bVar1;
  
  bVar1 = _System_IsClass(param_2,(undefined *)&PTR_FUN_007c31ac);
  if (bVar1) {
    FUN_0089dd90(*(undefined4 *)(param_1 + 0x38),param_2);
  }
  return;
}

