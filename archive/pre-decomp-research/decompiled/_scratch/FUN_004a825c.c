// addr:     004a825c
// name:     FUN_004a825c
// signature: (none)
// body_size: 488
// callers:   FUN_004a7e28, FUN_004a8448
// callees:   FUN_004a582c, FUN_004a7890, FUN_004a8078
// ----------------------------------------------------------------------


char FUN_004a825c(undefined4 param_1,int param_2,undefined4 param_3,float param_4)

{
  char cVar1;
  float10 in_ST0;
  float10 in_ST1;
  float10 in_ST2;
  float10 in_ST3;
  float10 in_ST4;
  float10 in_ST5;
  float10 in_ST6;
  undefined1 local_80 [12];
  undefined1 local_74 [12];
  undefined1 local_68 [12];
  undefined1 local_5c [12];
  undefined1 local_50 [12];
  undefined1 local_44 [12];
  undefined1 local_38 [12];
  undefined1 local_2c [12];
  float local_20;
  float local_1c;
  float local_18;
  float local_14;
  float local_10;
  float local_c;
  float local_8;
  
  local_20 = -param_4;
  FUN_004a7890(param_2 + 0x68,param_2 + 0x58,param_2 + 0x28,local_50);
  FUN_004a7890(param_2 + 0x68,param_2 + 0x38,param_2 + 0x28,local_44);
  FUN_004a7890(param_2 + 0x68,param_2 + 0x38,param_2 + 0x48,local_38);
  FUN_004a7890(param_2 + 0x68,param_2 + 0x58,param_2 + 0x48,local_2c);
  FUN_004a7890(param_2 + 0x78,param_2 + 0x58,param_2 + 0x28,local_80);
  FUN_004a7890(param_2 + 0x78,param_2 + 0x38,param_2 + 0x28,local_74);
  FUN_004a7890(param_2 + 0x78,param_2 + 0x38,param_2 + 0x48,local_68);
  FUN_004a7890(param_2 + 0x78,param_2 + 0x58,param_2 + 0x48,local_5c);
  FUN_004a582c(param_2 + 0x28,param_1);
  local_8 = (float)in_ST0;
  FUN_004a582c(param_2 + 0x48,param_1);
  local_c = (float)in_ST1;
  FUN_004a582c(param_2 + 0x38,param_1);
  local_10 = (float)in_ST2;
  FUN_004a582c(param_2 + 0x58,param_1);
  local_14 = (float)in_ST3;
  FUN_004a582c(param_2 + 0x68,param_1);
  local_1c = (float)in_ST4;
  FUN_004a582c(param_2 + 0x78,param_1);
  local_18 = (float)in_ST5;
  if (((((local_8 <= local_20) || (local_c <= local_20)) || (local_10 <= local_20)) ||
      ((local_14 <= local_20 || (local_1c <= local_20)))) || (local_18 <= local_20)) {
    cVar1 = '\0';
  }
  else {
    cVar1 = '\x01';
  }
  if (cVar1 == '\0') {
    cVar1 = '\0';
  }
  else if ((1 < (byte)((local_8 < 0.0) + (local_c < 0.0) + (local_10 < 0.0) + (local_14 < 0.0) +
                       (local_1c < 0.0) + (local_18 < 0.0))) &&
          (FUN_004a8078(param_1,local_50,local_80), (float10)param_4 < in_ST6)) {
    cVar1 = '\0';
  }
  return cVar1;
}

