// addr:     006bc414
// name:     GetSoundManagerMuteMode
// signature: DWS-native: function GetSoundManagerMuteMode(const svolumegroup: String): Boolean
// body_size: 290
// callers:   (none)
// callees:   FUN_005167b8, FUN_008351cc, GetDMScriptRoot, _System_LStrEqu
// ----------------------------------------------------------------------


/* DWS-native: function GetSoundManagerMuteMode(const svolumegroup: String): Boolean */

bool __stdcall GetSoundManagerMuteMode(char *svolumegroup)

{
  bool bVar1;
  undefined *puVar2;
  int iVar3;
  undefined4 uVar4;
  undefined1 unaff_BL;
  
  puVar2 = GetDMScriptRoot();
  iVar3 = FUN_008351cc(*(undefined4 *)(*(int *)(puVar2 + 0x4c) + 0x88));
  if (iVar3 == 0) {
    unaff_BL = 0;
  }
  else {
    bVar1 = _System_LStrEqu(svolumegroup,"svgMusic");
    if (bVar1) {
      puVar2 = GetDMScriptRoot();
      uVar4 = FUN_008351cc(*(undefined4 *)(*(int *)(puVar2 + 0x4c) + 0x88));
      unaff_BL = FUN_005167b8(uVar4,2,0);
    }
    else {
      bVar1 = _System_LStrEqu(svolumegroup,"svgAmbient");
      if (bVar1) {
        puVar2 = GetDMScriptRoot();
        uVar4 = FUN_008351cc(*(undefined4 *)(*(int *)(puVar2 + 0x4c) + 0x88));
        unaff_BL = FUN_005167b8(uVar4,1,0);
      }
      else {
        bVar1 = _System_LStrEqu(svolumegroup,"svgSFX");
        if (bVar1) {
          puVar2 = GetDMScriptRoot();
          uVar4 = FUN_008351cc(*(undefined4 *)(*(int *)(puVar2 + 0x4c) + 0x88));
          unaff_BL = FUN_005167b8(uVar4,0,0);
        }
        else {
          bVar1 = _System_LStrEqu(svolumegroup,"svgVoice");
          if (bVar1) {
            puVar2 = GetDMScriptRoot();
            uVar4 = FUN_008351cc(*(undefined4 *)(*(int *)(puVar2 + 0x4c) + 0x88));
            unaff_BL = FUN_005167b8(uVar4,4,0);
          }
          else {
            bVar1 = _System_LStrEqu(svolumegroup,"svgInterface");
            if (bVar1) {
              puVar2 = GetDMScriptRoot();
              uVar4 = FUN_008351cc(*(undefined4 *)(*(int *)(puVar2 + 0x4c) + 0x88));
              unaff_BL = FUN_005167b8(uVar4,3,0);
            }
          }
        }
      }
    }
  }
  return (bool)unaff_BL;
}

