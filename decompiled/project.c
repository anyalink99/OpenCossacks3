// =============================================================== //
// Bucket: project
// Functions: 17
// =============================================================== //
//
// Table of contents:
//   GetProjectMode                                               @ 006aa3ec  body=52, c=0/2
//   GetProjectModeInt                                            @ 006aa420  body=27, c=0/1
//   GetProjectOptionAsBoolean                                    @ 006ace14  body=67, c=0/3
//   GetProjectOptionAsFloat                                      @ 006ace68  body=84, c=0/3
//   GetProjectOptionAsInteger                                    @ 006acdc0  body=68, c=0/3
//   GetProjectOptionAsString                                     @ 006ada80  body=1790, c=3/20
//   ProjectLoadDecalMaterial                                     @ 006aca88  body=43, c=0/3
//   ProjectLoadLodActor                                          @ 006ac924  body=43, c=0/3
//   ProjectLoadLodActorsAndMaterials                             @ 006ac950  body=295, c=0/13
//   ProjectLoadPFXMaterial                                       @ 006acab4  body=128, c=0/5
//   ProjectSaveOptions                                           @ 006ae450  body=14, c=0/2
//   SetProjectMode                                               @ 006aa43c  body=203, c=0/7
//   SetProjectModeInt                                            @ 006aa528  body=161, c=0/6
//   SetProjectOptionAsBoolean                                    @ 006acd0c  body=70, c=0/3
//   SetProjectOptionAsFloat                                      @ 006acd64  body=75, c=0/3
//   SetProjectOptionAsInteger                                    @ 006accb8  body=68, c=0/3
//   SetProjectOptionAsString                                     @ 006acecc  body=2275, c=3/39
//
// =============================================================== //

// --- GetProjectMode  @006aa3ec  body=52  c=0/2 ---
//   callees: FUN_00789b54, GetDMScriptRoot


/* DWS-native: function GetProjectMode(): String */

char * __stdcall GetProjectMode(void)

{
  undefined *puVar1;
  char *pcVar2;
  undefined4 in_stack_00000004;
  
  puVar1 = GetDMScriptRoot();
  if (*(int *)(puVar1 + 0x4c) == 0) {
    pcVar2 = (char *)FUN_00789b54(0,in_stack_00000004);
  }
  else {
    puVar1 = GetDMScriptRoot();
    pcVar2 = (char *)FUN_00789b54(CONCAT31((int3)((uint)*(int *)(puVar1 + 0x4c) >> 8),
                                           *(undefined1 *)(*(int *)(puVar1 + 0x4c) + 0x74)),
                                  in_stack_00000004);
  }
  return pcVar2;
}


// --- GetProjectModeInt  @006aa420  body=27  c=0/1 ---
//   callees: GetDMScriptRoot


/* DWS-native: function GetProjectModeInt(): Integer */

int __stdcall GetProjectModeInt(void)

{
  undefined *puVar1;
  
  puVar1 = GetDMScriptRoot();
  if (*(int *)(puVar1 + 0x4c) != 0) {
    puVar1 = GetDMScriptRoot();
    return (uint)*(byte *)(*(int *)(puVar1 + 0x4c) + 0x74);
  }
  return 0;
}


// --- GetProjectOptionAsBoolean  @006ace14  body=67  c=0/3 ---
//   callees: FUN_0040cb04, GetProjectOptionAsString, _System_LStrClr


/* DWS-native: function GetProjectOptionAsBoolean(const aoption: String):Boolean */

bool __stdcall GetProjectOptionAsBoolean(char *aoption)

{
  char *pcVar1;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_18;
  undefined1 *puStack_14;
  undefined1 *puStack_10;
  char *local_8;
  
  puStack_10 = &stack0xfffffffc;
  local_8 = (char *)0x0;
  puStack_14 = &LAB_006ace57;
  uStack_18 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_18;
  GetProjectOptionAsString((char *)&local_8);
  FUN_0040cb04(local_8,0);
  *in_FS_OFFSET = uStack_18;
  puStack_10 = &LAB_006ace5e;
  puStack_14 = (undefined1 *)0x6ace56;
  pcVar1 = _System_LStrClr(&local_8);
  return SUB41(pcVar1,0);
}


// --- GetProjectOptionAsFloat  @006ace68  body=84  c=0/3 ---
//   callees: FUN_0089a5d4, GetProjectOptionAsString, _System_LStrClr


/* DWS-native: function GetProjectOptionAsFloat(const aoption: String):Float */

float __stdcall GetProjectOptionAsFloat(char *aoption)

{
  char *pcVar1;
  undefined4 *in_FS_OFFSET;
  float10 in_ST0;
  undefined4 uStack_18;
  undefined1 *puStack_14;
  undefined1 *puStack_10;
  char *local_c;
  float local_8;
  
  puStack_10 = &stack0xfffffffc;
  local_c = (char *)0x0;
  puStack_14 = &LAB_006acebc;
  uStack_18 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_18;
  GetProjectOptionAsString((char *)&local_c);
  FUN_0089a5d4(local_c);
  local_8 = (float)in_ST0;
  *in_FS_OFFSET = uStack_18;
  puStack_10 = &LAB_006acec3;
  puStack_14 = (undefined1 *)0x6acebb;
  pcVar1 = _System_LStrClr(&local_c);
  return (float)pcVar1;
}


// --- GetProjectOptionAsInteger  @006acdc0  body=68  c=0/3 ---
//   callees: FUN_0040c9b4, GetProjectOptionAsString, _System_LStrClr


/* DWS-native: function GetProjectOptionAsInteger(const aoption: String):Integer */

int __stdcall GetProjectOptionAsInteger(char *aoption)

{
  char *pcVar1;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_18;
  undefined1 *puStack_14;
  undefined1 *puStack_10;
  char *local_8;
  
  puStack_10 = &stack0xfffffffc;
  local_8 = (char *)0x0;
  puStack_14 = &LAB_006ace04;
  uStack_18 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_18;
  GetProjectOptionAsString((char *)&local_8);
  FUN_0040c9b4(local_8,0xffffffff);
  *in_FS_OFFSET = uStack_18;
  puStack_10 = &LAB_006ace0b;
  puStack_14 = (undefined1 *)0x6ace03;
  pcVar1 = _System_LStrClr(&local_8);
  return (int)pcVar1;
}


// --- GetProjectOptionAsString  @006ada80  body=1790  c=3/20 ---
//   callees: FUN_0040c758, FUN_0040cbfc, FUN_00515720, FUN_00515770, FUN_0051577c, FUN_00515788, FUN_00515794, FUN_0057c9ec, ... +12 more
//   callers: GetProjectOptionAsBoolean, GetProjectOptionAsFloat, GetProjectOptionAsInteger


/* DWS-native: function GetProjectOptionAsString(const aoption: String):String */

char * __stdcall GetProjectOptionAsString(char *aoption)

