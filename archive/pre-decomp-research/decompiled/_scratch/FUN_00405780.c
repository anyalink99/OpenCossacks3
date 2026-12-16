// addr:     00405780
// name:     FUN_00405780
// signature: (none)
// body_size: 137
// callers:   ConsoleReadln, ConsoleWriteln, CreateSnapShot, CreateSnapShotExt, FUN_0040c240, FUN_0040d310, FUN_0041208c, FUN_00412404, FUN_00425df8, FUN_00426754, FUN_0042ced0, FUN_0042cff8, FUN_00440254, FUN_0044a038, FUN_0044a15c, FUN_0046e534, FUN_00481444, FUN_00483e8c, FUN_004aef44, FUN_004c0c9c, FUN_004c3a4c, FUN_0050d8f4, FUN_00517ff0, FUN_005181a0, FUN_0051c060, FUN_0051c44c, FUN_005204fc, FUN_00520750, FUN_00520d70, FUN_00530d0c, FUN_00534f30, FUN_0053b598, FUN_0053b674, FUN_0053b874, FUN_0053baac, FUN_0053bd6c, FUN_00544be8, FUN_00545148, FUN_0054b248, FUN_00556ef8, FUN_00559928, FUN_0055ab14, FUN_0056ae1c, FUN_005adc54, FUN_005ddc04, FUN_005e184c, FUN_005e1900, FUN_005e4e38, FUN_005e7400, FUN_00706c9c, FUN_007075f4, FUN_007089b8, FUN_007098a8, FUN_0070bfe8, FUN_0070c374, FUN_0070c8d0, FUN_00737498, FUN_007375ec, FUN_0073791c, FUN_00738134, FUN_00738260, FUN_00738390, FUN_00738544, FUN_00738764, FUN_00738834, FUN_00738908, FUN_00755f30, FUN_0075ca34, FUN_007c65a4, FUN_007f16c8, FUN_00806ee4, FUN_00807aa8, FUN_00865750, FUN_00865888, FUN_00865b5c, FUN_00866334, FUN_0086e588, FUN_00891ee0, FUN_00892750, FUN_00892b70, FUN_00892c68, FUN_00892eec, FUN_00892fa4, FUN_00893914, FUN_00895d70, FUN_008994d0, FUN_008995f8, FUN_00899740, FUN_00899adc, FUN_0089aa14, FUN_0089b208, FUN_0089d870, FUN_0089fca8, FUN_008a1c88, FUN_008b1304, FUN_008b16c0, FUN_008c0dcc, FUN_008c4924, FUN_008c4fcc, FUN_008c83a0, FUN_008caa5c, FUN_008cc794, FUN_008ce250, FUN_008ce498, FUN_008cea8c, FUN_008ced18, FUN_008cf208, FUN_008cfcac, FUN_008cfe94, FUN_008e89e4, FUN_008ed914, FUN_008ede4c, LogOpen, SafeLogOpen, StateMachineRegisterUnitsToLog, UserGetProfileFileNameByIndex
// callees:   FUN_00403104, FUN_004054c4, FUN_00405a4c, _System_LStrAsg
// ----------------------------------------------------------------------


void FUN_00405780(char **param_1,int param_2)

{
  int iVar1;
  char *pcVar2;
  int iVar3;
  char *pcVar4;
  char **ppcVar5;
  code *UNRECOVERED_JUMPTABLE;
  char *pcStackY_18;
  
  pcVar4 = (char *)0x0;
  pcVar2 = *(char **)(&stack0x00000000 + param_2 * 4);
  if ((pcVar2 == (char *)0x0) || (*param_1 != pcVar2)) {
    iVar1 = 0;
    iVar3 = param_2;
  }
  else {
    iVar1 = *(int *)(pcVar2 + -4);
    iVar3 = param_2 + -1;
    pcVar4 = pcVar2;
  }
  do {
    pcVar2 = *(char **)(&stack0x00000000 + iVar3 * 4);
    if ((pcVar2 != (char *)0x0) && (iVar1 = iVar1 + *(int *)(pcVar2 + -4), pcVar4 == pcVar2)) {
      pcVar4 = (char *)0x0;
    }
    iVar3 = iVar3 + -1;
  } while (iVar3 != 0);
  if (pcVar4 == (char *)0x0) {
    pcVar2 = (char *)FUN_004054c4();
    ppcVar5 = (char **)0x0;
    pcStackY_18 = pcVar2;
  }
  else {
    iVar3 = *(int *)(pcVar4 + -4);
    ppcVar5 = param_1;
    FUN_00405a4c(param_1,iVar1,pcVar2,param_1,param_2);
    param_2 = param_2 + -1;
    pcVar2 = *ppcVar5 + iVar3;
    pcStackY_18 = *ppcVar5;
    param_1 = ppcVar5;
  }
  do {
    iVar1 = *(int *)(&stack0x00000000 + param_2 * 4);
    pcVar4 = pcVar2;
    if (iVar1 != 0) {
      pcVar4 = pcVar2 + *(int *)(iVar1 + -4);
      FUN_00403104(iVar1,pcVar2);
    }
    param_2 = param_2 + -1;
    pcVar2 = pcVar4;
  } while (param_2 != 0);
  if (ppcVar5 == (char **)0x0) {
    if (pcStackY_18 != (char *)0x0) {
      *(int *)(pcStackY_18 + -8) = *(int *)(pcStackY_18 + -8) + -1;
    }
    _System_LStrAsg(param_1,pcStackY_18);
  }
                    /* WARNING: Could not recover jumptable at 0x00405807. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  (*UNRECOVERED_JUMPTABLE)(UNRECOVERED_JUMPTABLE);
  return;
}

