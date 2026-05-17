// =============================================================== //
// Bucket: project
// Functions: 17
// =============================================================== //
//
// Table of contents:
//   GetProjectMode                                               @ 006aa3ec  body=52, callers=0
//   GetProjectModeInt                                            @ 006aa420  body=27, callers=0
//   GetProjectOptionAsBoolean                                    @ 006ace14  body=67, callers=0
//   GetProjectOptionAsFloat                                      @ 006ace68  body=84, callers=0
//   GetProjectOptionAsInteger                                    @ 006acdc0  body=68, callers=0
//   GetProjectOptionAsString                                     @ 006ada80  body=1790, callers=3
//   ProjectLoadDecalMaterial                                     @ 006aca88  body=43, callers=0
//   ProjectLoadLodActor                                          @ 006ac924  body=43, callers=0
//   ProjectLoadLodActorsAndMaterials                             @ 006ac950  body=295, callers=0
//   ProjectLoadPFXMaterial                                       @ 006acab4  body=128, callers=0
//   ProjectSaveOptions                                           @ 006ae450  body=14, callers=0
//   SetProjectMode                                               @ 006aa43c  body=203, callers=0
//   SetProjectModeInt                                            @ 006aa528  body=161, callers=0
//   SetProjectOptionAsBoolean                                    @ 006acd0c  body=70, callers=0
//   SetProjectOptionAsFloat                                      @ 006acd64  body=75, callers=0
//   SetProjectOptionAsInteger                                    @ 006accb8  body=68, callers=0
//   SetProjectOptionAsString                                     @ 006acecc  body=2275, callers=3
//
// =============================================================== //

// ====================================================================== //
// addr:      006aa3ec
// name:      GetProjectMode
// signature: DWS-native: function GetProjectMode(): String
// body_size: 52
// callers (0): (none)
// callees (2): FUN_00789b54, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetProjectMode(): String */

char * __stdcall GetProjectMode(void)

{
  int iVar1;
  char *pcVar2;
  undefined4 in_stack_00000004;
  
  iVar1 = GetDMScriptRoot();
  if (*(int *)(iVar1 + 0x4c) == 0) {
    pcVar2 = (char *)FUN_00789b54(0,in_stack_00000004);
  }
  else {
    iVar1 = GetDMScriptRoot();
    pcVar2 = (char *)FUN_00789b54(CONCAT31((int3)((uint)*(int *)(iVar1 + 0x4c) >> 8),
                                           *(undefined1 *)(*(int *)(iVar1 + 0x4c) + 0x74)),
                                  in_stack_00000004);
  }
  return pcVar2;
}


// ====================================================================== //
// addr:      006aa420
// name:      GetProjectModeInt
// signature: DWS-native: function GetProjectModeInt(): Integer
// body_size: 27
// callers (0): (none)
// callees (1): GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetProjectModeInt(): Integer */

int __stdcall GetProjectModeInt(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  if (*(int *)(iVar1 + 0x4c) != 0) {
    iVar1 = GetDMScriptRoot();
    return (uint)*(byte *)(*(int *)(iVar1 + 0x4c) + 0x74);
  }
  return 0;
}


// ====================================================================== //
// addr:      006ace14
// name:      GetProjectOptionAsBoolean
// signature: DWS-native: function GetProjectOptionAsBoolean(const aoption: String):Boolean
// body_size: 67
// callers (0): (none)
// callees (3): FUN_00405400, FUN_0040cb04, GetProjectOptionAsString
// ====================================================================== //


/* DWS-native: function GetProjectOptionAsBoolean(const aoption: String):Boolean */

bool __stdcall GetProjectOptionAsBoolean(char *aoption)

{
  undefined1 *puVar1;
  undefined1 uVar2;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_18;
  undefined1 *puStack_14;
  undefined1 *puStack_10;
  undefined4 local_8;
  
  puStack_10 = &stack0xfffffffc;
  local_8 = 0;
  puStack_14 = &LAB_006ace57;
  uStack_18 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_18;
  GetProjectOptionAsString((char *)&local_8);
  FUN_0040cb04(local_8,0);
  puVar1 = puStack_10;
  *in_FS_OFFSET = uStack_18;
  puStack_10 = &LAB_006ace5e;
  puStack_14 = (undefined1 *)0x6ace56;
  uVar2 = FUN_00405400(&local_8,uStack_18,puVar1);
  return (bool)uVar2;
}


// ====================================================================== //
// addr:      006ace68
// name:      GetProjectOptionAsFloat
// signature: DWS-native: function GetProjectOptionAsFloat(const aoption: String):Float
// body_size: 84
// callers (0): (none)
// callees (3): FUN_00405400, FUN_0089a5d4, GetProjectOptionAsString
// ====================================================================== //


/* DWS-native: function GetProjectOptionAsFloat(const aoption: String):Float */

float __stdcall GetProjectOptionAsFloat(char *aoption)

{
  undefined1 *puVar1;
  float fVar2;
  undefined4 *in_FS_OFFSET;
  float10 in_ST0;
  undefined4 uStack_18;
  undefined1 *puStack_14;
  undefined1 *puStack_10;
  undefined4 local_c;
  float local_8;
  
  puStack_10 = &stack0xfffffffc;
  local_c = 0;
  puStack_14 = &LAB_006acebc;
  uStack_18 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_18;
  GetProjectOptionAsString((char *)&local_c);
  FUN_0089a5d4(local_c);
  puVar1 = puStack_10;
  local_8 = (float)in_ST0;
  *in_FS_OFFSET = uStack_18;
  puStack_10 = &LAB_006acec3;
  puStack_14 = (undefined1 *)0x6acebb;
  fVar2 = (float)FUN_00405400(&local_c,uStack_18,puVar1);
  return fVar2;
}


// ====================================================================== //
// addr:      006acdc0
// name:      GetProjectOptionAsInteger
// signature: DWS-native: function GetProjectOptionAsInteger(const aoption: String):Integer
// body_size: 68
// callers (0): (none)
// callees (3): FUN_00405400, FUN_0040c9b4, GetProjectOptionAsString
// ====================================================================== //


/* DWS-native: function GetProjectOptionAsInteger(const aoption: String):Integer */

int __stdcall GetProjectOptionAsInteger(char *aoption)

{
  undefined1 *puVar1;
  int iVar2;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_18;
  undefined1 *puStack_14;
  undefined1 *puStack_10;
  undefined4 local_8;
  
  puStack_10 = &stack0xfffffffc;
  local_8 = 0;
  puStack_14 = &LAB_006ace04;
  uStack_18 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_18;
  GetProjectOptionAsString((char *)&local_8);
  FUN_0040c9b4(local_8,0xffffffff);
  puVar1 = puStack_10;
  *in_FS_OFFSET = uStack_18;
  puStack_10 = &LAB_006ace0b;
  puStack_14 = (undefined1 *)0x6ace03;
  iVar2 = FUN_00405400(&local_8,uStack_18,puVar1);
  return iVar2;
}


// ====================================================================== //
// addr:      006ada80
// name:      GetProjectOptionAsString
// signature: DWS-native: function GetProjectOptionAsString(const aoption: String):String
// body_size: 1790
// callers (3): GetProjectOptionAsBoolean, GetProjectOptionAsFloat, GetProjectOptionAsInteger
// callees (20): FUN_00405400, FUN_00405454, FUN_0040be30, FUN_0040c758, FUN_0040cbfc, FUN_00515720, FUN_00515770, FUN_0051577c, ... +12 more
// ====================================================================== //


