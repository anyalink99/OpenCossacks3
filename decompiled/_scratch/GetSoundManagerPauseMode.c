// addr:     006bc10c
// name:     GetSoundManagerPauseMode
// signature: DWS-native: function GetSoundManagerPauseMode(const svolumegroup: String): Boolean
// body_size: 280
// callers:   (none)
// callees:   FUN_005167b8, FUN_008351cc, GetDMScriptRoot, _System_LStrEqu
// ----------------------------------------------------------------------


/* DWS-native: function GetSoundManagerPauseMode(const svolumegroup: String): Boolean */

bool __stdcall GetSoundManagerPauseMode(char *svolumegroup)

{
  bool bVar1;
  undefined1 uVar2;
  undefined *puVar3;
  int iVar4;
  undefined4 uVar5;
  
  puVar3 = GetDMScriptRoot();
  iVar4 = FUN_008351cc(*(undefined4 *)(*(int *)(puVar3 + 0x4c) + 0x88));
  if (iVar4 == 0) {
    uVar2 = 0;
  }
  else {
    bVar1 = _System_LStrEqu(svolumegroup,"svgMusic");
    if (bVar1) {
      puVar3 = GetDMScriptRoot();
      uVar5 = FUN_008351cc(*(undefined4 *)(*(int *)(puVar3 + 0x4c) + 0x88));
      uVar2 = FUN_005167b8(uVar5,2,1);
    }
    else {
      bVar1 = _System_LStrEqu(svolumegroup,"svgAmbient");
      if (bVar1) {
        puVar3 = GetDMScriptRoot();
        uVar5 = FUN_008351cc(*(undefined4 *)(*(int *)(puVar3 + 0x4c) + 0x88));
        uVar2 = FUN_005167b8(uVar5,1,1);
      }
      else {
        bVar1 = _System_LStrEqu(svolumegroup,"svgSFX");
        if (bVar1) {
          puVar3 = GetDMScriptRoot();
          uVar5 = FUN_008351cc(*(undefined4 *)(*(int *)(puVar3 + 0x4c) + 0x88));
          uVar2 = FUN_005167b8(uVar5,0,1);
        }
        else {
          bVar1 = _System_LStrEqu(svolumegroup,"svgVoice");
          if (bVar1) {
            puVar3 = GetDMScriptRoot();
            uVar5 = FUN_008351cc(*(undefined4 *)(*(int *)(puVar3 + 0x4c) + 0x88));
            uVar2 = FUN_005167b8(uVar5,4,1);
          }
          else {
            bVar1 = _System_LStrEqu(svolumegroup,"svgInterface");
            if (bVar1) {
              puVar3 = GetDMScriptRoot();
              uVar5 = FUN_008351cc(*(undefined4 *)(*(int *)(puVar3 + 0x4c) + 0x88));
              uVar2 = FUN_005167b8(uVar5,3,1);
            }
            else {
              uVar2 = 0;
            }
          }
        }
      }
    }
  }
  return (bool)uVar2;
}