{
  bool bVar1;
  undefined *puVar2;
  int iVar3;
  char *pcVar4;
  uint uVar5;
  undefined3 extraout_var;
  char *in_stack_00000008;
  
  _System_LStrClr((char **)aoption);
  bVar1 = _System_LStrEqu(in_stack_00000008,"ShaderType");
  if (bVar1) {
    puVar2 = GetDMScriptRoot();
    iVar3 = FUN_007101f0(*(undefined4 *)(puVar2 + 0x4c));
    iVar3 = *(int *)(*(int *)(iVar3 + 0xc4) + 400);
    pcVar4 = (char *)FUN_00858a24(CONCAT31((int3)((uint)iVar3 >> 8),*(undefined1 *)(iVar3 + 0x80)),
                                  aoption);
  }
  else {
    bVar1 = _System_LStrEqu(in_stack_00000008,"HorizonRenderEnabled");
    if (bVar1) {
      puVar2 = GetDMScriptRoot();
      iVar3 = FUN_007101f0(*(undefined4 *)(puVar2 + 0x4c));
      pcVar4 = (char *)FUN_0040cbfc(CONCAT31((int3)((uint)*(int *)(iVar3 + 0x144) >> 8),
                                             *(undefined1 *)(*(int *)(iVar3 + 0x144) + 0x104)),0,
                                    aoption);
    }
    else {
      bVar1 = _System_LStrEqu(in_stack_00000008,"TerrainBordersEnabled");
      if (bVar1) {
        puVar2 = GetDMScriptRoot();
        iVar3 = FUN_007101f0(*(undefined4 *)(puVar2 + 0x4c));
        pcVar4 = (char *)FUN_0040cbfc(CONCAT31((int3)((uint)*(int *)(iVar3 + 0x150) >> 8),
                                               *(undefined1 *)(*(int *)(iVar3 + 0x150) + 0x15c)),0,
                                      aoption);
      }
      else {
        bVar1 = _System_LStrEqu(in_stack_00000008,"TerrainBordersVisible");
        if (bVar1) {
          puVar2 = GetDMScriptRoot();
          iVar3 = FUN_007101f0(*(undefined4 *)(puVar2 + 0x4c));
          pcVar4 = (char *)FUN_0040cbfc(CONCAT31((int3)((uint)*(int *)(iVar3 + 0x150) >> 8),
                                                 *(undefined1 *)(*(int *)(iVar3 + 0x150) + 100)),0,
                                        aoption);
        }
        else {
          bVar1 = _System_LStrEqu(in_stack_00000008,"HDRType");
          if (bVar1) {
            puVar2 = GetDMScriptRoot();
            iVar3 = FUN_007101f0(*(undefined4 *)(puVar2 + 0x4c));
            pcVar4 = (char *)FUN_005da9dc(*(undefined1 *)(iVar3 + 0x14d),aoption);
          }
          else {
            bVar1 = _System_LStrEqu(in_stack_00000008,"DOFEnable");
            if (bVar1) {
              puVar2 = GetDMScriptRoot();
              iVar3 = FUN_007101f0(*(undefined4 *)(puVar2 + 0x4c));
              pcVar4 = (char *)FUN_0040cbfc(*(undefined1 *)(iVar3 + 0x160),0,aoption);
            }
            else {
              bVar1 = _System_LStrEqu(in_stack_00000008,"SSAOEnable");
              if (bVar1) {
                puVar2 = GetDMScriptRoot();
                iVar3 = FUN_007101f0(*(undefined4 *)(puVar2 + 0x4c));
                pcVar4 = (char *)FUN_0040cbfc(*(undefined1 *)(iVar3 + 0x161),0,aoption);
              }
              else {
                bVar1 = _System_LStrEqu(in_stack_00000008,"FXAAEnable");
                if (bVar1) {
                  puVar2 = GetDMScriptRoot();
                  iVar3 = FUN_007101f0(*(undefined4 *)(puVar2 + 0x4c));
                  pcVar4 = (char *)FUN_0040cbfc(*(undefined1 *)(iVar3 + 0x162),0,aoption);
                }
                else {
                  bVar1 = _System_LStrEqu(in_stack_00000008,"AntiAliasing");
                  if (bVar1) {
                    puVar2 = GetDMScriptRoot();
                    uVar5 = FUN_00717998(*(undefined4 *)(puVar2 + 0x4c));
                    _System_LStrAsg((char **)aoption,
                                    *(char **)(PTR_PTR_008fbbdc + (uVar5 & 0x7f) * 4));
                    pcVar4 = aoption;
                  }
                  else {
                    bVar1 = _System_LStrEqu(in_stack_00000008,"VSyncMode");
                    if (bVar1) {
                      puVar2 = GetDMScriptRoot();
                      uVar5 = FUN_0057c9ec(*(undefined4 *)(*(int *)(puVar2 + 0x4c) + 0x54));
                      _System_LStrAsg((char **)aoption,
                                      *(char **)(PTR_PTR_008fc400 + (uVar5 & 0x7f) * 4));
                      pcVar4 = aoption;
                    }
                    else {
                      bVar1 = _System_LStrEqu(in_stack_00000008,"WaterReflection");
                      if (bVar1) {
                        puVar2 = GetDMScriptRoot();
                        _System_LStrAsg((char **)aoption,
                                        *(char **)(PTR_PTR_008fbdec +
                                                  (uint)*(byte *)(*(int *)(*(int *)(*(int *)(puVar2 
                                                  + 0x4c) + 0x5c) + 0x28) + 4) * 4));
                        pcVar4 = aoption;
                      }
                      else {
                        bVar1 = _System_LStrEqu(in_stack_00000008,"TextureFilteringQuality");
                        if (bVar1) {
                          puVar2 = GetDMScriptRoot();
                          uVar5 = FUN_0057d3a0(*(undefined4 *)(*(int *)(puVar2 + 0x4c) + 0x54));
                          _System_LStrAsg((char **)aoption,
                                          *(char **)(PTR_PTR_008fc2a4 + (uVar5 & 0x7f) * 4));
                          pcVar4 = aoption;
                        }
                        else {
                          bVar1 = _System_LStrEqu(in_stack_00000008,"DDSDetailLevel");
                          if (bVar1) {
                            uVar5 = FUN_0088d8f0();
                            pcVar4 = (char *)FUN_0040c758(uVar5 & 0x7f,aoption);
                          }
                          else {
                            bVar1 = _System_LStrEqu(in_stack_00000008,"ShadowMapEnabled");
                            if (bVar1) {
                              puVar2 = GetDMScriptRoot();
                              iVar3 = FUN_007101f0(*(undefined4 *)(puVar2 + 0x4c));
                              pcVar4 = (char *)FUN_0040cbfc(*(undefined1 *)(iVar3 + 0xd3),0,aoption)
                              ;
                            }
                            else {
                              bVar1 = _System_LStrEqu(in_stack_00000008,"ShadowMap");
                              if (bVar1) {
                                puVar2 = GetDMScriptRoot();
                                iVar3 = FUN_007101f0(*(undefined4 *)(puVar2 + 0x4c));
                                pcVar4 = (char *)FUN_0040c758(*(undefined4 *)
                                                               (*(int *)(iVar3 + 0xc4) + 0xb4),
                                                              aoption);
                              }
                              else {
                                bVar1 = _System_LStrEqu(in_stack_00000008,"PFX");
                                if (bVar1) {
                                  puVar2 = GetDMScriptRoot();
                                  iVar3 = *(int *)(*(int *)(*(int *)(puVar2 + 0x4c) + 0x50) + 0x88);
                                  pcVar4 = (char *)FUN_0040cbfc(CONCAT31((int3)((uint)iVar3 >> 8),
                                                                         *(undefined1 *)
                                                                          (iVar3 + 0x18)),0,aoption)
                                  ;
                                }
                                else {
                                  bVar1 = _System_LStrEqu(in_stack_00000008,"CoverEnabled");
                                  if (bVar1) {
                                    puVar2 = GetDMScriptRoot();
                                    iVar3 = FUN_007101f0(*(undefined4 *)(puVar2 + 0x4c));
                                    iVar3 = *(int *)(*(int *)(iVar3 + 0xb4) + 0xcc);
                                    pcVar4 = (char *)FUN_0040cbfc(CONCAT31((int3)((uint)iVar3 >> 8),
                                                                           *(undefined1 *)
                                                                            (iVar3 + 0x180)),0,
                                                                  aoption);
                                  }
                                  else {
                                    bVar1 = _System_LStrEqu(in_stack_00000008,"CoverPPLEnabled");
                                    if (bVar1) {
                                      puVar2 = GetDMScriptRoot();
                                      iVar3 = FUN_007101f0(*(undefined4 *)(puVar2 + 0x4c));
                                      iVar3 = *(int *)(*(int *)(iVar3 + 0xb4) + 0xcc);
                                      pcVar4 = (char *)FUN_0040cbfc(CONCAT31((int3)((uint)iVar3 >> 8
                                                                                   ),*(undefined1 *)
                                                                                      (iVar3 + 0x181
                                                                                      )),0,aoption);
                                    }
                                    else {
                                      bVar1 = _System_LStrEqu(in_stack_00000008,
                                                              "SelfShadowingTerrain");
                                      if (bVar1) {
                                        puVar2 = GetDMScriptRoot();
                                        iVar3 = FUN_007101f0(*(undefined4 *)(puVar2 + 0x4c));
                                        iVar3 = *(int *)(*(int *)(iVar3 + 0xb4) + 0xcc);
                                        pcVar4 = (char *)FUN_0040cbfc(CONCAT31((int3)((uint)iVar3 >>
                                                                                     8),*(undefined1
                                                                                          *)(iVar3 +
                                                                                            0x184)),
                                                                      0,aoption);
                                      }
                                      else {
                                        bVar1 = _System_LStrEqu(in_stack_00000008,"svgMusic");
                                        if (bVar1) {
                                          puVar2 = GetDMScriptRoot();
                                          iVar3 = FUN_008351cc(*(undefined4 *)
                                                                (*(int *)(puVar2 + 0x4c) + 0x88));
                                          pcVar4 = (char *)0x0;
                                          if (iVar3 != 0) {
                                            puVar2 = GetDMScriptRoot();
                                            FUN_008351cc(*(undefined4 *)
                                                          (*(int *)(puVar2 + 0x4c) + 0x88));
                                            FUN_0051577c();
                                            pcVar4 = (char *)FUN_0089a60c(aoption);
                                          }
                                        }
                                        else {
                                          bVar1 = _System_LStrEqu(in_stack_00000008,"svgAmbient");
                                          if (bVar1) {
                                            puVar2 = GetDMScriptRoot();
                                            iVar3 = FUN_008351cc(*(undefined4 *)
                                                                  (*(int *)(puVar2 + 0x4c) + 0x88));
                                            pcVar4 = (char *)0x0;
                                            if (iVar3 != 0) {
                                              puVar2 = GetDMScriptRoot();
                                              FUN_008351cc(*(undefined4 *)
                                                            (*(int *)(puVar2 + 0x4c) + 0x88));
                                              FUN_00515770();
                                              pcVar4 = (char *)FUN_0089a60c(aoption);
                                            }
                                          }
                                          else {
                                            bVar1 = _System_LStrEqu(in_stack_00000008,"svgSFX");
                                            if (bVar1) {
                                              puVar2 = GetDMScriptRoot();
                                              iVar3 = FUN_008351cc(*(undefined4 *)
                                                                    (*(int *)(puVar2 + 0x4c) + 0x88)
                                                                  );
                                              pcVar4 = (char *)0x0;
                                              if (iVar3 != 0) {
                                                puVar2 = GetDMScriptRoot();
                                                FUN_008351cc(*(undefined4 *)
                                                              (*(int *)(puVar2 + 0x4c) + 0x88));
                                                FUN_00515788();
                                                pcVar4 = (char *)FUN_0089a60c(aoption);
                                              }
                                            }
                                            else {
                                              bVar1 = _System_LStrEqu(in_stack_00000008,"svgVoice");
                                              if (bVar1) {
                                                puVar2 = GetDMScriptRoot();
                                                iVar3 = FUN_008351cc(*(undefined4 *)
                                                                      (*(int *)(puVar2 + 0x4c) +
                                                                      0x88));
                                                pcVar4 = (char *)0x0;
                                                if (iVar3 != 0) {
                                                  puVar2 = GetDMScriptRoot();
                                                  FUN_008351cc(*(undefined4 *)
                                                                (*(int *)(puVar2 + 0x4c) + 0x88));
                                                  FUN_00515794();
                                                  pcVar4 = (char *)FUN_0089a60c(aoption);
                                                }
                                              }
                                              else {
                                                bVar1 = _System_LStrEqu(in_stack_00000008,
                                                                        "svgInterface");
                                                if (bVar1) {
                                                  puVar2 = GetDMScriptRoot();
                                                  iVar3 = FUN_008351cc(*(undefined4 *)
                                                                        (*(int *)(puVar2 + 0x4c) +
                                                                        0x88));
                                                  pcVar4 = (char *)0x0;
                                                  if (iVar3 != 0) {
                                                    puVar2 = GetDMScriptRoot();
                                                    FUN_008351cc(*(undefined4 *)
                                                                  (*(int *)(puVar2 + 0x4c) + 0x88));
                                                    FUN_00515720();
                                                    pcVar4 = (char *)FUN_0089a60c(aoption);
                                                  }
                                                }
                                                else {
                                                  bVar1 = _System_LStrEqu(in_stack_00000008,
                                                                          "Sound.Master");
                                                  if (bVar1) {
                                                    puVar2 = GetDMScriptRoot();
                                                    iVar3 = FUN_008351cc(*(undefined4 *)
                                                                          (*(int *)(puVar2 + 0x4c) +
                                                                          0x88));
                                                    pcVar4 = (char *)0x0;
                                                    if (iVar3 != 0) {
                                                      puVar2 = GetDMScriptRoot();
                                                      FUN_008351cc(*(undefined4 *)
                                                                    (*(int *)(puVar2 + 0x4c) + 0x88)
                                                                  );
                                                      pcVar4 = (char *)FUN_0089a60c(aoption);
                                                    }
                                                  }
                                                  else {
                                                    bVar1 = _System_LStrEqu(in_stack_00000008,
                                                                            "qual.tiles");
                                                    if (bVar1) {
                                                      puVar2 = GetDMScriptRoot();
                                                      _System_LStrAsg((char **)aoption,
                                                                      *(char **)(*(int *)(*(int *)(
                                                  puVar2 + 0x4c) + 0x50) + 0x24));
                                                  pcVar4 = aoption;
                                                  }
                                                  else {
                                                    bVar1 = _System_LStrEqu(in_stack_00000008,
                                                                            "qual.declas");
                                                    if (bVar1) {
                                                      puVar2 = GetDMScriptRoot();
                                                      _System_LStrAsg((char **)aoption,
                                                                      *(char **)(*(int *)(*(int *)(
                                                  puVar2 + 0x4c) + 0x50) + 100));
                                                  pcVar4 = aoption;
                                                  }
                                                  else {
                                                    bVar1 = _System_LStrEqu(in_stack_00000008,
                                                                            "qual.materials");
                                                    if (bVar1) {
                                                      puVar2 = GetDMScriptRoot();
                                                      _System_LStrAsg((char **)aoption,
                                                                      *(char **)(*(int *)(*(int *)(
                                                  puVar2 + 0x4c) + 0x50) + 0x9c));
                                                  pcVar4 = aoption;
                                                  }
                                                  else {
                                                    bVar1 = _System_LStrEqu(in_stack_00000008,
                                                                            "qual.geometry");
                                                    if (bVar1) {
                                                      puVar2 = GetDMScriptRoot();
                                                      _System_LStrAsg((char **)aoption,
                                                                      *(char **)(*(int *)(*(int *)(
                                                  puVar2 + 0x4c) + 0x50) + 0xa4));
                                                  pcVar4 = aoption;
                                                  }
                                                  else {
                                                    bVar1 = _System_LStrEqu(in_stack_00000008,
                                                                            "qual.grass");
                                                    if (bVar1) {
                                                      puVar2 = GetDMScriptRoot();
                                                      _System_LStrAsg((char **)aoption,
                                                                      *(char **)(*(int *)(*(int *)(
                                                  puVar2 + 0x4c) + 0x50) + 0x3c));
                                                  pcVar4 = aoption;
                                                  }
                                                  else {
                                                    bVar1 = _System_LStrEqu(in_stack_00000008,
                                                                            "UseMultithreadedMode");
                                                    pcVar4 = (char *)CONCAT31(extraout_var,bVar1);
                                                    if (bVar1) {
                                                      puVar2 = GetDMScriptRoot();
                                                      pcVar4 = (char *)FUN_0040cbfc(CONCAT31((int3)(
                                                  (uint)*(int *)(puVar2 + 0x4c) >> 8),
                                                  *(undefined1 *)(*(int *)(puVar2 + 0x4c) + 0x1d1)),
                                                  0,aoption);
                                                  }
                                                  }
                                                  }
                                                  }
                                                  }
                                                  }
                                                  }
                                                }
                                              }
                                            }
                                          }
                                        }
                                      }
                                    }
                                  }
                                }
                              }
                            }
                          }
                        }
                      }
                    }
                  }
                }
              }
            }
          }
        }
      }
    }
  }
  return pcVar4;
}


