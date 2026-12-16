// addr:     004053b4
// name:     FUN_004053b4
// signature: (none)
// body_size: 66
// callers:   FUN_0042de98
// callees:   CreateThread, FUN_00402e7c
// ----------------------------------------------------------------------


void FUN_004053b4(LPSECURITY_ATTRIBUTES param_1,SIZE_T param_2,undefined4 param_3,LPDWORD param_4,
                 DWORD param_5,undefined4 param_6)

{
  undefined4 *lpParameter;
  
  lpParameter = (undefined4 *)FUN_00402e7c(8);
  *lpParameter = param_3;
  lpParameter[1] = param_6;
  DAT_008fd04d = 1;
  CreateThread(param_1,param_2,FUN_0040537c,lpParameter,param_5,param_4);
  return;
}

