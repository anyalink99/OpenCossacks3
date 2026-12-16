// addr:     0042e280
// name:     FUN_0042e280
// signature: (none)
// body_size: 84
// callers:   FUN_0042e268, _PathThread_Suspend
// callees:   FUN_0042e058, SuspendThread
// ----------------------------------------------------------------------


void FUN_0042e280(int param_1)

{
  DWORD DVar1;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_24;
  undefined1 *puStack_20;
  undefined1 *puStack_1c;
  
  puStack_1c = &stack0xfffffffc;
  puStack_20 = &LAB_0042e2cd;
  uStack_24 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_24;
  *(undefined1 *)(param_1 + 0xe) = 1;
  DVar1 = SuspendThread(*(HANDLE *)(param_1 + 4));
  FUN_0042e058(param_1,-1 < (int)DVar1);
  *in_FS_OFFSET = uStack_24;
  return;
}