// --- ProjectLoadDecalMaterial  @006aca88  body=43  c=0/3 ---
//   callees: FUN_004f08f8, FUN_00870b20, GetDMScriptRoot


/* DWS-native: procedure ProjectLoadDecalMaterial(const libmat: String) */

void __stdcall ProjectLoadDecalMaterial(char *libmat)

{
  undefined *puVar1;
  int iVar2;
  
  puVar1 = GetDMScriptRoot();
  iVar2 = FUN_00870b20(*(undefined4 *)
                        (*(int *)(*(int *)(*(int *)(puVar1 + 0x4c) + 0x50) + 0x5c) + 0x1c),libmat);
  if (iVar2 != 0) {
    FUN_004f08f8(iVar2,1);
  }
  return;
}


// --- ProjectLoadLodActor  @006ac924  body=43  c=0/3 ---
//   callees: FUN_00567a88, FUN_00567e5c, GetDMScriptRoot


/* DWS-native: procedure ProjectLoadLodActor(const lodactorname: String) */

void __stdcall ProjectLoadLodActor(char *lodactorname)

{
  undefined *puVar1;
  int iVar2;
  
  puVar1 = GetDMScriptRoot();
  iVar2 = FUN_00567e5c(*(undefined4 *)(*(int *)(*(int *)(puVar1 + 0x4c) + 0x50) + 0xa0),lodactorname
                      );
  if (iVar2 != 0) {
    FUN_00567a88(iVar2,1);
  }
  return;
}