/* DWS-native: function GetProjectOptionAsString(const aoption: String):String */

char * __stdcall GetProjectOptionAsString(char *aoption)

{
  char cVar1;
  int iVar2;
  char *pcVar3;
  uint uVar4;
  undefined4 in_stack_00000008;
  
  FUN_00405400(aoption);
  cVar1 = FUN_0040be30(in_stack_00000008,"ShaderType");
  if (cVar1 == '\0') {
    cVar1 = FUN_0040be30(in_stack_00000008,"HorizonRenderEnabled");
    if (cVar1 == '\0') {
      cVar1 = FUN_0040be30(in_stack_00000008,"TerrainBordersEnabled");
      if (cVar1 == '\0') {
        cVar1 = FUN_0040be30(in_stack_00000008,"TerrainBordersVisible");
        if (cVar1 == '\0') {
          cVar1 = FUN_0040be30(in_stack_00000008,"HDRType");
          if (cVar1 == '\0') {
            cVar1 = FUN_0040be30(in_stack_00000008,"DOFEnable");
            if (cVar1 == '\0') {
              cVar1 = FUN_0040be30(in_stack_00000008,"SSAOEnable");
              if (cVar1 == '\0') {
                cVar1 = FUN_0040be30(in_stack_00000008,"FXAAEnable");
                if (cVar1 == '\0') {
                  cVar1 = FUN_0040be30(in_stack_00000008,"AntiAliasing");
                  if (cVar1 == '\0') {
                    cVar1 = FUN_0040be30(in_stack_00000008,"VSyncMode");
                    if (cVar1 == '\0') {
                      cVar1 = FUN_0040be30(in_stack_00000008,"WaterReflection");
                      if (cVar1 == '\0') {
                        cVar1 = FUN_0040be30(in_stack_00000008,"TextureFilteringQuality");
                        if (cVar1 == '\0') {
                          cVar1 = FUN_0040be30(in_stack_00000008,"DDSDetailLevel");
                          if (cVar1 == '\0') {
                            cVar1 = FUN_0040be30(in_stack_00000008,"ShadowMapEnabled");
                            if (cVar1 == '\0') {
                              cVar1 = FUN_0040be30(in_stack_00000008,"ShadowMap");
                              if (cVar1 == '\0') {
                                cVar1 = FUN_0040be30(in_stack_00000008,&DAT_006ae2f4);
                                if (cVar1 == '\0') {
                                  cVar1 = FUN_0040be30(in_stack_00000008,"CoverEnabled");
                                  if (cVar1 == '\0') {
                                    cVar1 = FUN_0040be30(in_stack_00000008,"CoverPPLEnabled");
                                    if (cVar1 == '\0') {
                                      cVar1 = FUN_0040be30(in_stack_00000008,"SelfShadowingTerrain")
                                      ;
                                      if (cVar1 == '\0') {
                                        cVar1 = FUN_0040be30(in_stack_00000008,"svgMusic");
                                        if (cVar1 == '\0') {
                                          cVar1 = FUN_0040be30(in_stack_00000008,"svgAmbient");
                                          if (cVar1 == '\0') {
                                            cVar1 = FUN_0040be30(in_stack_00000008,"svgSFX");
                                            if (cVar1 == '\0') {
                                              cVar1 = FUN_0040be30(in_stack_00000008,"svgVoice");
                                              if (cVar1 == '\0') {
                                                cVar1 = FUN_0040be30(in_stack_00000008,
                                                                     "svgInterface");
                                                if (cVar1 == '\0') {
                                                  cVar1 = FUN_0040be30(in_stack_00000008,
                                                                       "Sound.Master");
                                                  if (cVar1 == '\0') {
                                                    cVar1 = FUN_0040be30(in_stack_00000008,
                                                                         "qual.tiles");
                                                    if (cVar1 == '\0') {
                                                      cVar1 = FUN_0040be30(in_stack_00000008,
                                                                           "qual.declas");
                                                      if (cVar1 == '\0') {
                                                        cVar1 = FUN_0040be30(in_stack_00000008,
                                                                             "qual.materials");
                                                        if (cVar1 == '\0') {
                                                          cVar1 = FUN_0040be30(in_stack_00000008,
                                                                               "qual.geometry");
                                                          if (cVar1 == '\0') {
                                                            cVar1 = FUN_0040be30(in_stack_00000008,
                                                                                 "qual.grass");
                                                            if (cVar1 == '\0') {
                                                              pcVar3 = (char *)FUN_0040be30(
                                                  in_stack_00000008,"UseMultithreadedMode");
                                                  if ((char)pcVar3 != '\0') {
                                                    iVar2 = GetDMScriptRoot();
                                                    pcVar3 = (char *)FUN_0040cbfc(CONCAT31((int3)((
                                                  uint)*(int *)(iVar2 + 0x4c) >> 8),
                                                  *(undefined1 *)(*(int *)(iVar2 + 0x4c) + 0x1d1)),0
                                                  ,aoption);
                                                  }
                                                  }
                                                  else {
                                                    iVar2 = GetDMScriptRoot();
                                                    pcVar3 = (char *)FUN_00405454(aoption,*(
                                                  undefined4 *)
                                                  (*(int *)(*(int *)(iVar2 + 0x4c) + 0x50) + 0x3c));
                                                  }
                                                  }
                                                  else {
                                                    iVar2 = GetDMScriptRoot();
                                                    pcVar3 = (char *)FUN_00405454(aoption,*(
                                                  undefined4 *)
                                                  (*(int *)(*(int *)(iVar2 + 0x4c) + 0x50) + 0xa4));
                                                  }
                                                  }
                                                  else {
                                                    iVar2 = GetDMScriptRoot();
                                                    pcVar3 = (char *)FUN_00405454(aoption,*(
                                                  undefined4 *)
                                                  (*(int *)(*(int *)(iVar2 + 0x4c) + 0x50) + 0x9c));
                                                  }
                                                  }
                                                  else {
                                                    iVar2 = GetDMScriptRoot();
                                                    pcVar3 = (char *)FUN_00405454(aoption,*(
                                                  undefined4 *)
                                                  (*(int *)(*(int *)(iVar2 + 0x4c) + 0x50) + 100));
                                                  }
                                                  }
                                                  else {
                                                    iVar2 = GetDMScriptRoot();
                                                    pcVar3 = (char *)FUN_00405454(aoption,*(
                                                  undefined4 *)
                                                  (*(int *)(*(int *)(iVar2 + 0x4c) + 0x50) + 0x24));
                                                  }
                                                  }
                                                  else {
                                                    iVar2 = GetDMScriptRoot();
                                                    iVar2 = FUN_008351cc(*(undefined4 *)
                                                                          (*(int *)(iVar2 + 0x4c) +
                                                                          0x88));
                                                    pcVar3 = (char *)0x0;
                                                    if (iVar2 != 0) {
                                                      iVar2 = GetDMScriptRoot();
                                                      FUN_008351cc(*(undefined4 *)
                                                                    (*(int *)(iVar2 + 0x4c) + 0x88))
                                                      ;
                                                      pcVar3 = (char *)FUN_0089a60c(aoption);
                                                    }
                                                  }
                                                }
                                                else {
                                                  iVar2 = GetDMScriptRoot();
                                                  iVar2 = FUN_008351cc(*(undefined4 *)
                                                                        (*(int *)(iVar2 + 0x4c) +
                                                                        0x88));
                                                  pcVar3 = (char *)0x0;
                                                  if (iVar2 != 0) {
                                                    iVar2 = GetDMScriptRoot();
                                                    FUN_008351cc(*(undefined4 *)
                                                                  (*(int *)(iVar2 + 0x4c) + 0x88));
                                                    FUN_00515720();
                                                    pcVar3 = (char *)FUN_0089a60c(aoption);
                                                  }
                                                }
                                              }
                                              else {
                                                iVar2 = GetDMScriptRoot();
                                                iVar2 = FUN_008351cc(*(undefined4 *)
                                                                      (*(int *)(iVar2 + 0x4c) + 0x88
                                                                      ));
                                                pcVar3 = (char *)0x0;
                                                if (iVar2 != 0) {
                                                  iVar2 = GetDMScriptRoot();
                                                  FUN_008351cc(*(undefined4 *)
                                                                (*(int *)(iVar2 + 0x4c) + 0x88));
                                                  FUN_00515794();
                                                  pcVar3 = (char *)FUN_0089a60c(aoption);
                                                }
                                              }
                                            }
                                            else {
                                              iVar2 = GetDMScriptRoot();
                                              iVar2 = FUN_008351cc(*(undefined4 *)
                                                                    (*(int *)(iVar2 + 0x4c) + 0x88))
                                              ;
                                              pcVar3 = (char *)0x0;
                                              if (iVar2 != 0) {
                                                iVar2 = GetDMScriptRoot();
                                                FUN_008351cc(*(undefined4 *)
                                                              (*(int *)(iVar2 + 0x4c) + 0x88));
                                                FUN_00515788();
                                                pcVar3 = (char *)FUN_0089a60c(aoption);
                                              }
                                            }
                                          }
                                          else {
                                            iVar2 = GetDMScriptRoot();
                                            iVar2 = FUN_008351cc(*(undefined4 *)
                                                                  (*(int *)(iVar2 + 0x4c) + 0x88));
                                            pcVar3 = (char *)0x0;
                                            if (iVar2 != 0) {
                                              iVar2 = GetDMScriptRoot();
                                              FUN_008351cc(*(undefined4 *)
                                                            (*(int *)(iVar2 + 0x4c) + 0x88));
                                              FUN_00515770();
                                              pcVar3 = (char *)FUN_0089a60c(aoption);
                                            }
                                          }
                                        }
                                        else {
                                          iVar2 = GetDMScriptRoot();
                                          iVar2 = FUN_008351cc(*(undefined4 *)
                                                                (*(int *)(iVar2 + 0x4c) + 0x88));
                                          pcVar3 = (char *)0x0;
                                          if (iVar2 != 0) {
                                            iVar2 = GetDMScriptRoot();
                                            FUN_008351cc(*(undefined4 *)
                                                          (*(int *)(iVar2 + 0x4c) + 0x88));
                                            FUN_0051577c();
                                            pcVar3 = (char *)FUN_0089a60c(aoption);
                                          }
                                        }
                                      }
                                      else {
                                        iVar2 = GetDMScriptRoot();
                                        iVar2 = FUN_007101f0(*(undefined4 *)(iVar2 + 0x4c));
                                        iVar2 = *(int *)(*(int *)(iVar2 + 0xb4) + 0xcc);
                                        pcVar3 = (char *)FUN_0040cbfc(CONCAT31((int3)((uint)iVar2 >>
                                                                                     8),*(undefined1
                                                                                          *)(iVar2 +
                                                                                            0x184)),
                                                                      0,aoption);
                                      }
                                    }
                                    else {
                                      iVar2 = GetDMScriptRoot();
                                      iVar2 = FUN_007101f0(*(undefined4 *)(iVar2 + 0x4c));
                                      iVar2 = *(int *)(*(int *)(iVar2 + 0xb4) + 0xcc);
                                      pcVar3 = (char *)FUN_0040cbfc(CONCAT31((int3)((uint)iVar2 >> 8
                                                                                   ),*(undefined1 *)
                                                                                      (iVar2 + 0x181
                                                                                      )),0,aoption);
                                    }
                                  }
                                  else {
                                    iVar2 = GetDMScriptRoot();
                                    iVar2 = FUN_007101f0(*(undefined4 *)(iVar2 + 0x4c));
                                    iVar2 = *(int *)(*(int *)(iVar2 + 0xb4) + 0xcc);
                                    pcVar3 = (char *)FUN_0040cbfc(CONCAT31((int3)((uint)iVar2 >> 8),
                                                                           *(undefined1 *)
                                                                            (iVar2 + 0x180)),0,
                                                                  aoption);
                                  }
                                }
                                else {
                                  iVar2 = GetDMScriptRoot();
                                  iVar2 = *(int *)(*(int *)(*(int *)(iVar2 + 0x4c) + 0x50) + 0x88);
                                  pcVar3 = (char *)FUN_0040cbfc(CONCAT31((int3)((uint)iVar2 >> 8),
                                                                         *(undefined1 *)
                                                                          (iVar2 + 0x18)),0,aoption)
                                  ;
                                }
                              }
                              else {
                                iVar2 = GetDMScriptRoot();
                                iVar2 = FUN_007101f0(*(undefined4 *)(iVar2 + 0x4c));
                                pcVar3 = (char *)FUN_0040c758(*(undefined4 *)
                                                               (*(int *)(iVar2 + 0xc4) + 0xb4),
                                                              aoption);
                              }
                            }
                            else {
                              iVar2 = GetDMScriptRoot();
                              iVar2 = FUN_007101f0(*(undefined4 *)(iVar2 + 0x4c));
                              pcVar3 = (char *)FUN_0040cbfc(*(undefined1 *)(iVar2 + 0xd3),0,aoption)
                              ;
                            }
                          }
                          else {
                            uVar4 = FUN_0088d8f0();
                            pcVar3 = (char *)FUN_0040c758(uVar4 & 0x7f,aoption);
                          }
                        }
                        else {
                          iVar2 = GetDMScriptRoot();
                          uVar4 = FUN_0057d3a0(*(undefined4 *)(*(int *)(iVar2 + 0x4c) + 0x54));
                          pcVar3 = (char *)FUN_00405454(aoption,*(undefined4 *)
                                                                 (PTR_PTR_008fc2a4 +
                                                                 (uVar4 & 0x7f) * 4));
                        }
                      }
                      else {
                        iVar2 = GetDMScriptRoot();
                        pcVar3 = (char *)FUN_00405454(aoption,*(undefined4 *)
                                                               (PTR_PTR_008fbdec +
                                                               (uint)*(byte *)(*(int *)(*(int *)(*(
                                                  int *)(iVar2 + 0x4c) + 0x5c) + 0x28) + 4) * 4));
                      }
                    }
                    else {
                      iVar2 = GetDMScriptRoot();
                      uVar4 = FUN_0057c9ec(*(undefined4 *)(*(int *)(iVar2 + 0x4c) + 0x54));
                      pcVar3 = (char *)FUN_00405454(aoption,*(undefined4 *)
                                                             (PTR_PTR_008fc400 + (uVar4 & 0x7f) * 4)
                                                   );
                    }
                  }
                  else {
                    iVar2 = GetDMScriptRoot();
                    uVar4 = FUN_00717998(*(undefined4 *)(iVar2 + 0x4c));
                    pcVar3 = (char *)FUN_00405454(aoption,*(undefined4 *)
                                                           (PTR_PTR_008fbbdc + (uVar4 & 0x7f) * 4));
                  }
                }
                else {
                  iVar2 = GetDMScriptRoot();
                  iVar2 = FUN_007101f0(*(undefined4 *)(iVar2 + 0x4c));
                  pcVar3 = (char *)FUN_0040cbfc(*(undefined1 *)(iVar2 + 0x162),0,aoption);
                }
              }
              else {
                iVar2 = GetDMScriptRoot();
                iVar2 = FUN_007101f0(*(undefined4 *)(iVar2 + 0x4c));
                pcVar3 = (char *)FUN_0040cbfc(*(undefined1 *)(iVar2 + 0x161),0,aoption);
              }
            }
            else {
              iVar2 = GetDMScriptRoot();
              iVar2 = FUN_007101f0(*(undefined4 *)(iVar2 + 0x4c));
              pcVar3 = (char *)FUN_0040cbfc(*(undefined1 *)(iVar2 + 0x160),0,aoption);
            }
          }
          else {
            iVar2 = GetDMScriptRoot();
            iVar2 = FUN_007101f0(*(undefined4 *)(iVar2 + 0x4c));
            pcVar3 = (char *)FUN_005da9dc(*(undefined1 *)(iVar2 + 0x14d),aoption);
          }
        }
        else {
          iVar2 = GetDMScriptRoot();
          iVar2 = FUN_007101f0(*(undefined4 *)(iVar2 + 0x4c));
          pcVar3 = (char *)FUN_0040cbfc(CONCAT31((int3)((uint)*(int *)(iVar2 + 0x150) >> 8),
                                                 *(undefined1 *)(*(int *)(iVar2 + 0x150) + 100)),0,
                                        aoption);
        }
      }
      else {
        iVar2 = GetDMScriptRoot();
        iVar2 = FUN_007101f0(*(undefined4 *)(iVar2 + 0x4c));
        pcVar3 = (char *)FUN_0040cbfc(CONCAT31((int3)((uint)*(int *)(iVar2 + 0x150) >> 8),
                                               *(undefined1 *)(*(int *)(iVar2 + 0x150) + 0x15c)),0,
                                      aoption);
      }
    }
    else {
      iVar2 = GetDMScriptRoot();
      iVar2 = FUN_007101f0(*(undefined4 *)(iVar2 + 0x4c));
      pcVar3 = (char *)FUN_0040cbfc(CONCAT31((int3)((uint)*(int *)(iVar2 + 0x144) >> 8),
                                             *(undefined1 *)(*(int *)(iVar2 + 0x144) + 0x104)),0,
                                    aoption);
    }
  }
  else {
    iVar2 = GetDMScriptRoot();
    iVar2 = FUN_007101f0(*(undefined4 *)(iVar2 + 0x4c));
    iVar2 = *(int *)(*(int *)(iVar2 + 0xc4) + 400);
    pcVar3 = (char *)FUN_00858a24(CONCAT31((int3)((uint)iVar2 >> 8),*(undefined1 *)(iVar2 + 0x80)),
                                  aoption);
  }
  return pcVar3;
}


