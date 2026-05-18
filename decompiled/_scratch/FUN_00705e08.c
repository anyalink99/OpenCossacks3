// addr:     00705e08
// name:     FUN_00705e08
// signature: (none)
// body_size: 62
// callers:   GetAirActive, GetAirWeather, GetAirWeatherIntervalTarget, GetAirWeatherRandom, GetAirWeatherRandomEnd, GetAirWeatherRandomStart, GetAirWeatherTarget, GetAirWindIntervalTarget, GetAirWindRandom, GetAirWindVector, GetAirWindVectorTarget, GetCloudsActive, GetCloudsFogDensity, GetCloudsHeight, GetCloudsHorizont, GetCloudsSpeedFactor, GetCloudsVisible, GetCurrentColorTableIndex, GetEnvironmentActive, GetEnvironmentVisible, GetLensFlareAngle, GetLensFlareFileName, GetLensFlareZOffset, GetParticleCubeActiveByIndex, GetParticleCubeActiveByName, GetParticleCubeIndexByName, GetParticleCubeNameByIndex, GetParticleCubeVisbleByIndex, GetParticleCubeVisbleByName, GetParticleCubesCount, GetSkyDomeActive, GetSkyDomeVisible, MakeRandomClouds, SetAirActive, SetAirWeather, SetAirWeatherIntervalTarget, SetAirWeatherRandom, SetAirWeatherRandomEnd, SetAirWeatherRandomStart, SetAirWeatherTarget, SetAirWindIntervalTarget, SetAirWindRandom, SetAirWindVector, SetAirWindVectorTarget, SetCloudsActive, SetCloudsFogDensity, SetCloudsHeight, SetCloudsHorizont, SetCloudsSpeedFactor, SetCloudsVisible, SetCurrentColorTableIndex, SetEnvironmentActive, SetEnvironmentVisible, SetLensFlareAngle, SetLensFlareFileName, SetLensFlareZOffset, SetParticleCubeActiveByIndex, SetParticleCubeVisbleByIndex, SetParticleCubeVisbleByName, SetSkyDomeActive, SetSkyDomeVisible
// callees:   FUN_007101f0
// ----------------------------------------------------------------------


undefined4 FUN_00705e08(int param_1)

{
  int iVar1;
  undefined4 uVar2;
  
  uVar2 = 0;
  if (*(int *)(param_1 + 0x4c) != 0) {
    iVar1 = FUN_007101f0(*(int *)(param_1 + 0x4c));
    if (iVar1 != 0) {
      iVar1 = FUN_007101f0(*(undefined4 *)(param_1 + 0x4c));
      if (*(int *)(iVar1 + 0xb8) != 0) {
        iVar1 = FUN_007101f0(*(undefined4 *)(param_1 + 0x4c));
        uVar2 = *(undefined4 *)(iVar1 + 0xb8);
      }
    }
  }
  return uVar2;
}