// --- ProjectLoadLodActorsAndMaterials  @006ac950  body=295  c=0/13 ---
//   callees: FUN_004f08f8, FUN_004f20b4, FUN_00572df0, FUN_00573a00, FUN_00573a88, FUN_00573ad8, FUN_00573f58, FUN_00710068, ... +5 more


/* DWS-native: procedure ProjectLoadLodActorsAndMaterials(const race, base: String) */

void __stdcall ProjectLoadLodActorsAndMaterials(char *race,char *base)

{
  char *pcVar1;
  undefined *puVar2;
  undefined4 uVar3;
  int iVar4;
  int iVar5;
  int *piVar6;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_2c;
  undefined1 *puStack_28;
  undefined1 *puStack_24;
  char *local_18;
  int local_14;
  int local_10;
  int local_c;
  int local_8;
  
  puStack_24 = &stack0xfffffffc;
  local_18 = (char *)0x0;
  puStack_28 = &LAB_006aca77;
  uStack_2c = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_2c;
  puVar2 = GetDMScriptRoot();
  uVar3 = FUN_00710068(*(undefined4 *)(puVar2 + 0x4c));
  iVar4 = FUN_00572df0(uVar3,race);
  if (iVar4 != 0) {
    iVar4 = FUN_00573f58(*(undefined4 *)(iVar4 + 0x34),base);
    if (iVar4 != 0) {
      FUN_00573a88(iVar4,1);
      iVar5 = FUN_00573ad8(iVar4);
      if (*(int *)(iVar5 + 0x24) != 0) {
        iVar5 = FUN_00573ad8(iVar4);
        iVar5 = FUN_0083f088(*(undefined4 *)(iVar5 + 0x24));
        if (-1 < iVar5 + -1) {
          local_8 = 0;
          local_10 = iVar5;
          do {
            iVar5 = FUN_00573ad8(iVar4);
            FUN_0083f060(*(undefined4 *)(iVar5 + 0x24),local_8);
            piVar6 = (int *)FUN_0083e724();
            iVar5 = (**(code **)(*piVar6 + 0x14))();
            if (-1 < iVar5 + -1) {
              local_c = 0;
              local_14 = iVar5;
              do {
                iVar5 = FUN_00573ad8(iVar4);
                FUN_0083f060(*(undefined4 *)(iVar5 + 0x24),local_8);
                piVar6 = (int *)FUN_0083e724();
                (**(code **)(*piVar6 + 0xc))(piVar6,local_c,&local_18);
                pcVar1 = local_18;
                iVar5 = FUN_00573a00(iVar4);
                iVar5 = FUN_004f20b4(*(undefined4 *)(*(int *)(iVar5 + 0xa0) + 0x38),pcVar1);
                if (iVar5 != 0) {
                  FUN_004f08f8(iVar5,1);
                }
                local_c = local_c + 1;
                local_14 = local_14 + -1;
              } while (local_14 != 0);
            }
            local_8 = local_8 + 1;
            local_10 = local_10 + -1;
          } while (local_10 != 0);
        }
      }
    }
  }
  *in_FS_OFFSET = uStack_2c;
  puStack_24 = &LAB_006aca7e;
  puStack_28 = (undefined1 *)0x6aca76;
  _System_LStrClr(&local_18);
  return;
}