// ====================================================================== //
// addr:      006aca88
// name:      ProjectLoadDecalMaterial
// signature: DWS-native: procedure ProjectLoadDecalMaterial(const libmat: String)
// body_size: 43
// callers (0): (none)
// callees (3): FUN_004f08f8, FUN_00870b20, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure ProjectLoadDecalMaterial(const libmat: String) */

void __stdcall ProjectLoadDecalMaterial(char *libmat)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_00870b20(*(undefined4 *)
                        (*(int *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x50) + 0x5c) + 0x1c),libmat);
  if (iVar1 != 0) {
    FUN_004f08f8(iVar1,1);
  }
  return;
}


// ====================================================================== //
// addr:      006ac924
// name:      ProjectLoadLodActor
// signature: DWS-native: procedure ProjectLoadLodActor(const lodactorname: String)
// body_size: 43
// callers (0): (none)
// callees (3): FUN_00567a88, FUN_00567e5c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure ProjectLoadLodActor(const lodactorname: String) */

void __stdcall ProjectLoadLodActor(char *lodactorname)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_00567e5c(*(undefined4 *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x50) + 0xa0),lodactorname)
  ;
  if (iVar1 != 0) {
    FUN_00567a88(iVar1,1);
  }
  return;
}


// ====================================================================== //
// addr:      006ac950
// name:      ProjectLoadLodActorsAndMaterials
// signature: DWS-native: procedure ProjectLoadLodActorsAndMaterials(const race, base: String)
// body_size: 295
// callers (0): (none)
// callees (13): FUN_00405400, FUN_004f08f8, FUN_004f20b4, FUN_00572df0, FUN_00573a00, FUN_00573a88, FUN_00573ad8, FUN_00573f58, ... +5 more
// ====================================================================== //


