// addr:     0042e2ec
// name:     FUN_0042e2ec
// signature: (none)
// body_size: 37
// callers:   FUN_0042df68, FUN_0042e268, FUN_005acc64, FUN_005b5190, FUN_005bb228, FUN_0076b830, FUN_0078fa64, FUN_0084e1d0, _PathThread_Resume
// callees:   FUN_0042e058, ResumeThread
// ----------------------------------------------------------------------


void FUN_0042e2ec(int param_1)

{
  DWORD DVar1;
  
  DVar1 = ResumeThread(*(HANDLE *)(param_1 + 4));
  FUN_0042e058(param_1,-1 < (int)DVar1);
  if (DVar1 == 1) {
    *(undefined1 *)(param_1 + 0xe) = 0;
  }
  return;
}

