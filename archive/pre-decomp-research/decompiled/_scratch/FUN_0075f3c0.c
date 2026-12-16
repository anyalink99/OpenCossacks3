// addr:     0075f3c0
// name:     FUN_0075f3c0
// signature: (none)
// body_size: 208
// callers:   FUN_0075f490, FUN_0075f858, FUN_0075f940, FUN_0075f968, FUN_0075f990, FUN_0075f9b8, FUN_0075f9e0, FUN_0075fa08, FUN_0075fa30, FUN_0075fa58, FUN_0075fa80, FUN_0075fec8, FUN_0075fee0, FUN_00760124, FUN_0076026c, FUN_00760310, FUN_00760338, FUN_007608a4, FUN_007608c4, FUN_007608e4, FUN_00760904, FUN_00760924, FUN_00760944, FUN_00760964, FUN_00760984, FUN_007609a4, FUN_00760b5c, FUN_0076176c, FUN_00761960, FUN_007f0e10, FUN_007f9544, FUN_00800070, FUN_00803624, FUN_0087a0d8, FUN_008800d8, FUN_00886bb4, GameObjectPFXIsCreatedHandle, GetPFXFireFXManagerDisabled, GetPFXFireFXManagerFireBurst, GetPFXFireFXManagerFireCrown, GetPFXFireFXManagerFireDensity, GetPFXFireFXManagerFireDir, GetPFXFireFXManagerFireEvaporation, GetPFXFireFXManagerFireRadius, GetPFXFireFXManagerInitialDir, GetPFXFireFXManagerInnerColor, GetPFXFireFXManagerMaxParticles, GetPFXFireFXManagerNoZWrite, GetPFXFireFXManagerOuterColor, GetPFXFireFXManagerParticleCount, GetPFXFireFXManagerParticleInterval, GetPFXFireFXManagerParticleLife, GetPFXFireFXManagerParticleSize, GetPFXFireFXManagerPaused, GetPFXFireFXManagerUseInterval, GetPFXManagerType, GetPFXPerlinPFXManagerAcceleration, GetPFXPerlinPFXManagerAspectRatio, GetPFXPerlinPFXManagerBlendingMode, GetPFXPerlinPFXManagerBrightness, GetPFXPerlinPFXManagerColorMode, GetPFXPerlinPFXManagerExisted, GetPFXPerlinPFXManagerFriction, GetPFXPerlinPFXManagerGamma, GetPFXPerlinPFXManagerMixLSDiff0, GetPFXPerlinPFXManagerMixLSDiff0Factor, GetPFXPerlinPFXManagerNoiseAmplitude, GetPFXPerlinPFXManagerNoiseScale, GetPFXPerlinPFXManagerNoiseSeed, GetPFXPerlinPFXManagerParticleCount, GetPFXPerlinPFXManagerParticleSize, GetPFXPerlinPFXManagerRotation, GetPFXPerlinPFXManagerShareLibMaterialName, GetPFXPerlinPFXManagerSmoothness, GetPFXPerlinPFXManagerSpritesPerTexture, GetPFXPerlinPFXManagerTexMapSize, GetPFXPerlinPFXManagerZSort, GetPFXPerlinPFXManagerZTest, GetPFXThorFXManagerMaxPoints, MyGameObjectPFXIsCreated, SetPFXFireFXManagerDisabled, SetPFXFireFXManagerFireBurst, SetPFXFireFXManagerFireCrown, SetPFXFireFXManagerFireDensity, SetPFXFireFXManagerFireDir, SetPFXFireFXManagerFireEvaporation, SetPFXFireFXManagerFireRadius, SetPFXFireFXManagerInitialDir, SetPFXFireFXManagerInnerColor, SetPFXFireFXManagerMaxParticles, SetPFXFireFXManagerNoZWrite, SetPFXFireFXManagerOuterColor, SetPFXFireFXManagerParticleInterval, SetPFXFireFXManagerParticleLife, SetPFXFireFXManagerParticleSize, SetPFXFireFXManagerPaused, SetPFXFireFXManagerUseInterval, SetPFXPerlinPFXManagerAcceleration, SetPFXPerlinPFXManagerAspectRatio, SetPFXPerlinPFXManagerBlendingMode, SetPFXPerlinPFXManagerBrightness, SetPFXPerlinPFXManagerColorMode, SetPFXPerlinPFXManagerFriction, SetPFXPerlinPFXManagerGamma, SetPFXPerlinPFXManagerMixLSDiff0, SetPFXPerlinPFXManagerMixLSDiff0Factor, SetPFXPerlinPFXManagerNoiseAmplitude, SetPFXPerlinPFXManagerNoiseScale, SetPFXPerlinPFXManagerNoiseSeed, SetPFXPerlinPFXManagerParticleSize, SetPFXPerlinPFXManagerRotation, SetPFXPerlinPFXManagerShareLibMaterialName, SetPFXPerlinPFXManagerSmoothness, SetPFXPerlinPFXManagerSpritesPerTexture, SetPFXPerlinPFXManagerTexMapSize, SetPFXPerlinPFXManagerZSort, SetPFXPerlinPFXManagerZTest, SetPFXThorFXManagerMaxPoints
// callees:   _System_IsClass
// ----------------------------------------------------------------------


undefined4 FUN_0075f3c0(int param_1)

{
  undefined *obj;
  bool bVar1;
  undefined4 uVar2;
  
  obj = *(undefined **)(param_1 + 0x10);
  bVar1 = _System_IsClass(obj,(undefined *)&PTR_FUN_0050bbe8);
  if (bVar1) {
    return 1;
  }
  bVar1 = _System_IsClass(obj,(undefined *)&PTR_FUN_00884d98);
  if (bVar1) {
    uVar2 = 2;
  }
  else {
    bVar1 = _System_IsClass(obj,(undefined *)&PTR_FUN_008816fc);
    if (bVar1) {
      uVar2 = 3;
    }
    else {
      bVar1 = _System_IsClass(obj,(undefined *)&PTR_FUN_0087de24);
      if (bVar1) {
        uVar2 = 4;
      }
      else {
        bVar1 = _System_IsClass(obj,(undefined *)&PTR_FUN_008794cc);
        if (bVar1) {
          uVar2 = 5;
        }
        else {
          bVar1 = _System_IsClass(obj,(undefined *)&PTR_FUN_00801e08);
          if (bVar1) {
            uVar2 = 6;
          }
          else {
            bVar1 = _System_IsClass(obj,(undefined *)&PTR_FUN_007fea98);
            if (bVar1) {
              uVar2 = 7;
            }
            else {
              bVar1 = _System_IsClass(obj,(undefined *)&PTR_FUN_007f88a4);
              if (bVar1) {
                uVar2 = 8;
              }
              else {
                bVar1 = _System_IsClass(obj,(undefined *)&PTR_FUN_007ec910);
                if (bVar1) {
                  uVar2 = 9;
                }
                else {
                  uVar2 = 0;
                }
              }
            }
          }
        }
      }
    }
  }
  return uVar2;
}

