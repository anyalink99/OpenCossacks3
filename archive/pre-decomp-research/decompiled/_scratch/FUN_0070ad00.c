// addr:     0070ad00
// name:     FUN_0070ad00
// signature: (none)
// body_size: 58
// callers:   EvaluateCodeThread, FUN_0070ad40, FUN_008ca118
// callees:   FUN_007058d0, FUN_00705c14, FUN_0070653c
// ----------------------------------------------------------------------


bool FUN_0070ad00(undefined4 param_1,undefined4 param_2)

{
  int iVar1;
  
  FUN_00705c14(param_1);
  iVar1 = FUN_0070653c(param_1,param_2,0x80);
  if (iVar1 == 0) {
    iVar1 = 0;
  }
  else {
    iVar1 = FUN_007058d0(&LAB_007058a0,1,iVar1);
  }
  return iVar1 != 0;
}

