// addr:     00733590
// name:     FUN_00733590
// signature: (none)
// body_size: 531
// callers:   RecordCustomBegin, RecordCustomBeginGUI, RecordCustomBeginMap, RecordCustomBeginStateMachine, RecordCustomBeginTagObject
// callees:   FUN_005b3d08, FUN_005b4544, FUN_005b4620, FUN_005b4838, FUN_00734134, FUN_00734178, FUN_007341a4, FUN_00863b54, FUN_008ce250, GetGUIRoot, _System_IsClass
// ----------------------------------------------------------------------


undefined1 FUN_00733590(int param_1,int param_2,uint param_3)

{
  undefined *obj;
  bool bVar1;
  int iVar2;
  undefined *puVar3;
  undefined4 uVar4;
  char cVar5;
  uint local_18;
  undefined1 local_14;
  undefined1 local_13;
  undefined1 local_12 [2];
  
  local_14 = 0;
  local_18 = param_3;
  if (*(int *)(param_1 + 0x118) == 0) {
    if (((((param_2 != 0) && (*(int *)(param_2 + 0x10) != 0)) && (1 < *(byte *)(param_1 + 0xf1))) &&
        ((*(char *)(param_1 + 0x130) != '\0' &&
         ((*(char *)(param_1 + 0xf1) != '\x03' || (*(char *)(param_1 + 0xe8) == '\x03')))))) &&
       ((-1 < (int)param_3 && (iVar2 = FUN_00863b54(param_2), (int)local_18 <= iVar2 + -1)))) {
      local_14 = 1;
      obj = *(undefined **)(param_2 + 0x10);
      bVar1 = _System_IsClass(obj,(undefined *)&PTR_FUN_007c31ac);
      if (bVar1) {
        cVar5 = '\x02';
      }
      else {
        bVar1 = _System_IsClass(obj,(undefined *)&PTR_FUN_007af634);
        if (bVar1) {
          cVar5 = '\x01';
        }
        else {
          bVar1 = _System_IsClass(obj,&DAT_007899cc);
          if (bVar1) {
            cVar5 = '\x03';
          }
          else {
            puVar3 = GetGUIRoot(*(undefined **)(param_1 + 0x70));
            if (obj == puVar3) {
              cVar5 = '\x04';
            }
            else if (*(int *)(*(int *)(param_1 + 0x70) + 0x5c) == *(int *)(param_2 + 0x10)) {
              cVar5 = '\x05';
            }
            else {
              cVar5 = '\0';
            }
          }
        }
      }
      if (cVar5 == '\0') {
        *(undefined4 *)(param_1 + 0x120) = 0;
        *(undefined4 *)(param_1 + 0x11c) = 0;
        *(undefined1 *)(param_1 + 0x124) = 0;
      }
      else {
        uVar4 = FUN_005b3d08();
        *(undefined4 *)(param_1 + 0x118) = uVar4;
        FUN_005b4544(uVar4,0);
        *(char *)(param_1 + 0x124) = cVar5;
        *(int *)(param_1 + 0x11c) = param_2;
        *(undefined4 *)(param_1 + 0x120) = *(undefined4 *)(param_2 + 0x10);
        local_13 = 0;
        FUN_005b4620(*(undefined4 *)(param_1 + 0x118),&local_13,1);
        FUN_005b4620(*(undefined4 *)(param_1 + 0x118),param_1 + 0x124,1);
        cVar5 = *(char *)(param_1 + 0x124);
        if (cVar5 == '\x01') {
          FUN_007341a4(param_1,*(undefined4 *)(param_1 + 0x118),*(undefined4 *)(param_1 + 0x120));
        }
        else if (cVar5 == '\x02') {
          FUN_00734134(param_1,*(undefined4 *)(param_1 + 0x118),*(undefined4 *)(param_1 + 0x120));
        }
        else if (cVar5 == '\x03') {
          FUN_00734178(param_1,*(undefined4 *)(param_1 + 0x118),*(undefined4 *)(param_1 + 0x120));
        }
        if (*(int *)(param_1 + 0x13c) < 1) {
          FUN_005b4620(*(undefined4 *)(param_1 + 0x118),&local_18,4);
        }
        else {
          FUN_005b4838(*(undefined4 *)(param_1 + 0x118),local_18 & 0xff);
        }
        local_12[0] = 0;
        FUN_005b4620(*(undefined4 *)(param_1 + 0x118),local_12,1);
        local_14 = 1;
      }
    }
  }
  else {
    FUN_008ce250(0,"TXRecordManager.BeginCustomPackage in progress");
  }
  return local_14;
}