// --- ProjectLoadPFXMaterial  @006acab4  body=128  c=0/5 ---
//   callees: FUN_004f08f8, FUN_004f0be4, FUN_00870b20, FUN_008712a8, GetDMScriptRoot


/* DWS-native: procedure ProjectLoadPFXMaterial(const libmat: String) */

void __stdcall ProjectLoadPFXMaterial(char *libmat)

{
  undefined *puVar1;
  int iVar2;
  undefined4 uVar3;
  int iVar4;
  
  if (libmat == (char *)0x0) {
    puVar1 = GetDMScriptRoot();
    iVar2 = FUN_008712a8(*(undefined4 *)(*(int *)(*(int *)(puVar1 + 0x4c) + 0x50) + 0x160));
    if (-1 < iVar2 + -1) {
      iVar4 = 0;
      do {
        puVar1 = GetDMScriptRoot();
        uVar3 = FUN_004f0be4(*(undefined4 *)
                              (*(int *)(*(int *)(*(int *)(*(int *)(puVar1 + 0x4c) + 0x50) + 0x160) +
                                       0x38) + 0x34),iVar4);
        FUN_004f08f8(uVar3,1);
        iVar4 = iVar4 + 1;
        iVar2 = iVar2 + -1;
      } while (iVar2 != 0);
    }
  }
  else {
    puVar1 = GetDMScriptRoot();
    iVar2 = FUN_00870b20(*(undefined4 *)(*(int *)(*(int *)(puVar1 + 0x4c) + 0x50) + 0x160),libmat);
    if (iVar2 != 0) {
      FUN_004f08f8(iVar2,1);
    }
  }
  return;
}


// --- ProjectSaveOptions  @006ae450  body=14  c=0/2 ---
//   callees: FUN_007110d0, GetDMScriptRoot


/* DWS-native: procedure ProjectSaveOptions */

void __stdcall ProjectSaveOptions(void)

{
  undefined *puVar1;
  
  puVar1 = GetDMScriptRoot();
  FUN_007110d0(*(undefined4 *)(puVar1 + 0x4c));
  return;
}


// --- SetProjectMode  @006aa43c  body=203  c=0/7 ---
//   callees: FUN_007101e4, FUN_007175c0, FUN_007175d0, FUN_00740878, FUN_007907ec, GetDMScriptRoot, _System_LStrEqu


/* DWS-native: procedure SetProjectMode(const mode: String) */

void __stdcall SetProjectMode(char *mode)

{
  bool bVar1;
  undefined1 uVar2;
  undefined *puVar3;
  undefined4 uVar4;
  char cVar5;
  
  bVar1 = _System_LStrEqu(mode,"pmNone");
  if (bVar1) {
    cVar5 = '\0';
  }
  else {
    bVar1 = _System_LStrEqu(mode,"pmEdit");
    if (bVar1) {
      cVar5 = '\x01';
    }
    else {
      cVar5 = '\x02';
    }
  }
  if (cVar5 == '\x02') {
    puVar3 = GetDMScriptRoot();
    if (*(int *)(*(int *)(*(int *)(puVar3 + 0x4c) + 0x68) + 0x108) == 0) {
      puVar3 = GetDMScriptRoot();
      uVar4 = FUN_007907ec(*(undefined4 *)(*(int *)(puVar3 + 0x4c) + 0x60),0);
      puVar3 = GetDMScriptRoot();
      FUN_00740878(*(undefined4 *)(*(int *)(puVar3 + 0x4c) + 0x68),uVar4);
    }
    puVar3 = GetDMScriptRoot();
    FUN_007101e4(*(undefined4 *)(puVar3 + 0x4c),2);
  }
  else if (cVar5 == '\x01') {
    puVar3 = GetDMScriptRoot();
    uVar2 = FUN_007175c0(*(undefined4 *)(puVar3 + 0x4c));
    puVar3 = GetDMScriptRoot();
    FUN_007101e4(*(undefined4 *)(puVar3 + 0x4c),1);
    puVar3 = GetDMScriptRoot();
    FUN_007175d0(*(undefined4 *)(puVar3 + 0x4c),uVar2);
  }
  else {
    puVar3 = GetDMScriptRoot();
    FUN_007101e4(*(undefined4 *)(puVar3 + 0x4c),cVar5);
  }
  return;
}


// --- SetProjectModeInt  @006aa528  body=161  c=0/6 ---
//   callees: FUN_007101e4, FUN_007175c0, FUN_007175d0, FUN_00740878, FUN_007907ec, GetDMScriptRoot


/* DWS-native: procedure SetProjectModeInt(const mode: Integer) */

void __stdcall SetProjectModeInt(int mode)

{
  undefined1 uVar1;
  undefined *puVar2;
  undefined4 uVar3;
  uint uVar4;
  
  uVar4 = mode & 0xff;
  if ((char)mode == '\x02') {
    puVar2 = GetDMScriptRoot();
    if (*(int *)(*(int *)(*(int *)(puVar2 + 0x4c) + 0x68) + 0x108) == 0) {
      puVar2 = GetDMScriptRoot();
      uVar3 = FUN_007907ec(*(undefined4 *)(*(int *)(puVar2 + 0x4c) + 0x60),0);
      puVar2 = GetDMScriptRoot();
      FUN_00740878(*(undefined4 *)(*(int *)(puVar2 + 0x4c) + 0x68),uVar3);
    }
    puVar2 = GetDMScriptRoot();
    FUN_007101e4(*(undefined4 *)(puVar2 + 0x4c),uVar4);
  }
  else if ((char)mode == '\x01') {
    puVar2 = GetDMScriptRoot();
    uVar1 = FUN_007175c0(*(undefined4 *)(puVar2 + 0x4c));
    puVar2 = GetDMScriptRoot();
    FUN_007101e4(*(undefined4 *)(puVar2 + 0x4c),uVar4);
    puVar2 = GetDMScriptRoot();
    FUN_007175d0(*(undefined4 *)(puVar2 + 0x4c),uVar1);
  }
  else {
    puVar2 = GetDMScriptRoot();
    FUN_007101e4(*(undefined4 *)(puVar2 + 0x4c),uVar4);
  }
  return;
}


// --- SetProjectOptionAsBoolean  @006acd0c  body=70  c=0/3 ---
//   callees: FUN_0040cbfc, SetProjectOptionAsString, _System_LStrClr


/* DWS-native: function SetProjectOptionAsBoolean(const aoption: String; const avalue: Boolean):
   Boolean */

bool __stdcall SetProjectOptionAsBoolean(char *aoption,bool avalue)

{
  char *pcVar1;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_18;
  undefined1 *puStack_14;
  undefined1 *puStack_10;
  char *local_8;
  
  puStack_10 = &stack0xfffffffc;
  local_8 = (char *)0x0;
  puStack_14 = &LAB_006acd52;
  uStack_18 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_18;
  FUN_0040cbfc(avalue,0,&local_8);
  SetProjectOptionAsString(aoption,local_8);
  *in_FS_OFFSET = uStack_18;
  puStack_10 = &LAB_006acd59;
  puStack_14 = (undefined1 *)0x6acd51;
  pcVar1 = _System_LStrClr(&local_8);
  return SUB41(pcVar1,0);
}