/* DWS-native: procedure ProjectLoadLodActorsAndMaterials(const race, base: String) */

void __stdcall ProjectLoadLodActorsAndMaterials(char *race,char *base)

{
  undefined1 *puVar1;
  int iVar2;
  undefined4 uVar3;
  int iVar4;
  int *piVar5;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_2c;
  undefined1 *puStack_28;
  undefined1 *puStack_24;
  undefined4 local_18;
  int local_14;
  int local_10;
  int local_c;
  int local_8;
  
  puStack_24 = &stack0xfffffffc;
  local_18 = 0;
  puStack_28 = &LAB_006aca77;
  uStack_2c = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_2c;
  iVar2 = GetDMScriptRoot();
  uVar3 = FUN_00710068(*(undefined4 *)(iVar2 + 0x4c));
  iVar2 = FUN_00572df0(uVar3,race);
  if (iVar2 != 0) {
    iVar2 = FUN_00573f58(*(undefined4 *)(iVar2 + 0x34),base);
    if (iVar2 != 0) {
      FUN_00573a88(iVar2,1);
      iVar4 = FUN_00573ad8(iVar2);
      if (*(int *)(iVar4 + 0x24) != 0) {
        iVar4 = FUN_00573ad8(iVar2);
        iVar4 = FUN_0083f088(*(undefined4 *)(iVar4 + 0x24));
        if (-1 < iVar4 + -1) {
          local_8 = 0;
          local_10 = iVar4;
          do {
            iVar4 = FUN_00573ad8(iVar2);
            FUN_0083f060(*(undefined4 *)(iVar4 + 0x24),local_8);
            piVar5 = (int *)FUN_0083e724();
            iVar4 = (**(code **)(*piVar5 + 0x14))();
            if (-1 < iVar4 + -1) {
              local_c = 0;
              local_14 = iVar4;
              do {
                iVar4 = FUN_00573ad8(iVar2);
                FUN_0083f060(*(undefined4 *)(iVar4 + 0x24),local_8);
                piVar5 = (int *)FUN_0083e724();
                (**(code **)(*piVar5 + 0xc))(piVar5,local_c,&local_18);
                uVar3 = local_18;
                iVar4 = FUN_00573a00(iVar2);
                iVar4 = FUN_004f20b4(*(undefined4 *)(*(int *)(iVar4 + 0xa0) + 0x38),uVar3);
                if (iVar4 != 0) {
                  FUN_004f08f8(iVar4,1);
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
  puVar1 = puStack_24;
  *in_FS_OFFSET = uStack_2c;
  puStack_24 = &LAB_006aca7e;
  puStack_28 = (undefined1 *)0x6aca76;
  FUN_00405400(&local_18,uStack_2c,puVar1);
  return;
}


// ====================================================================== //
// addr:      006acab4
// name:      ProjectLoadPFXMaterial
// signature: DWS-native: procedure ProjectLoadPFXMaterial(const libmat: String)
// body_size: 128
// callers (0): (none)
// callees (5): FUN_004f08f8, FUN_004f0be4, FUN_00870b20, FUN_008712a8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure ProjectLoadPFXMaterial(const libmat: String) */

void __stdcall ProjectLoadPFXMaterial(char *libmat)

{
  int iVar1;
  int iVar2;
  undefined4 uVar3;
  int iVar4;
  
  if (libmat == (char *)0x0) {
    iVar1 = GetDMScriptRoot();
    iVar1 = FUN_008712a8(*(undefined4 *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x50) + 0x160));
    if (-1 < iVar1 + -1) {
      iVar4 = 0;
      do {
        iVar2 = GetDMScriptRoot();
        uVar3 = FUN_004f0be4(*(undefined4 *)
                              (*(int *)(*(int *)(*(int *)(*(int *)(iVar2 + 0x4c) + 0x50) + 0x160) +
                                       0x38) + 0x34),iVar4);
        FUN_004f08f8(uVar3,1);
        iVar4 = iVar4 + 1;
        iVar1 = iVar1 + -1;
      } while (iVar1 != 0);
    }
  }
  else {
    iVar1 = GetDMScriptRoot();
    iVar1 = FUN_00870b20(*(undefined4 *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x50) + 0x160),libmat);
    if (iVar1 != 0) {
      FUN_004f08f8(iVar1,1);
    }
  }
  return;
}


// ====================================================================== //
// addr:      006ae450
// name:      ProjectSaveOptions
// signature: DWS-native: procedure ProjectSaveOptions
// body_size: 14
// callers (0): (none)
// callees (2): FUN_007110d0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure ProjectSaveOptions */

void __stdcall ProjectSaveOptions(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  FUN_007110d0(*(undefined4 *)(iVar1 + 0x4c));
  return;
}


// ====================================================================== //
// addr:      006aa43c
// name:      SetProjectMode
// signature: DWS-native: procedure SetProjectMode(const mode: String)
// body_size: 203
// callers (0): (none)
// callees (7): FUN_0040be30, FUN_007101e4, FUN_007175c0, FUN_007175d0, FUN_00740878, FUN_007907ec, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetProjectMode(const mode: String) */

void __stdcall SetProjectMode(char *mode)

{
  char cVar1;
  undefined1 uVar2;
  int iVar3;
  undefined4 uVar4;
  
  cVar1 = FUN_0040be30(mode,"pmNone");
  if (cVar1 == '\0') {
    cVar1 = FUN_0040be30(mode,"pmEdit");
    if (cVar1 == '\0') {
      cVar1 = '\x02';
    }
    else {
      cVar1 = '\x01';
    }
  }
  else {
    cVar1 = '\0';
  }
  if (cVar1 == '\x02') {
    iVar3 = GetDMScriptRoot();
    if (*(int *)(*(int *)(*(int *)(iVar3 + 0x4c) + 0x68) + 0x108) == 0) {
      iVar3 = GetDMScriptRoot();
      uVar4 = FUN_007907ec(*(undefined4 *)(*(int *)(iVar3 + 0x4c) + 0x60),0);
      iVar3 = GetDMScriptRoot();
      FUN_00740878(*(undefined4 *)(*(int *)(iVar3 + 0x4c) + 0x68),uVar4);
    }
    iVar3 = GetDMScriptRoot();
    FUN_007101e4(*(undefined4 *)(iVar3 + 0x4c),2);
  }
  else if (cVar1 == '\x01') {
    iVar3 = GetDMScriptRoot();
    uVar2 = FUN_007175c0(*(undefined4 *)(iVar3 + 0x4c));
    iVar3 = GetDMScriptRoot();
    FUN_007101e4(*(undefined4 *)(iVar3 + 0x4c),1);
    iVar3 = GetDMScriptRoot();
    FUN_007175d0(*(undefined4 *)(iVar3 + 0x4c),uVar2);
  }
  else {
    iVar3 = GetDMScriptRoot();
    FUN_007101e4(*(undefined4 *)(iVar3 + 0x4c),cVar1);
  }
  return;
}


// ====================================================================== //
// addr:      006aa528
// name:      SetProjectModeInt
// signature: DWS-native: procedure SetProjectModeInt(const mode: Integer)
// body_size: 161
// callers (0): (none)
// callees (6): FUN_007101e4, FUN_007175c0, FUN_007175d0, FUN_00740878, FUN_007907ec, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetProjectModeInt(const mode: Integer) */

void __stdcall SetProjectModeInt(int mode)

{
  undefined1 uVar1;
  int iVar2;
  undefined4 uVar3;
  uint uVar4;
  
  uVar4 = mode & 0xff;
  if ((char)mode == '\x02') {
    iVar2 = GetDMScriptRoot();
    if (*(int *)(*(int *)(*(int *)(iVar2 + 0x4c) + 0x68) + 0x108) == 0) {
      iVar2 = GetDMScriptRoot();
      uVar3 = FUN_007907ec(*(undefined4 *)(*(int *)(iVar2 + 0x4c) + 0x60),0);
      iVar2 = GetDMScriptRoot();
      FUN_00740878(*(undefined4 *)(*(int *)(iVar2 + 0x4c) + 0x68),uVar3);
    }
    iVar2 = GetDMScriptRoot();
    FUN_007101e4(*(undefined4 *)(iVar2 + 0x4c),uVar4);
  }
  else if ((char)mode == '\x01') {
    iVar2 = GetDMScriptRoot();
    uVar1 = FUN_007175c0(*(undefined4 *)(iVar2 + 0x4c));
    iVar2 = GetDMScriptRoot();
    FUN_007101e4(*(undefined4 *)(iVar2 + 0x4c),uVar4);
    iVar2 = GetDMScriptRoot();
    FUN_007175d0(*(undefined4 *)(iVar2 + 0x4c),uVar1);
  }
  else {
    iVar2 = GetDMScriptRoot();
    FUN_007101e4(*(undefined4 *)(iVar2 + 0x4c),uVar4);
  }
  return;
}


// ====================================================================== //
// addr:      006acd0c
// name:      SetProjectOptionAsBoolean
// signature: DWS-native: function SetProjectOptionAsBoolean(const aoption: String; const avalue: Boolean): Boolean
// body_size: 70
// callers (0): (none)
// callees (3): FUN_00405400, FUN_0040cbfc, SetProjectOptionAsString
// ====================================================================== //


/* DWS-native: function SetProjectOptionAsBoolean(const aoption: String; const avalue: Boolean):
   Boolean */

bool __stdcall SetProjectOptionAsBoolean(char *aoption,bool avalue)

{
  undefined1 *puVar1;
  undefined1 uVar2;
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
  puVar1 = puStack_10;
  *in_FS_OFFSET = uStack_18;
  puStack_10 = &LAB_006acd59;
  puStack_14 = (undefined1 *)0x6acd51;
  uVar2 = FUN_00405400(&local_8,uStack_18,puVar1);
  return (bool)uVar2;
}


// ====================================================================== //
// addr:      006acd64
// name:      SetProjectOptionAsFloat
// signature: DWS-native: function SetProjectOptionAsFloat(const aoption: String; const avalue: Float): Boolean
// body_size: 75
// callers (0): (none)
// callees (3): FUN_00405400, FUN_0089a60c, SetProjectOptionAsString
// ====================================================================== //


/* DWS-native: function SetProjectOptionAsFloat(const aoption: String; const avalue: Float): Boolean
    */

bool __stdcall SetProjectOptionAsFloat(char *aoption,float avalue)

{
  undefined1 uVar1;
  undefined4 *in_FS_OFFSET;
  undefined4 local_24;
  undefined2 uVar2;
  undefined2 uStack_1a;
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
  uVar2 = (undefined2)((unkuint10)(float10)avalue >> 0x40);
  FUN_0089a60c(&local_8);
  SetProjectOptionAsString(aoption,local_8);
  *in_FS_OFFSET = local_24;
  uVar1 = FUN_00405400(&local_8,local_24,CONCAT22(uStack_1a,uVar2),0xcdb6);
  return (bool)uVar1;
}


// ====================================================================== //
// addr:      006accb8
// name:      SetProjectOptionAsInteger
// signature: DWS-native: function SetProjectOptionAsInteger(const aoption: String; const avalue: Integer): Boolean
// body_size: 68
// callers (0): (none)
// callees (3): FUN_00405400, FUN_0040c758, SetProjectOptionAsString
// ====================================================================== //


/* DWS-native: function SetProjectOptionAsInteger(const aoption: String; const avalue: Integer):
   Boolean */

bool __stdcall SetProjectOptionAsInteger(char *aoption,int avalue)

{
  undefined1 *puVar1;
  undefined1 uVar2;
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
  puVar1 = puStack_10;
  *in_FS_OFFSET = uStack_18;
  puStack_10 = &LAB_006acd03;
  puStack_14 = (undefined1 *)0x6accfb;
  uVar2 = FUN_00405400(&local_8,uStack_18,puVar1);
  return (bool)uVar2;
}


// ====================================================================== //
// addr:      006acecc
// name:      SetProjectOptionAsString
// signature: DWS-native: function SetProjectOptionAsString(const aoption: String; const avalue: String): Boolean
// body_size: 2275
// callers (3): SetProjectOptionAsBoolean, SetProjectOptionAsFloat, SetProjectOptionAsInteger
// callees (39): FUN_0040be30, FUN_0040c9b4, FUN_0040cb04, FUN_0051572c, FUN_005157a0, FUN_005157e4, FUN_00515828, FUN_0051586c, ... +31 more
// ====================================================================== //


/* DWS-native: function SetProjectOptionAsString(const aoption: String; const avalue: String):
   Boolean */

bool __stdcall SetProjectOptionAsString(char *aoption,char *avalue)

{
  char cVar1;
  undefined1 uVar2;
  char cVar3;
  byte bVar4;
  undefined4 uVar5;
  int iVar6;
  undefined4 uVar7;
  uint uVar8;
  
  bVar4 = 0;
  cVar1 = FUN_0040be30(aoption,"ShaderType");
  if (cVar1 == '\0') {
    cVar1 = FUN_0040be30(aoption,"HDRType");
    if (cVar1 == '\0') {
      cVar1 = FUN_0040be30(aoption,"DOFEnable");
      if (cVar1 == '\0') {
        cVar1 = FUN_0040be30(aoption,"SSAOEnable");
        if (cVar1 == '\0') {
          cVar1 = FUN_0040be30(aoption,"FXAAEnable");
          if (cVar1 == '\0') {
            cVar1 = FUN_0040be30(aoption,"AntiAliasing");
            if (cVar1 == '\0') {
              cVar1 = FUN_0040be30(aoption,"VSyncMode");
              if (cVar1 == '\0') {
                cVar1 = FUN_0040be30(aoption,"WaterReflection");
                if (cVar1 == '\0') {
                  cVar1 = FUN_0040be30(aoption,"TextureFilteringQuality");
                  if (cVar1 == '\0') {
                    cVar1 = FUN_0040be30(aoption,"DDSDetailLevel");
                    if (cVar1 == '\0') {
                      cVar1 = FUN_0040be30(aoption,"ShadowMapEnabled");
                      if (cVar1 == '\0') {
                        cVar1 = FUN_0040be30(aoption,"ShadowMap");
                        if (cVar1 == '\0') {
                          cVar1 = FUN_0040be30(aoption,"HorizonRenderEnabled");
                          if (cVar1 == '\0') {
                            cVar1 = FUN_0040be30(aoption,"TerrainBordersEnabled");
                            if (cVar1 == '\0') {
                              cVar1 = FUN_0040be30(aoption,"TerrainBordersVisible");
                              if (cVar1 == '\0') {
                                cVar1 = FUN_0040be30(aoption,&DAT_006ad924);
                                if (cVar1 == '\0') {
                                  cVar1 = FUN_0040be30(aoption,"CoverEnabled");
                                  if (cVar1 == '\0') {
                                    cVar1 = FUN_0040be30(aoption,"CoverPPLEnabled");
                                    if (cVar1 == '\0') {
                                      cVar1 = FUN_0040be30(aoption,"SelfShadowingTerrain");
                                      if (cVar1 == '\0') {
                                        cVar1 = FUN_0040be30(aoption,"svgMusic");
                                        if (cVar1 == '\0') {
                                          cVar1 = FUN_0040be30(aoption,"svgAmbient");
                                          if (cVar1 == '\0') {
                                            cVar1 = FUN_0040be30(aoption,"svgSFX");
                                            if (cVar1 == '\0') {
                                              cVar1 = FUN_0040be30(aoption,"svgVoice");
                                              if (cVar1 == '\0') {
                                                cVar1 = FUN_0040be30(aoption,"svgInterface");
                                                if (cVar1 == '\0') {
                                                  cVar1 = FUN_0040be30(aoption,"Sound.Master");
                                                  if (cVar1 == '\0') {
                                                    cVar1 = FUN_0040be30(aoption,"qual.tiles");
                                                    if (cVar1 == '\0') {
                                                      cVar1 = FUN_0040be30(aoption,"qual.declas");
                                                      if (cVar1 == '\0') {
                                                        cVar1 = FUN_0040be30(aoption,
                                                  "qual.materials");
                                                  if (cVar1 == '\0') {
                                                    cVar1 = FUN_0040be30(aoption,"qual.geometry");
                                                    if (cVar1 == '\0') {
                                                      cVar1 = FUN_0040be30(aoption,"qual.grass");
                                                      if (cVar1 == '\0') {
                                                        cVar1 = FUN_0040be30(aoption,
                                                  "UseMultithreadedMode");
                                                  if (cVar1 != '\0') {
                                                    uVar5 = FUN_0040cb04(avalue,1);
                                                    iVar6 = GetDMScriptRoot();
                                                    FUN_00717ab0(*(undefined4 *)(iVar6 + 0x4c),uVar5
                                                                );
                                                  }
                                                  }
                                                  else {
                                                    iVar6 = GetDMScriptRoot();
                                                    bVar4 = FUN_0040be30(*(undefined4 *)
                                                                          (*(int *)(*(int *)(iVar6 +
                                                                                            0x4c) +
                                                                                   0x50) + 0x3c),
                                                                         avalue);
                                                    bVar4 = bVar4 ^ 1;
                                                    iVar6 = GetDMScriptRoot();
                                                    FUN_0074dcc4(*(undefined4 *)
                                                                  (*(int *)(iVar6 + 0x4c) + 0x50),
                                                                 avalue);
                                                  }
                                                  }
                                                  else {
                                                    iVar6 = GetDMScriptRoot();
                                                    bVar4 = FUN_0040be30(*(undefined4 *)
                                                                          (*(int *)(*(int *)(iVar6 +
                                                                                            0x4c) +
                                                                                   0x50) + 0xa4),
                                                                         avalue);
                                                    bVar4 = bVar4 ^ 1;
                                                    iVar6 = GetDMScriptRoot();
                                                    FUN_0074d634(*(undefined4 *)
                                                                  (*(int *)(iVar6 + 0x4c) + 0x50),
                                                                 avalue);
                                                  }
                                                  }
                                                  else {
                                                    iVar6 = GetDMScriptRoot();
                                                    bVar4 = FUN_0040be30(*(undefined4 *)
                                                                          (*(int *)(*(int *)(iVar6 +
                                                                                            0x4c) +
                                                                                   0x50) + 0x9c),
                                                                         avalue);
                                                    bVar4 = bVar4 ^ 1;
                                                    iVar6 = GetDMScriptRoot();
                                                    FUN_0074d5c4(*(undefined4 *)
                                                                  (*(int *)(iVar6 + 0x4c) + 0x50),
                                                                 avalue);
                                                  }
                                                  }
                                                  else {
                                                    iVar6 = GetDMScriptRoot();
                                                    bVar4 = FUN_0040be30(*(undefined4 *)
                                                                          (*(int *)(*(int *)(iVar6 +
                                                                                            0x4c) +
                                                                                   0x50) + 100),
                                                                         avalue);
                                                    bVar4 = bVar4 ^ 1;
                                                    iVar6 = GetDMScriptRoot();
                                                    FUN_0074d828(*(undefined4 *)
                                                                  (*(int *)(iVar6 + 0x4c) + 0x50),
                                                                 avalue);
                                                  }
                                                  }
                                                  else {
                                                    iVar6 = GetDMScriptRoot();
                                                    bVar4 = FUN_0040be30(*(undefined4 *)
                                                                          (*(int *)(*(int *)(iVar6 +
                                                                                            0x4c) +
                                                                                   0x50) + 0x24),
                                                                         avalue);
                                                    bVar4 = bVar4 ^ 1;
                                                    iVar6 = GetDMScriptRoot();
                                                    FUN_0074da28(*(undefined4 *)
                                                                  (*(int *)(iVar6 + 0x4c) + 0x50),
                                                                 avalue);
                                                  }
                                                  }
                                                  else {
                                                    iVar6 = GetDMScriptRoot();
                                                    iVar6 = FUN_008351cc(*(undefined4 *)
                                                                          (*(int *)(iVar6 + 0x4c) +
                                                                          0x88));
                                                    if (iVar6 != 0) {
                                                      FUN_0089a5d4(avalue);
                                                      iVar6 = GetDMScriptRoot();
                                                      FUN_008351cc(*(undefined4 *)
                                                                    (*(int *)(iVar6 + 0x4c) + 0x88))
                                                      ;
                                                      FUN_00515cb4();
                                                    }
                                                  }
                                                }
                                                else {
                                                  iVar6 = GetDMScriptRoot();
                                                  iVar6 = FUN_008351cc(*(undefined4 *)
                                                                        (*(int *)(iVar6 + 0x4c) +
                                                                        0x88));
                                                  if (iVar6 != 0) {
                                                    FUN_0089a5d4(avalue);
                                                    iVar6 = GetDMScriptRoot();
                                                    FUN_008351cc(*(undefined4 *)
                                                                  (*(int *)(iVar6 + 0x4c) + 0x88));
                                                    FUN_0051572c();
                                                  }
                                                }
                                              }
                                              else {
                                                iVar6 = GetDMScriptRoot();
                                                iVar6 = FUN_008351cc(*(undefined4 *)
                                                                      (*(int *)(iVar6 + 0x4c) + 0x88
                                                                      ));
                                                if (iVar6 != 0) {
                                                  FUN_0089a5d4(avalue);
                                                  iVar6 = GetDMScriptRoot();
                                                  FUN_008351cc(*(undefined4 *)
                                                                (*(int *)(iVar6 + 0x4c) + 0x88));
                                                  FUN_0051586c();
                                                }
                                              }
                                            }
                                            else {
                                              iVar6 = GetDMScriptRoot();
                                              iVar6 = FUN_008351cc(*(undefined4 *)
                                                                    (*(int *)(iVar6 + 0x4c) + 0x88))
                                              ;
                                              if (iVar6 != 0) {
                                                FUN_0089a5d4(avalue);
                                                iVar6 = GetDMScriptRoot();
                                                FUN_008351cc(*(undefined4 *)
                                                              (*(int *)(iVar6 + 0x4c) + 0x88));
                                                FUN_00515828();
                                              }
                                            }
                                          }
                                          else {
                                            iVar6 = GetDMScriptRoot();
                                            iVar6 = FUN_008351cc(*(undefined4 *)
                                                                  (*(int *)(iVar6 + 0x4c) + 0x88));
                                            if (iVar6 != 0) {
                                              FUN_0089a5d4(avalue);
                                              iVar6 = GetDMScriptRoot();
                                              FUN_008351cc(*(undefined4 *)
                                                            (*(int *)(iVar6 + 0x4c) + 0x88));
                                              FUN_005157a0();
                                            }
                                          }
                                        }
                                        else {
                                          iVar6 = GetDMScriptRoot();
                                          iVar6 = FUN_008351cc(*(undefined4 *)
                                                                (*(int *)(iVar6 + 0x4c) + 0x88));
                                          if (iVar6 != 0) {
                                            FUN_0089a5d4(avalue);
                                            iVar6 = GetDMScriptRoot();
                                            FUN_008351cc(*(undefined4 *)
                                                          (*(int *)(iVar6 + 0x4c) + 0x88));
                                            FUN_005157e4();
                                          }
                                        }
                                      }
                                      else {
                                        uVar2 = FUN_0040cb04(avalue,0);
                                        iVar6 = GetDMScriptRoot();
                                        iVar6 = FUN_007101f0(*(undefined4 *)(iVar6 + 0x4c));
                                        *(undefined1 *)
                                         (*(int *)(*(int *)(iVar6 + 0xb4) + 0xcc) + 0x184) = uVar2;
                                      }
                                    }
                                    else {
                                      uVar2 = FUN_0040cb04(avalue,1);
                                      iVar6 = GetDMScriptRoot();
                                      iVar6 = FUN_007101f0(*(undefined4 *)(iVar6 + 0x4c));
                                      *(undefined1 *)
                                       (*(int *)(*(int *)(iVar6 + 0xb4) + 0xcc) + 0x181) = uVar2;
                                    }
                                  }
                                  else {
                                    uVar2 = FUN_0040cb04(avalue,1);
                                    iVar6 = GetDMScriptRoot();
                                    iVar6 = FUN_007101f0(*(undefined4 *)(iVar6 + 0x4c));
                                    *(undefined1 *)(*(int *)(*(int *)(iVar6 + 0xb4) + 0xcc) + 0x180)
                                         = uVar2;
                                  }
                                }
                                else {
                                  uVar2 = FUN_0040cb04(avalue,1);
                                  iVar6 = GetDMScriptRoot();
                                  *(undefined1 *)
                                   (*(int *)(*(int *)(*(int *)(iVar6 + 0x4c) + 0x50) + 0x88) + 0x18)
                                       = uVar2;
                                }
                              }
                              else {
                                uVar5 = FUN_0040cb04(avalue,1);
                                iVar6 = GetDMScriptRoot();
                                iVar6 = FUN_007101f0(*(undefined4 *)(iVar6 + 0x4c));
                                (**(code **)(**(int **)(iVar6 + 0x150) + 0x38))
                                          (*(int **)(iVar6 + 0x150),uVar5);
                              }
                            }
                            else {
                              uVar5 = FUN_0040cb04(avalue,1);
                              iVar6 = GetDMScriptRoot();
                              iVar6 = FUN_007101f0(*(undefined4 *)(iVar6 + 0x4c));
                              FUN_007790e4(*(undefined4 *)(iVar6 + 0x150),uVar5);
                            }
                          }
                          else {
                            uVar2 = FUN_0040cb04(avalue,1);
                            iVar6 = GetDMScriptRoot();
                            iVar6 = FUN_007101f0(*(undefined4 *)(iVar6 + 0x4c));
                            *(undefined1 *)(*(int *)(iVar6 + 0x144) + 0x104) = uVar2;
                            iVar6 = GetDMScriptRoot();
                            iVar6 = FUN_007101f0(*(undefined4 *)(iVar6 + 0x4c));
                            if (*(char *)(*(int *)(iVar6 + 0x144) + 0x104) != '\0') {
                              iVar6 = GetDMScriptRoot();
                              iVar6 = FUN_007101f0(*(undefined4 *)(iVar6 + 0x4c));
                              FUN_00778268(*(undefined4 *)(iVar6 + 0x144));
                            }
                          }
                        }
                        else {
                          uVar5 = FUN_0040c9b4(avalue,0x400);
                          iVar6 = GetDMScriptRoot();
                          iVar6 = FUN_007101f0(*(undefined4 *)(iVar6 + 0x4c));
                          FUN_0081c438(*(undefined4 *)(iVar6 + 0xc4),uVar5);
                          uVar5 = FUN_0040c9b4(avalue,0x400);
                          iVar6 = GetDMScriptRoot();
                          iVar6 = FUN_007101f0(*(undefined4 *)(iVar6 + 0x4c));
                          FUN_0081c4a8(*(undefined4 *)(iVar6 + 0xc4),uVar5);
                        }
                      }
                      else {
                        uVar5 = FUN_0040cb04(avalue,1);
                        iVar6 = GetDMScriptRoot();
                        uVar7 = FUN_007101f0(*(undefined4 *)(iVar6 + 0x4c));
                        FUN_005dc58c(uVar7,uVar5);
                      }
                    }
                    else {
                      uVar2 = FUN_0088d8f0();
                      cVar1 = FUN_0040c9b4(avalue,uVar2);
                      cVar3 = FUN_0088d8f0();
                      if (cVar3 != cVar1) {
                        FUN_0088d8e8(cVar1);
                        iVar6 = GetDMScriptRoot();
                        FUN_00754088(*(undefined4 *)(*(int *)(iVar6 + 0x4c) + 0x50),1);
                      }
                    }
                  }
                  else {
                    iVar6 = GetDMScriptRoot();
                    uVar8 = FUN_0057d3a0(*(undefined4 *)(*(int *)(iVar6 + 0x4c) + 0x54));
                    cVar1 = FUN_00895358(PTR_PTR_008fc2a4,5,avalue,uVar8 & 0x7f);
                    iVar6 = GetDMScriptRoot();
                    cVar3 = FUN_0057d3a0(*(undefined4 *)(*(int *)(iVar6 + 0x4c) + 0x54));
                    if (cVar3 != cVar1) {
                      iVar6 = GetDMScriptRoot();
                      FUN_0057d328(*(undefined4 *)(*(int *)(iVar6 + 0x4c) + 0x54),cVar1);
                      iVar6 = GetDMScriptRoot();
                      FUN_00754088(*(undefined4 *)(*(int *)(iVar6 + 0x4c) + 0x50),1);
                    }
                  }
                }
                else {
                  iVar6 = GetDMScriptRoot();
                  uVar5 = FUN_00895358(PTR_PTR_008fbdec,3,avalue,
                                       *(undefined1 *)
                                        (*(int *)(*(int *)(*(int *)(iVar6 + 0x4c) + 0x5c) + 0x28) +
                                        4));
                  iVar6 = GetDMScriptRoot();
                  FUN_00851d04(*(undefined4 *)(*(int *)(*(int *)(iVar6 + 0x4c) + 0x5c) + 0x28),uVar5
                              );
                  iVar6 = GetDMScriptRoot();
                  iVar6 = FUN_007101f0(*(undefined4 *)(iVar6 + 0x4c));
                  *(undefined1 *)(*(int *)(*(int *)(iVar6 + 0xb4) + 0xcc) + 0x169) = 1;
                }
              }
              else {
                iVar6 = GetDMScriptRoot();
                uVar8 = FUN_0057c9ec(*(undefined4 *)(*(int *)(iVar6 + 0x4c) + 0x54));
                uVar5 = FUN_00895358(PTR_PTR_008fc400,1,avalue,uVar8 & 0x7f);
                iVar6 = GetDMScriptRoot();
                FUN_0057c9f4(*(undefined4 *)(*(int *)(iVar6 + 0x4c) + 0x54),uVar5);
              }
            }
            else {
              iVar6 = GetDMScriptRoot();
              uVar8 = FUN_00717998(*(undefined4 *)(iVar6 + 0x4c));
              uVar5 = FUN_00895358(PTR_PTR_008fbbdc,5,avalue,uVar8 & 0x7f);
              iVar6 = GetDMScriptRoot();
              FUN_00717968(*(undefined4 *)(iVar6 + 0x4c),uVar5);
            }
          }
          else {
            uVar2 = FUN_0040cb04(avalue,1);
            iVar6 = GetDMScriptRoot();
            iVar6 = FUN_007101f0(*(undefined4 *)(iVar6 + 0x4c));
            *(undefined1 *)(iVar6 + 0x162) = uVar2;
          }
        }
        else {
          uVar2 = FUN_0040cb04(avalue,1);
          iVar6 = GetDMScriptRoot();
          iVar6 = FUN_007101f0(*(undefined4 *)(iVar6 + 0x4c));
          *(undefined1 *)(iVar6 + 0x161) = uVar2;
        }
      }
      else {
        uVar2 = FUN_0040cb04(avalue,1);
        iVar6 = GetDMScriptRoot();
        iVar6 = FUN_007101f0(*(undefined4 *)(iVar6 + 0x4c));
        *(undefined1 *)(iVar6 + 0x160) = uVar2;
      }
    }
    else {
      uVar5 = FUN_005da9fc(avalue);
      iVar6 = GetDMScriptRoot();
      uVar7 = FUN_007101f0(*(undefined4 *)(iVar6 + 0x4c));
      FUN_005db274(uVar7,uVar5);
    }
  }
  else {
    uVar5 = FUN_00858a40(avalue);
    iVar6 = GetDMScriptRoot();
    iVar6 = FUN_007101f0(*(undefined4 *)(iVar6 + 0x4c));
    FUN_0085ab08(*(undefined4 *)(*(int *)(iVar6 + 0xc4) + 400),uVar5);
  }
  return (bool)bVar4;
}


