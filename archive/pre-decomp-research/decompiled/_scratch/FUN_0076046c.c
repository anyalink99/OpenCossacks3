// addr:     0076046c
// name:     FUN_0076046c
// signature: (none)
// body_size: 122
// callers:   DestroyPFXManager, FUN_007608a4, FUN_007608c4, FUN_007608e4, FUN_00760904, FUN_00760924, FUN_00760944, FUN_00760964, FUN_00760984, FUN_007609a4, FUN_00760b5c, FUN_0076176c, FUN_00761960, FUN_007f0e10, FUN_007f9544, FUN_00800070, FUN_00803624, FUN_0087a0d8, FUN_008800d8, FUN_00886bb4, GameObjectPFXIsCreatedHandle, GetOrCreatePFXManager, GetPFXFireFXManagerDisabled, GetPFXFireFXManagerFireBurst, GetPFXFireFXManagerFireCrown, GetPFXFireFXManagerFireDensity, GetPFXFireFXManagerFireDir, GetPFXFireFXManagerFireEvaporation, GetPFXFireFXManagerFireRadius, GetPFXFireFXManagerInitialDir, GetPFXFireFXManagerInnerColor, GetPFXFireFXManagerMaxParticles, GetPFXFireFXManagerNoZWrite, GetPFXFireFXManagerOuterColor, GetPFXFireFXManagerParticleCount, GetPFXFireFXManagerParticleInterval, GetPFXFireFXManagerParticleLife, GetPFXFireFXManagerParticleSize, GetPFXFireFXManagerPaused, GetPFXFireFXManagerUseInterval, GetPFXManagerExisted, GetPFXManagerType, GetPFXPerlinPFXManagerAcceleration, GetPFXPerlinPFXManagerAspectRatio, GetPFXPerlinPFXManagerBlendingMode, GetPFXPerlinPFXManagerBrightness, GetPFXPerlinPFXManagerColorMode, GetPFXPerlinPFXManagerExisted, GetPFXPerlinPFXManagerFriction, GetPFXPerlinPFXManagerGamma, GetPFXPerlinPFXManagerMixLSDiff0, GetPFXPerlinPFXManagerMixLSDiff0Factor, GetPFXPerlinPFXManagerNoiseAmplitude, GetPFXPerlinPFXManagerNoiseScale, GetPFXPerlinPFXManagerNoiseSeed, GetPFXPerlinPFXManagerParticleCount, GetPFXPerlinPFXManagerParticleSize, GetPFXPerlinPFXManagerRotation, GetPFXPerlinPFXManagerShareLibMaterialName, GetPFXPerlinPFXManagerSmoothness, GetPFXPerlinPFXManagerSpritesPerTexture, GetPFXPerlinPFXManagerTexMapSize, GetPFXPerlinPFXManagerZSort, GetPFXPerlinPFXManagerZTest, GetPFXThorFXManagerMaxPoints, LoadPFXManagerFromParser, MyGameObjectPFXIsCreated, SavePFXManagerToParser, SetPFXFireFXManagerDisabled, SetPFXFireFXManagerFireBurst, SetPFXFireFXManagerFireCrown, SetPFXFireFXManagerFireDensity, SetPFXFireFXManagerFireDir, SetPFXFireFXManagerFireEvaporation, SetPFXFireFXManagerFireRadius, SetPFXFireFXManagerInitialDir, SetPFXFireFXManagerInnerColor, SetPFXFireFXManagerMaxParticles, SetPFXFireFXManagerNoZWrite, SetPFXFireFXManagerOuterColor, SetPFXFireFXManagerParticleInterval, SetPFXFireFXManagerParticleLife, SetPFXFireFXManagerParticleSize, SetPFXFireFXManagerPaused, SetPFXFireFXManagerUseInterval, SetPFXManagerType, SetPFXPerlinPFXManagerAcceleration, SetPFXPerlinPFXManagerAspectRatio, SetPFXPerlinPFXManagerBlendingMode, SetPFXPerlinPFXManagerBrightness, SetPFXPerlinPFXManagerColorMode, SetPFXPerlinPFXManagerFriction, SetPFXPerlinPFXManagerGamma, SetPFXPerlinPFXManagerMixLSDiff0, SetPFXPerlinPFXManagerMixLSDiff0Factor, SetPFXPerlinPFXManagerNoiseAmplitude, SetPFXPerlinPFXManagerNoiseScale, SetPFXPerlinPFXManagerNoiseSeed, SetPFXPerlinPFXManagerParticleSize, SetPFXPerlinPFXManagerRotation, SetPFXPerlinPFXManagerShareLibMaterialName, SetPFXPerlinPFXManagerSmoothness, SetPFXPerlinPFXManagerSpritesPerTexture, SetPFXPerlinPFXManagerTexMapSize, SetPFXPerlinPFXManagerZSort, SetPFXPerlinPFXManagerZTest, SetPFXThorFXManagerMaxPoints
// callees:   FUN_00425ddc, FUN_00760444, _System_LStrAddRef, _System_LStrClr, _System_LStrEqu
// ----------------------------------------------------------------------


void FUN_0076046c(undefined4 param_1,char *param_2)

{
  bool bVar1;
  int iVar2;
  int iVar3;
  int iVar4;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_24;
  undefined1 *puStack_20;
  undefined1 *puStack_1c;
  char *local_8;
  
  puStack_1c = (undefined1 *)0x760482;
  local_8 = param_2;
  _System_LStrAddRef(param_2);
  puStack_20 = &LAB_007604e6;
  uStack_24 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_24;
  puStack_1c = &stack0xfffffffc;
  iVar2 = FUN_00425ddc(param_1);
  if (-1 < iVar2 + -1) {
    iVar4 = 0;
    do {
      iVar3 = FUN_00760444(param_1,iVar4);
      bVar1 = _System_LStrEqu(*(char **)(iVar3 + 0xc),local_8);
      if (bVar1) {
        FUN_00760444(param_1,iVar4);
        break;
      }
      iVar4 = iVar4 + 1;
      iVar2 = iVar2 + -1;
    } while (iVar2 != 0);
  }
  *in_FS_OFFSET = uStack_24;
  puStack_1c = &LAB_007604ed;
  puStack_20 = (undefined1 *)0x7604e5;
  _System_LStrClr(&local_8);
  return;
}