// --- SetProjectOptionAsFloat  @006acd64  body=75  c=0/3 ---
//   callees: FUN_0089a60c, SetProjectOptionAsString, _System_LStrClr


/* DWS-native: function SetProjectOptionAsFloat(const aoption: String; const avalue: Float): Boolean
    */

bool __stdcall SetProjectOptionAsFloat(char *aoption,float avalue)

{
  char *pcVar1;
  undefined4 *in_FS_OFFSET;
  undefined4 local_24;
  undefined4 uStack_18;
  undefined1 *puStack_14;
  undefined1 *puStack_10;
  char *local_8;
  
  puStack_10 = &stack0xfffffffc;
  local_8 = (char *)0x0;
  puStack_14 = &LAB_006acdaf;
  uStack_18 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_18;
  local_24 = SUB104((float10)avalue,0);
  FUN_0089a60c(&local_8);
  SetProjectOptionAsString(aoption,local_8);
  *in_FS_OFFSET = local_24;
  pcVar1 = _System_LStrClr(&local_8);
  return SUB41(pcVar1,0);
}


// --- SetProjectOptionAsInteger  @006accb8  body=68  c=0/3 ---
//   callees: FUN_0040c758, SetProjectOptionAsString, _System_LStrClr


/* DWS-native: function SetProjectOptionAsInteger(const aoption: String; const avalue: Integer):
   Boolean */

bool __stdcall SetProjectOptionAsInteger(char *aoption,int avalue)

{
  char *pcVar1;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_18;
  undefined1 *puStack_14;
  undefined1 *puStack_10;
  char *local_8;
  
  puStack_10 = &stack0xfffffffc;
  local_8 = (char *)0x0;
  puStack_14 = &LAB_006accfc;
  uStack_18 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_18;
  FUN_0040c758(avalue,&local_8);
  SetProjectOptionAsString(aoption,local_8);
  *in_FS_OFFSET = uStack_18;
  puStack_10 = &LAB_006acd03;
  puStack_14 = (undefined1 *)0x6accfb;
  pcVar1 = _System_LStrClr(&local_8);
  return SUB41(pcVar1,0);
}


// --- SetProjectOptionAsString  @006acecc  body=2275  c=3/39 ---
//   callees: FUN_0040c9b4, FUN_0040cb04, FUN_0051572c, FUN_005157a0, FUN_005157e4, FUN_00515828, FUN_0051586c, FUN_00515cb4, ... +31 more
//   callers: SetProjectOptionAsBoolean, SetProjectOptionAsFloat, SetProjectOptionAsInteger


/* DWS-native: function SetProjectOptionAsString(const aoption: String; const avalue: String):
   Boolean */

bool __stdcall SetProjectOptionAsString(char *aoption,char *avalue)

{
  bool bVar1;
  undefined1 uVar2;
  char cVar3;
  char cVar4;
  bool bVar5;
  undefined4 uVar6;
  undefined *puVar7;
  int iVar8;
  undefined4 uVar9;
  uint uVar10;
  
  bVar5 = false;
  bVar1 = _System_LStrEqu(aoption,"ShaderType");
  if (bVar1) {
    uVar6 = FUN_00858a40(avalue);
    puVar7 = GetDMScriptRoot();
    iVar8 = FUN_007101f0(*(undefined4 *)(puVar7 + 0x4c));
    FUN_0085ab08(*(undefined4 *)(*(int *)(iVar8 + 0xc4) + 400),uVar6);
  }
  else {
    bVar1 = _System_LStrEqu(aoption,"HDRType");
    if (bVar1) {
      uVar6 = FUN_005da9fc(avalue);
      puVar7 = GetDMScriptRoot();
      uVar9 = FUN_007101f0(*(undefined4 *)(puVar7 + 0x4c));
      FUN_005db274(uVar9,uVar6);
    }
    else {
      bVar1 = _System_LStrEqu(aoption,"DOFEnable");
      if (bVar1) {
        uVar2 = FUN_0040cb04(avalue,1);
        puVar7 = GetDMScriptRoot();
        iVar8 = FUN_007101f0(*(undefined4 *)(puVar7 + 0x4c));
        *(undefined1 *)(iVar8 + 0x160) = uVar2;
      }
      else {
        bVar1 = _System_LStrEqu(aoption,"SSAOEnable");
        if (bVar1) {
          uVar2 = FUN_0040cb04(avalue,1);
          puVar7 = GetDMScriptRoot();
          iVar8 = FUN_007101f0(*(undefined4 *)(puVar7 + 0x4c));
          *(undefined1 *)(iVar8 + 0x161) = uVar2;
        }
        else {
          bVar1 = _System_LStrEqu(aoption,"FXAAEnable");
          if (bVar1) {
            uVar2 = FUN_0040cb04(avalue,1);
            puVar7 = GetDMScriptRoot();
            iVar8 = FUN_007101f0(*(undefined4 *)(puVar7 + 0x4c));
            *(undefined1 *)(iVar8 + 0x162) = uVar2;
          }
          else {
            bVar1 = _System_LStrEqu(aoption,"AntiAliasing");
            if (bVar1) {
              puVar7 = GetDMScriptRoot();
              uVar10 = FUN_00717998(*(undefined4 *)(puVar7 + 0x4c));
              uVar6 = FUN_00895358(PTR_PTR_008fbbdc,5,avalue,uVar10 & 0x7f);
              puVar7 = GetDMScriptRoot();
              FUN_00717968(*(undefined4 *)(puVar7 + 0x4c),uVar6);
            }
            else {
              bVar1 = _System_LStrEqu(aoption,"VSyncMode");
              if (bVar1) {
                puVar7 = GetDMScriptRoot();
                uVar10 = FUN_0057c9ec(*(undefined4 *)(*(int *)(puVar7 + 0x4c) + 0x54));
                uVar6 = FUN_00895358(PTR_PTR_008fc400,1,avalue,uVar10 & 0x7f);
                puVar7 = GetDMScriptRoot();
                FUN_0057c9f4(*(undefined4 *)(*(int *)(puVar7 + 0x4c) + 0x54),uVar6);
              }
              else {
                bVar1 = _System_LStrEqu(aoption,"WaterReflection");
                if (bVar1) {
                  puVar7 = GetDMScriptRoot();
                  uVar6 = FUN_00895358(PTR_PTR_008fbdec,3,avalue,
                                       *(undefined1 *)
                                        (*(int *)(*(int *)(*(int *)(puVar7 + 0x4c) + 0x5c) + 0x28) +
                                        4));
                  puVar7 = GetDMScriptRoot();
                  FUN_00851d04(*(undefined4 *)(*(int *)(*(int *)(puVar7 + 0x4c) + 0x5c) + 0x28),
                               uVar6);
                  puVar7 = GetDMScriptRoot();
                  iVar8 = FUN_007101f0(*(undefined4 *)(puVar7 + 0x4c));
                  *(undefined1 *)(*(int *)(*(int *)(iVar8 + 0xb4) + 0xcc) + 0x169) = 1;
                }
                else {
                  bVar1 = _System_LStrEqu(aoption,"TextureFilteringQuality");
                  if (bVar1) {
                    puVar7 = GetDMScriptRoot();
                    uVar10 = FUN_0057d3a0(*(undefined4 *)(*(int *)(puVar7 + 0x4c) + 0x54));
                    cVar3 = FUN_00895358(PTR_PTR_008fc2a4,5,avalue,uVar10 & 0x7f);
                    puVar7 = GetDMScriptRoot();
                    cVar4 = FUN_0057d3a0(*(undefined4 *)(*(int *)(puVar7 + 0x4c) + 0x54));
                    if (cVar4 != cVar3) {
                      puVar7 = GetDMScriptRoot();
                      FUN_0057d328(*(undefined4 *)(*(int *)(puVar7 + 0x4c) + 0x54),cVar3);
                      puVar7 = GetDMScriptRoot();
                      FUN_00754088(*(undefined4 *)(*(int *)(puVar7 + 0x4c) + 0x50),1);
                    }
                  }
                  else {
                    bVar1 = _System_LStrEqu(aoption,"DDSDetailLevel");
                    if (bVar1) {
                      uVar2 = FUN_0088d8f0();
                      cVar3 = FUN_0040c9b4(avalue,uVar2);
                      cVar4 = FUN_0088d8f0();
                      if (cVar4 != cVar3) {
                        FUN_0088d8e8(cVar3);
                        puVar7 = GetDMScriptRoot();
                        FUN_00754088(*(undefined4 *)(*(int *)(puVar7 + 0x4c) + 0x50),1);
                      }
                    }
                    else {
                      bVar1 = _System_LStrEqu(aoption,"ShadowMapEnabled");
                      if (bVar1) {
                        uVar6 = FUN_0040cb04(avalue,1);
                        puVar7 = GetDMScriptRoot();
                        uVar9 = FUN_007101f0(*(undefined4 *)(puVar7 + 0x4c));
                        FUN_005dc58c(uVar9,uVar6);
                      }
                      else {
                        bVar1 = _System_LStrEqu(aoption,"ShadowMap");
                        if (bVar1) {
                          uVar6 = FUN_0040c9b4(avalue,0x400);
                          puVar7 = GetDMScriptRoot();
                          iVar8 = FUN_007101f0(*(undefined4 *)(puVar7 + 0x4c));
                          FUN_0081c438(*(undefined4 *)(iVar8 + 0xc4),uVar6);
                          uVar6 = FUN_0040c9b4(avalue,0x400);
                          puVar7 = GetDMScriptRoot();
                          iVar8 = FUN_007101f0(*(undefined4 *)(puVar7 + 0x4c));
                          FUN_0081c4a8(*(undefined4 *)(iVar8 + 0xc4),uVar6);
                        }
                        else {
                          bVar1 = _System_LStrEqu(aoption,"HorizonRenderEnabled");
                          if (bVar1) {
                            uVar2 = FUN_0040cb04(avalue,1);
                            puVar7 = GetDMScriptRoot();
                            iVar8 = FUN_007101f0(*(undefined4 *)(puVar7 + 0x4c));
                            *(undefined1 *)(*(int *)(iVar8 + 0x144) + 0x104) = uVar2;
                            puVar7 = GetDMScriptRoot();
                            iVar8 = FUN_007101f0(*(undefined4 *)(puVar7 + 0x4c));
                            if (*(char *)(*(int *)(iVar8 + 0x144) + 0x104) != '\0') {
                              puVar7 = GetDMScriptRoot();
                              iVar8 = FUN_007101f0(*(undefined4 *)(puVar7 + 0x4c));
                              FUN_00778268(*(undefined4 *)(iVar8 + 0x144));
                            }
                          }
                          else {
                            bVar1 = _System_LStrEqu(aoption,"TerrainBordersEnabled");
                            if (bVar1) {
                              uVar6 = FUN_0040cb04(avalue,1);
                              puVar7 = GetDMScriptRoot();
                              iVar8 = FUN_007101f0(*(undefined4 *)(puVar7 + 0x4c));
                              FUN_007790e4(*(undefined4 *)(iVar8 + 0x150),uVar6);
                            }
                            else {
                              bVar1 = _System_LStrEqu(aoption,"TerrainBordersVisible");
                              if (bVar1) {
                                uVar6 = FUN_0040cb04(avalue,1);
                                puVar7 = GetDMScriptRoot();
                                iVar8 = FUN_007101f0(*(undefined4 *)(puVar7 + 0x4c));
                                (**(code **)(**(int **)(iVar8 + 0x150) + 0x38))
                                          (*(int **)(iVar8 + 0x150),uVar6);
                              }
                              else {
                                bVar1 = _System_LStrEqu(aoption,"PFX");
                                if (bVar1) {
                                  uVar2 = FUN_0040cb04(avalue,1);
                                  puVar7 = GetDMScriptRoot();
                                  *(undefined1 *)
                                   (*(int *)(*(int *)(*(int *)(puVar7 + 0x4c) + 0x50) + 0x88) + 0x18
                                   ) = uVar2;
                                }
                                else {
                                  bVar1 = _System_LStrEqu(aoption,"CoverEnabled");
                                  if (bVar1) {
                                    uVar2 = FUN_0040cb04(avalue,1);
                                    puVar7 = GetDMScriptRoot();
                                    iVar8 = FUN_007101f0(*(undefined4 *)(puVar7 + 0x4c));
                                    *(undefined1 *)(*(int *)(*(int *)(iVar8 + 0xb4) + 0xcc) + 0x180)
                                         = uVar2;
                                  }
                                  else {
                                    bVar1 = _System_LStrEqu(aoption,"CoverPPLEnabled");
                                    if (bVar1) {
                                      uVar2 = FUN_0040cb04(avalue,1);
                                      puVar7 = GetDMScriptRoot();
                                      iVar8 = FUN_007101f0(*(undefined4 *)(puVar7 + 0x4c));
                                      *(undefined1 *)
                                       (*(int *)(*(int *)(iVar8 + 0xb4) + 0xcc) + 0x181) = uVar2;
                                    }
                                    else {
                                      bVar1 = _System_LStrEqu(aoption,"SelfShadowingTerrain");
                                      if (bVar1) {
                                        uVar2 = FUN_0040cb04(avalue,0);
                                        puVar7 = GetDMScriptRoot();
                                        iVar8 = FUN_007101f0(*(undefined4 *)(puVar7 + 0x4c));
                                        *(undefined1 *)
                                         (*(int *)(*(int *)(iVar8 + 0xb4) + 0xcc) + 0x184) = uVar2;
                                      }
                                      else {
                                        bVar1 = _System_LStrEqu(aoption,"svgMusic");
                                        if (bVar1) {
                                          puVar7 = GetDMScriptRoot();
                                          iVar8 = FUN_008351cc(*(undefined4 *)
                                                                (*(int *)(puVar7 + 0x4c) + 0x88));
                                          if (iVar8 != 0) {
                                            FUN_0089a5d4(avalue);
                                            puVar7 = GetDMScriptRoot();
                                            FUN_008351cc(*(undefined4 *)
                                                          (*(int *)(puVar7 + 0x4c) + 0x88));
                                            FUN_005157e4();
                                          }
                                        }
                                        else {
                                          bVar1 = _System_LStrEqu(aoption,"svgAmbient");
                                          if (bVar1) {
                                            puVar7 = GetDMScriptRoot();
                                            iVar8 = FUN_008351cc(*(undefined4 *)
                                                                  (*(int *)(puVar7 + 0x4c) + 0x88));
                                            if (iVar8 != 0) {
                                              FUN_0089a5d4(avalue);
                                              puVar7 = GetDMScriptRoot();
                                              FUN_008351cc(*(undefined4 *)
                                                            (*(int *)(puVar7 + 0x4c) + 0x88));
                                              FUN_005157a0();
                                            }
                                          }
                                          else {
                                            bVar1 = _System_LStrEqu(aoption,"svgSFX");
                                            if (bVar1) {
                                              puVar7 = GetDMScriptRoot();
                                              iVar8 = FUN_008351cc(*(undefined4 *)
                                                                    (*(int *)(puVar7 + 0x4c) + 0x88)
                                                                  );
                                              if (iVar8 != 0) {
                                                FUN_0089a5d4(avalue);
                                                puVar7 = GetDMScriptRoot();
                                                FUN_008351cc(*(undefined4 *)
                                                              (*(int *)(puVar7 + 0x4c) + 0x88));
                                                FUN_00515828();
                                              }
                                            }
                                            else {
                                              bVar1 = _System_LStrEqu(aoption,"svgVoice");
                                              if (bVar1) {
                                                puVar7 = GetDMScriptRoot();
                                                iVar8 = FUN_008351cc(*(undefined4 *)
                                                                      (*(int *)(puVar7 + 0x4c) +
                                                                      0x88));
                                                if (iVar8 != 0) {
                                                  FUN_0089a5d4(avalue);
                                                  puVar7 = GetDMScriptRoot();
                                                  FUN_008351cc(*(undefined4 *)
                                                                (*(int *)(puVar7 + 0x4c) + 0x88));
                                                  FUN_0051586c();
                                                }
                                              }
                                              else {
                                                bVar1 = _System_LStrEqu(aoption,"svgInterface");
                                                if (bVar1) {
                                                  puVar7 = GetDMScriptRoot();
                                                  iVar8 = FUN_008351cc(*(undefined4 *)
                                                                        (*(int *)(puVar7 + 0x4c) +
                                                                        0x88));
                                                  if (iVar8 != 0) {
                                                    FUN_0089a5d4(avalue);
                                                    puVar7 = GetDMScriptRoot();
                                                    FUN_008351cc(*(undefined4 *)
                                                                  (*(int *)(puVar7 + 0x4c) + 0x88));
                                                    FUN_0051572c();
                                                  }
                                                }
                                                else {
                                                  bVar1 = _System_LStrEqu(aoption,"Sound.Master");
                                                  if (bVar1) {
                                                    puVar7 = GetDMScriptRoot();
                                                    iVar8 = FUN_008351cc(*(undefined4 *)
                                                                          (*(int *)(puVar7 + 0x4c) +
                                                                          0x88));
                                                    if (iVar8 != 0) {
                                                      FUN_0089a5d4(avalue);
                                                      puVar7 = GetDMScriptRoot();
                                                      FUN_008351cc(*(undefined4 *)
                                                                    (*(int *)(puVar7 + 0x4c) + 0x88)
                                                                  );
                                                      FUN_00515cb4();
                                                    }
                                                  }
                                                  else {
                                                    bVar1 = _System_LStrEqu(aoption,"qual.tiles");
                                                    if (bVar1) {
                                                      puVar7 = GetDMScriptRoot();
                                                      bVar5 = _System_LStrEqu(*(char **)(*(int *)(*(
                                                  int *)(puVar7 + 0x4c) + 0x50) + 0x24),avalue);
                                                  bVar5 = !bVar5;
                                                  puVar7 = GetDMScriptRoot();
                                                  FUN_0074da28(*(undefined4 *)
                                                                (*(int *)(puVar7 + 0x4c) + 0x50),
                                                               avalue);
                                                  }
                                                  else {
                                                    bVar1 = _System_LStrEqu(aoption,"qual.declas");
                                                    if (bVar1) {
                                                      puVar7 = GetDMScriptRoot();
                                                      bVar5 = _System_LStrEqu(*(char **)(*(int *)(*(
                                                  int *)(puVar7 + 0x4c) + 0x50) + 100),avalue);
                                                  bVar5 = !bVar5;
                                                  puVar7 = GetDMScriptRoot();
                                                  FUN_0074d828(*(undefined4 *)
                                                                (*(int *)(puVar7 + 0x4c) + 0x50),
                                                               avalue);
                                                  }
                                                  else {
                                                    bVar1 = _System_LStrEqu(aoption,"qual.materials"
                                                                           );
                                                    if (bVar1) {
                                                      puVar7 = GetDMScriptRoot();
                                                      bVar5 = _System_LStrEqu(*(char **)(*(int *)(*(
                                                  int *)(puVar7 + 0x4c) + 0x50) + 0x9c),avalue);
                                                  bVar5 = !bVar5;
                                                  puVar7 = GetDMScriptRoot();
                                                  FUN_0074d5c4(*(undefined4 *)
                                                                (*(int *)(puVar7 + 0x4c) + 0x50),
                                                               avalue);
                                                  }
                                                  else {
                                                    bVar1 = _System_LStrEqu(aoption,"qual.geometry")
                                                    ;
                                                    if (bVar1) {
                                                      puVar7 = GetDMScriptRoot();
                                                      bVar5 = _System_LStrEqu(*(char **)(*(int *)(*(
                                                  int *)(puVar7 + 0x4c) + 0x50) + 0xa4),avalue);
                                                  bVar5 = !bVar5;
                                                  puVar7 = GetDMScriptRoot();
                                                  FUN_0074d634(*(undefined4 *)
                                                                (*(int *)(puVar7 + 0x4c) + 0x50),
                                                               avalue);
                                                  }
                                                  else {
                                                    bVar1 = _System_LStrEqu(aoption,"qual.grass");
                                                    if (bVar1) {
                                                      puVar7 = GetDMScriptRoot();
                                                      bVar5 = _System_LStrEqu(*(char **)(*(int *)(*(
                                                  int *)(puVar7 + 0x4c) + 0x50) + 0x3c),avalue);
                                                  bVar5 = !bVar5;
                                                  puVar7 = GetDMScriptRoot();
                                                  FUN_0074dcc4(*(undefined4 *)
                                                                (*(int *)(puVar7 + 0x4c) + 0x50),
                                                               avalue);
                                                  }
                                                  else {
                                                    bVar1 = _System_LStrEqu(aoption,
                                                  "UseMultithreadedMode");
                                                  if (bVar1) {
                                                    uVar6 = FUN_0040cb04(avalue,1);
                                                    puVar7 = GetDMScriptRoot();
                                                    FUN_00717ab0(*(undefined4 *)(puVar7 + 0x4c),
                                                                 uVar6);
                                                  }
                                                  }
                                                  }
                                                  }
                                                  }
                                                  }
                                                  }
                                                }
                                              }
                                            }
                                          }
                                        }
                                      }
                                    }
                                  }
                                }
                              }
                            }
                          }
                        }
                      }
                    }
                  }
                }
              }
            }
          }
        }
      }
    }
  }
  return bVar5;
}


