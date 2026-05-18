// =============================================================== //
// Anonymous bucket: 0x006bxxxx  (10 functions)
// =============================================================== //
//
// Table of contents:
//   FUN_006b8eb4             @ 006b8eb4  body=1726, c=1/0
//   FUN_006bcebc             @ 006bcebc  body=5, c=0/0
//   FUN_006bcec4             @ 006bcec4  body=23, c=1/1
//   FUN_006bcee0             @ 006bcee0  body=92, c=1/2
//   FUN_006bcf3c             @ 006bcf3c  body=102, c=0/0
//   FUN_006be398             @ 006be398  body=16, c=0/0
//   FUN_006be3a8             @ 006be3a8  body=90, c=2/3
//   FUN_006be410             @ 006be410  body=109, c=2/5
//   FUN_006be484             @ 006be484  body=70, c=4/3
//   FUN_006be510             @ 006be510  body=3586, c=1/0
//
// =============================================================== //

// --- FUN_006b8eb4  @006b8eb4  body=1726  c=1/0 ---
//   callers: FUN_00706880


undefined4 FUN_006b8eb4(int *param_1)

{
  (**(code **)(*param_1 + 0x30))
            (param_1," function SndGetOrCreateAmbientThread(const name: String): Integer",
             SndGetOrCreateAmbientThread);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure AmbientThreadListImportFile(const afromfile: String)",
             AmbientThreadListImportFile);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetSndAmbientThreadSetPlaying(value: Boolean; thread: Integer)",
             SetSndAmbientThreadSetPlaying);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure SetSndAmbientThreadSetPlayingFade(thread: Integer; playing: Boolean; fadetime: Float)"
             ,SetSndAmbientThreadSetPlayingFade);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure SetSndAmbientThreadSetPlayingFade2(thread: Integer; fadein: Float; const fadewith: String; fadeout: Float)"
             ,SetSndAmbientThreadSetPlayingFade2);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetSndAmbientThreadSetPlaying(thread: Integer): Boolean",
             GetSndAmbientThreadSetPlaying);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetSndAmbientThreadHandleByName(const name: String): Integer",
             GetSndAmbientThreadHandleByName);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function AddSndAmbientThreadSound(const name: String; thread: Integer): Integer",
             AddSndAmbientThreadSound);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function GetSndAmbientThreadSoundHandleByName(const name: String; thread: Integer): Integer"
             ,GetSndAmbientThreadSoundHandleByName);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function GetSndAmbientThreadSoundHandleByIndex(index: Integer; thread: Integer): Integer"
             ,GetSndAmbientThreadSoundHandleByIndex);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function SetSndAmbientThreadActiveSoundByName(const name: String; thread: Integer): Boolean"
             ,SetSndAmbientThreadActiveSoundByName);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetSndAmbientThreadPriority(value: Integer; thread: Integer)",
             SetSndAmbientThreadPriority);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetSndAmbientThreadPriority(thread: Integer): Integer",
             GetSndAmbientThreadPriority);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetSndAmbientThreadPause(value: Boolean; thread: Integer)",
             SetSndAmbientThreadPause);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetSndAmbientThreadPause(thread: Integer): Boolean",
             GetSndAmbientThreadPause);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetSndAmbientThreadMute(value: Boolean; thread: Integer)",
             SetSndAmbientThreadMute);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetSndAmbientThreadMute(thread: Integer): Boolean",
             GetSndAmbientThreadMute);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetSndAmbientThreadLoop(value: Boolean; thread: Integer)",
             SetSndAmbientThreadLoop);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetSndAmbientThreadLoop(thread: Integer): Boolean",
             GetSndAmbientThreadLoop);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetSndAmbientThreadSoundVolume(value: Float; threadsound: Integer)",
             SetSndAmbientThreadSoundVolume);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetSndAmbientThreadSoundVolume(threadsound: Integer): Float",
             GetSndAmbientThreadSoundVolume);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure SetSndAmbientThreadSoundFrequency(value: Integer; threadsound: Integer)",
             SetSndAmbientThreadSoundFrequency);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetSndAmbientThreadSoundFrequency(threadsound: Integer): Integer",
             GetSndAmbientThreadSoundFrequency);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetSndAmbientThreadSoundDelay(value: Float; threadsound: Integer)",
             SetSndAmbientThreadSoundDelay);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetSndAmbientThreadSoundDelay(threadsound: Integer): Float",
             GetSndAmbientThreadSoundDelay);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetSndAmbientThreadUseRanges(thread: Integer; use: Boolean)",
             SetSndAmbientThreadUseRanges);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetSndAmbientThreadUseRanges(thread: Integer): Boolean",
             GetSndAmbientThreadUseRanges);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetSndAmbientThreadRanges(thread: Integer; low: Float; high: Float)"
             ,SetSndAmbientThreadRanges);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure GetSndAmbientThreadRanges(thread: Integer; var low: Float; var high: Float)"
             ,GetSndAmbientThreadRanges);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetSndAmbientThreadCurrentRange(thread: Integer): Integer",
             GetSndAmbientThreadCurrentRange);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetSndAmbientThreadCurrentRange(thread: Integer; arange: Integer)",
             SetSndAmbientThreadCurrentRange);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetSndSoundMute(value: Boolean; sound: Integer)",SetSndSoundMute);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetSndAmbientThreadResetCurrentDelay(thread: Integer)",
             SetSndAmbientThreadResetCurrentDelay);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function SndGetOrCreateSound(emittertag: Integer; const libraryname: String; owner: Integer): Integer"
             ,SndGetOrCreateSound);
  (**(code **)(*param_1 + 0x30))
            (param_1," function SndRemoveSound(emittertag: Integer; owner: Integer): Integer",
             SndRemoveSound);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetSndSoundVolume(value: Float; sound: Integer)",SetSndSoundVolume);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetSndSoundVolume(sound: Integer): Float",GetSndSoundVolume);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetSndSoundFrequency(value: Integer; sound: Integer)",
             SetSndSoundFrequency);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetSndSoundFrequency(sound: Integer): Integer",GetSndSoundFrequency)
  ;
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetSndSoundSourceName(const value: String; sound: Integer)",
             SetSndSoundSourceName);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetSndSoundSourceName(sound: Integer): String",GetSndSoundSourceName
            );
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure SetSndSoundFadePlaying(fadein: Boolean; fadetime: Float; sound: Integer)",
             SetSndSoundFadePlaying);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetSndSoundPlaying(value: Boolean; sound: Integer)",
             SetSndSoundPlaying);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetSndSoundPlaying(sound: Integer): Boolean",GetSndSoundPlaying);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetSndSoundMute(sound: Integer): Boolean",GetSndSoundMute);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetSndSoundPause(value: Boolean; sound: Integer)",SetSndSoundPause);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetSndSoundPause(sound: Integer): Boolean",GetSndSoundPause);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetSndSoundLoop(value: Boolean; sound: Integer)",SetSndSoundLoop);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetSndSoundLoop(sound: Integer): Boolean",GetSndSoundLoop);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetSndSoundPriority(value: Integer; sound: Integer)",
             SetSndSoundPriority);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetSndSoundPriority(sound: Integer): Integer",GetSndSoundPriority);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetSndSoundGroup(value: Integer; sound: Integer)",SetSndSoundGroup);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetSndSoundGroup(sound: Integer): Integer",GetSndSoundGroup);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetSndSoundRadius(value: Float; sound: Integer)",SetSndSoundRadius);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetSndSoundMaxRadius(maxradius: Float; sound: Integer)",
             SetSndSoundMaxRadius);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure SetSndSoundRadiuses(rmaxvolume: Float; radius: Float; sound: Integer)",
             SetSndSoundRadiuses);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetSndSoundRadius(sound: Integer): Float",GetSndSoundRadius);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetSndSoundMaxRadius(sound: Integer): Float",GetSndSoundMaxRadius);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetSndSoundMinDist(value: Float; sound: Integer)",SetSndSoundMinDist
            );
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetSndSoundMinDist(sound: Integer): Float",GetSndSoundMinDist);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetSndSoundMaxDist(value: Float; sound: Integer)",SetSndSoundMaxDist
            );
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetSndSoundMaxDist(sound: Integer): Float",GetSndSoundMaxDist);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetSndSoundInsideConeAngle(value: Float; sound: Integer)",
             SetSndSoundInsideConeAngle);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetSndSoundInsideConeAngle(sound: Integer): Float",
             GetSndSoundInsideConeAngle);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetSndSoundOutsideConeAngle(value: Float; sound: Integer)",
             SetSndSoundOutsideConeAngle);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetSndSoundOutsideConeAngle(sound: Integer): Float",
             GetSndSoundOutsideConeAngle);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetSndSoundConeOutsideVolume(value: Float; sound: Integer)",
             SetSndSoundConeOutsideVolume);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetSndSoundConeOutsideVolume(sound: Integer): Float",
             GetSndSoundConeOutsideVolume);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetSndSoundKillSndOutRad(value: Boolean; sound: Integer)",
             SetSndSoundKillSndOutRad);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetSndSoundKillSndOutRad(sound: Integer): Boolean",
             GetSndSoundKillSndOutRad);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetSndSoundRandomOffset(value: Integer; sound: Integer)",
             SetSndSoundRandomOffset);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetSndSoundRandomOffset(sound: Integer): Integer",
             GetSndSoundRandomOffset);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetUseSoundManagerListenerAsCamera : Boolean",
             GetUseSoundManagerListenerAsCamera);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetUseSoundManagerListenerAsCamera(const val : Boolean)",
             SetUseSoundManagerListenerAsCamera);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetUseSoundManagerListenerAsObject : Boolean",
             GetUseSoundManagerListenerAsObject);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetUseSoundManagerListenerAsObject(const val : Boolean)",
             SetUseSoundManagerListenerAsObject);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure GetPosSoundManagerListenerAsObject(var x : Float; var y : Float; var z : Float)"
             ,GetPosSoundManagerListenerAsObject);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetPosSoundManagerListenerAsObject(const x, y, z : Float)",
             SetPosSoundManagerListenerAsObject);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetAbsSoundManagerListenerAsObject : Boolean",
             GetAbsSoundManagerListenerAsObject);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetAbsSoundManagerListenerAsObject(const val : Boolean)",
             SetAbsSoundManagerListenerAsObject);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetSoundManagerListenerHandle : Integer",
             GetSoundManagerListenerHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure SetSoundManagerPauseMode(const svolumegroup: String; apause: Boolean)",
             SetSoundManagerPauseMode);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetSoundManagerPauseMode(const svolumegroup: String): Boolean",
             GetSoundManagerPauseMode);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetSoundManagerMuteMode(const svolumegroup: String; amute: Boolean)"
             ,SetSoundManagerMuteMode);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetSoundManagerMuteMode(const svolumegroup: String): Boolean",
             GetSoundManagerMuteMode);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetSoundManagerHeightFactor(afactor: Float)",
             SetSoundManagerHeightFactor);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetSoundManagerHeightFactor: Float",GetSoundManagerHeightFactor);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetSoundManagerScaleFactor(afactor: Float)",
             SetSoundManagerScaleFactor);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetSoundManagerScaleFactor: Float",GetSoundManagerScaleFactor);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function SoundManagerPreloadSource(const slibrary, ssoundname: String): Boolean",
             SoundManagerPreloadSource);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SoundManagerUnloadSource(const slibrary, ssoundname: String)",
             SoundManagerUnloadSource);
  (**(code **)(*param_1 + 0x30))
            (param_1," function SoundManagerPreloadLibrary(const slibrary: String): Boolean",
             SoundManagerPreloadLibrary);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SoundManagerUnloadLibrary(const slibrary: String)",
             SoundManagerUnloadLibrary);
  (**(code **)(*param_1 + 0x30))
            (param_1," function SoundManagerPreloadAmbientThreads: Boolean",
             SoundManagerPreloadAmbientThreads);
  (**(code **)(*param_1 + 0x30))
            (param_1," function SoundManagerRequestAmbientThreads(): Boolean",
             SoundManagerRequestAmbientThreads);
  (**(code **)(*param_1 + 0x30))
            (param_1," function SoundManagerUnloadAmbientThreads(): Boolean",
             SoundManagerUnloadAmbientThreads);
  (**(code **)(*param_1 + 0x30))
            (param_1," function PreloadAmbientThread(thread: Integer): Boolean",PreloadAmbientThread
            );
  (**(code **)(*param_1 + 0x30))
            (param_1," function RequestAmbientThread(thread: Integer): Boolean",RequestAmbientThread
            );
  (**(code **)(*param_1 + 0x30))
            (param_1," function UnloadAmbientThread(thread: Integer): Boolean",UnloadAmbientThread);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetFullAmbientSoundVolume(value: Float)",SetFullAmbientSoundVolume);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function SoundManagerRequestSource(const slibrary, ssoundname: String): Boolean",
             SoundManagerRequestSource);
  return 1;
}


// --- FUN_006bcebc  @006bcebc  body=5  c=0/0 ---


uint FUN_006bcebc(uint param_1,byte param_2)

{
  return param_1 << (param_2 & 0x1f) | param_1 >> 0x20 - (param_2 & 0x1f);
}


// --- FUN_006bcec4  @006bcec4  body=23  c=1/1 ---
//   callees: FUN_00428348
//   callers: FUN_006be410


void FUN_006bcec4(int *param_1)

{
  FUN_00428348(param_1);
  (**(code **)(*param_1 + 0x14))(param_1,0,0);
  return;
}


// --- FUN_006bcee0  @006bcee0  body=92  c=1/2 ---
//   callees: FUN_004054f0, thunk_FUN_004058cc
//   callers: FUN_006be3a8


void FUN_006bcee0(undefined4 param_1,int param_2,undefined4 param_3)

{
  int iVar1;
  int iVar2;
  
  FUN_004054f0(param_3,0,0x20);
  iVar2 = 0;
  do {
    iVar1 = thunk_FUN_004058cc(param_3);
    *(undefined *)(iVar1 + iVar2 * 2) = (&DAT_008fa3b4)[*(byte *)(param_2 + iVar2) >> 4];
    iVar1 = thunk_FUN_004058cc(param_3);
    *(undefined *)(iVar1 + 1 + iVar2 * 2) = (&DAT_008fa3b4)[*(byte *)(param_2 + iVar2) & 0xf];
    iVar2 = iVar2 + 1;
  } while (iVar2 != 0x10);
  return;
}


// --- FUN_006bcf3c  @006bcf3c  body=102  c=0/0 ---


undefined4 FUN_006bcf3c(undefined4 param_1,int param_2,int param_3,uint param_4,int param_5)

{
  uint uVar1;
  
  *(undefined4 *)(param_5 + -8) = param_1;
  *(undefined4 *)(param_5 + -4) = 0;
  *(int *)(param_5 + -8) = param_2 + *(int *)(param_5 + -8);
  *(undefined4 *)(param_5 + -4) = 0;
  uVar1 = param_3 + *(int *)(param_5 + -8);
  *(uint *)(param_5 + -8) = param_4 + uVar1;
  *(uint *)(param_5 + -4) = (uint)CARRY4(param_4,uVar1);
  return *(undefined4 *)(param_5 + -8);
}


// --- FUN_006be398  @006be398  body=16  c=0/0 ---


uint FUN_006be398(undefined4 param_1,uint param_2,uint param_3,uint param_4)

{
  return (~param_4 | param_2) ^ param_3;
}


// --- FUN_006be3a8  @006be3a8  body=90  c=2/3 ---
//   callees: FUN_006bcee0, _System_FinallyHandler, _TObject_Free
//   callers: FUN_006be410, FUN_006be484


void FUN_006be3a8(undefined4 param_1,undefined4 param_2)

{
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_2c;
  undefined1 *puStack_28;
  undefined1 *puStack_24;
  undefined1 local_18 [16];
  undefined4 *local_8;
  
  puStack_24 = (undefined1 *)0x6be3c0;
  local_8 = (undefined4 *)_System_FinallyHandler(&PTR_LAB_006bce8c,1);
  puStack_28 = &LAB_006be402;
  uStack_2c = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_2c;
  puStack_24 = &stack0xfffffffc;
  (**(code **)*local_8)(local_8,param_1,local_18);
  FUN_006bcee0(*local_8,local_18,param_2);
  *in_FS_OFFSET = uStack_2c;
  puStack_24 = &LAB_006be409;
  puStack_28 = (undefined1 *)0x6be401;
  _TObject_Free((undefined *)local_8);
  return;
}


// --- FUN_006be410  @006be410  body=109  c=2/5 ---
//   callees: FUN_006bcec4, FUN_006be3a8, _System_FinallyHandler, _System_LStrClr, _TObject_Free
//   callers: FUN_00718068, FUN_0086461c


void FUN_006be410(int param_1,int param_2,char **param_3)

{
  undefined *obj;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_20;
  undefined1 *puStack_1c;
  undefined1 *puStack_18;
  
  if ((param_1 != 0) && (0 < param_2)) {
    puStack_18 = (undefined1 *)0x6be43a;
    obj = (undefined *)_System_FinallyHandler(&PTR_LAB_006bcc84,1);
    puStack_1c = &LAB_006be477;
    uStack_20 = *in_FS_OFFSET;
    *in_FS_OFFSET = &uStack_20;
    puStack_18 = &stack0xfffffffc;
    FUN_006bcec4(obj,param_1,param_2);
    FUN_006be3a8(obj,param_3);
    *in_FS_OFFSET = uStack_20;
    puStack_18 = (undefined1 *)0x6be47e;
    puStack_1c = (undefined1 *)0x6be476;
    _TObject_Free(obj);
    return;
  }
  puStack_18 = (undefined1 *)0x6be42c;
  _System_LStrClr(param_3);
  return;
}


// --- FUN_006be484  @006be484  body=70  c=4/3 ---
//   callees: FUN_0042861c, FUN_006be3a8, _TObject_Free
//   callers: FUN_00718068, FUN_00718138, FUN_0086461c, FUN_008646d8


void FUN_006be484(undefined4 param_1,undefined4 param_2)

{
  undefined *obj;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_18;
  undefined1 *puStack_14;
  undefined1 *puStack_10;
  
  puStack_10 = (undefined1 *)0x6be499;
  obj = (undefined *)FUN_0042861c(&PTR_LAB_00422dc4,1,param_1);
  puStack_14 = &LAB_006be4ca;
  uStack_18 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_18;
  puStack_10 = &stack0xfffffffc;
  FUN_006be3a8(obj,param_2);
  *in_FS_OFFSET = uStack_18;
  puStack_10 = &LAB_006be4d1;
  puStack_14 = (undefined1 *)0x6be4c9;
  _TObject_Free(obj);
  return;
}


// --- FUN_006be510  @006be510  body=3586  c=1/0 ---
//   callers: FUN_00706880


undefined4 FUN_006be510(int *param_1)

{
  (**(code **)(*param_1 + 0x30))(param_1," function CurrentStateOwner(): Integer",CurrentStateOwner)
  ;
  (**(code **)(*param_1 + 0x30))(param_1," function CurrentState(): String",CurrentState);
  (**(code **)(*param_1 + 0x30))(param_1,"procedure SwitchTo(const state: String)",SwitchTo);
  (**(code **)(*param_1 + 0x30))(param_1,"procedure ExecuteState(const state: String)",ExecuteState)
  ;
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetValueByName(const name: String): String",GetValueByName);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetValueByName(const name: String; const value: String)",
             SetValueByName);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetFloatValueByName(const name: String): Float",GetFloatValueByName)
  ;
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetFloatValueByName(const name: String; value: Float)",
             SetFloatValueByName);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetIntValueByName(const name: String): Integer",GetIntValueByName);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetIntValueByName(const name: String; value: Integer)",
             SetIntValueByName);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetValidGameObjectHandle(gohandle: Integer): Boolean",
             GetValidGameObjectHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetBoolValueByName(const name: String): Boolean",GetBoolValueByName)
  ;
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetBoolValueByName(const name: String; value: Boolean)",
             SetBoolValueByName);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetValueByIndex(index: Integer): String",GetValueByIndex);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetValueByIndex(index: Integer; const value: String)",
             SetValueByIndex);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetFloatValueByIndex(index: Integer): Float",GetFloatValueByIndex);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetFloatValueByIndex(index: Integer; value: Float)",
             SetFloatValueByIndex);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetIntValueByIndex(index: Integer): Integer",GetIntValueByIndex);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetIntValueByIndex(index: Integer; value: Integer)",
             SetIntValueByIndex);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetBoolValueByIndex(index: Integer): Boolean",GetBoolValueByIndex);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetBoolValueByIndex(index: Integer; value: Boolean)",
             SetBoolValueByIndex);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure DeleteVariableByIndex(index: Integer)",DeleteVariableByIndex);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetIndexByName(const name: String): Integer",GetIndexByName);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetNameByIndex(index: Integer): String",GetNameByIndex);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetNameByIndex(index: Integer; const name: String)",SetNameByIndex);
  (**(code **)(*param_1 + 0x30))(param_1,"procedure SetVarsCount(count: Integer)",SetVarsCount);
  (**(code **)(*param_1 + 0x30))(param_1," function GetVarsCount(): Integer",GetVarsCount);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure ArrayAffineVectorPush(x, y, z: Float)",ArrayAffineVectorPush);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure ArrayAffineVectorPop(var x: Float; var y: Float; var z: Float)",
             ArrayAffineVectorPop);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure ArrayAffineVectorSetValueByIndex(index: Integer; x, y, z: Float)",
             ArrayAffineVectorSetValueByIndex);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure ArrayAffineVectorGetValueByIndex(index: Integer; var x: Float; var y: Float; var z: Float)"
             ,ArrayAffineVectorGetValueByIndex);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure ArrayAffineVectorSwap(index0, index1: Integer)",
             ArrayAffineVectorSwap);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure ArrayAffineVectorSetCount(count: Integer)",ArrayAffineVectorSetCount
            );
  (**(code **)(*param_1 + 0x30))
            (param_1," function ArrayAffineVectorGetCount(): Integer",ArrayAffineVectorGetCount);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure ArrayAffineVectorClear()",ArrayAffineVectorClear);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure ArrayAffineVectorDeleteByRange(index0, index1: Integer)",
             ArrayAffineVectorDeleteByRange);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure ArrayAffineVectorDeleteByIndex(index: Integer)",
             ArrayAffineVectorDeleteByIndex);
  (**(code **)(*param_1 + 0x30))(param_1,"procedure ArrayPushValue(value: Integer)",ArrayPushValue);
  (**(code **)(*param_1 + 0x30))(param_1," function ArrayPopValue(): Integer",ArrayPopValue);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure ArraySetValueByIndex(index: Integer; value: Integer)",
             ArraySetValueByIndex);
  (**(code **)(*param_1 + 0x30))
            (param_1," function ArrayGetValueByIndex(index: Integer): Integer",ArrayGetValueByIndex)
  ;
  (**(code **)(*param_1 + 0x30))
            (param_1," function ArrayGetIndexByValue(value: Integer): Integer",ArrayGetIndexByValue)
  ;
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure ArraySwapValues(index1: Integer; index2: Integer)",ArraySwapValues);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure ArraySetDirectCount(count: Integer)",ArraySetDirectCount);
  (**(code **)(*param_1 + 0x30))(param_1,"procedure ArraySetCount(count: Integer)",ArraySetCount);
  (**(code **)(*param_1 + 0x30))(param_1," function ArrayGetCount(): Integer",ArrayGetCount);
  (**(code **)(*param_1 + 0x30))(param_1,"procedure ArrayClear()",ArrayClear);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure ArrayDeleteItemsByRange(index1: Integer; index2: Integer)",
             ArrayDeleteItemsByRange);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure ArrayDeleteItemByIndex(index: Integer)",ArrayDeleteItemByIndex);
  (**(code **)(*param_1 + 0x30))(param_1,"procedure ArrayFlip()",ArrayFlip);
  (**(code **)(*param_1 + 0x30))(param_1,"procedure ArraySort(grow: Boolean)",ArraySort);
  (**(code **)(*param_1 + 0x30))(param_1,"procedure ClearVariables()",ClearVariables);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetValueExistedByIndex(index: Integer): Boolean",
             GetValueExistedByIndex);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetValueExistedByName(const name: String): Boolean",
             GetValueExistedByName);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure StateMachineClearVariables(const handle: Integer)",
             StateMachineClearVariables);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure StateMachineClear(const handle: Integer)",StateMachineClear);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure StateMachineClearStates(const handle: Integer)",
             StateMachineClearStates);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure StateMachineStateAdd(const handle: Integer; const state: String)",
             StateMachineStateAdd);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure StateMachineStateAddCodeLine(const handle: Integer; const state, codeline: String)"
             ,StateMachineStateAddCodeLine);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure StateMachineLoadFromFile(const handle: Integer; const filename: String)",
             StateMachineLoadFromFile);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetStateMachineFileName(const handle: Integer): String",
             GetStateMachineFileName);
  (**(code **)(*param_1 + 0x30))
            (param_1," function StateMachineLibraryGet(const filename: String): Integer",
             StateMachineLibraryGet);
  (**(code **)(*param_1 + 0x30))
            (param_1," function StateMachineLibraryGetOrAdd(const filename: String): Integer",
             StateMachineLibraryGetOrAdd);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function StateMachineLibraryGetOrAddExt(const filename: String; const compile: Boolean; const compilestate: String): Integer"
             ,StateMachineLibraryGetOrAddExt);
  (**(code **)(*param_1 + 0x30))
            (param_1," function StateMachineCurrentState(const handle: Integer): String",
             StateMachineCurrentState);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure StateMachineSwitchTo(const handle: Integer; const state: String)",
             StateMachineSwitchTo);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure StateMachineExecuteState(const handle: Integer; const state: String; const taghandle: Integer)"
             ,StateMachineExecuteState);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function StateMachineGetValueByName(const handle: Integer; const name: String): String"
             ,StateMachineGetValueByName);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure StateMachineSetValueByName(const handle: Integer; const name: String; const value: String)"
             ,StateMachineSetValueByName);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function StateMachineGetFloatValueByName(const handle: Integer; const name: String): Float"
             ,StateMachineGetFloatValueByName);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure StateMachineSetFloatValueByName(const handle: Integer; const name: String; value: Float)"
             ,StateMachineSetFloatValueByName);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function StateMachineGetIntValueByName(const handle: Integer; const name: String): Integer"
             ,StateMachineGetIntValueByName);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure StateMachineSetIntValueByName(const handle: Integer; const name: String; value: Integer)"
             ,StateMachineSetIntValueByName);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function StateMachineGetBoolValueByName(const handle: Integer; const name: String): Boolean"
             ,StateMachineGetBoolValueByName);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure StateMachineSetBoolValueByName(const handle: Integer; const name: String; value: Boolean)"
             ,StateMachineSetBoolValueByName);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function StateMachineGetValueByIndex(const handle: Integer; const index: Integer): String"
             ,StateMachineGetValueByIndex);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure StateMachineSetValueByIndex(const handle: Integer; const index: Integer; const value: String)"
             ,StateMachineSetValueByIndex);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function StateMachineGetFloatValueByIndex(const handle: Integer; const index: Integer): Float"
             ,StateMachineGetFloatValueByIndex);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure StateMachineSetFloatValueByIndex(const handle: Integer; const index: Integer; value: Float)"
             ,StateMachineSetFloatValueByIndex);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function StateMachineGetIntValueByIndex(const handle: Integer; const index: Integer): Integer"
             ,StateMachineGetIntValueByIndex);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure StateMachineSetIntValueByIndex(const handle: Integer; const index: Integer; value: Integer)"
             ,StateMachineSetIntValueByIndex);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function StateMachineGetBoolValueByIndex(const handle: Integer; const index: Integer): Boolean"
             ,StateMachineGetBoolValueByIndex);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure StateMachineSetBoolValueByIndex(const handle: Integer; const index: Integer; value: Boolean)"
             ,StateMachineSetBoolValueByIndex);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure StateMachineDeleteVariableByIndex(const handle: Integer; const index: Integer)"
             ,StateMachineDeleteVariableByIndex);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function StateMachineGetIndexByName(const handle: Integer; const name: String): Integer"
             ,StateMachineGetIndexByName);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function StateMachineGetNameByIndex(const handle: Integer; const index: Integer): String"
             ,StateMachineGetNameByIndex);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure StateMachineSetNameByIndex(const handle: Integer; const index: Integer; const name: String)"
             ,StateMachineSetNameByIndex);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure StateMachineSetVarsCount(const handle: Integer; const count: Integer)",
             StateMachineSetVarsCount);
  (**(code **)(*param_1 + 0x30))
            (param_1," function StateMachineGetVarsCount(const handle: Integer): Integer",
             StateMachineGetVarsCount);
  (**(code **)(*param_1 + 0x30))
            (param_1," function StateMachineGetFileScript(const handle: Integer): String",
             StateMachineGetFileScript);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetCurrentStateMachineHandle(): Integer",
             GetCurrentStateMachineHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1," function StateMachineLibraryInstrMD5Checksum(): string",
             StateMachineLibraryInstrMD5Checksum);
  (**(code **)(*param_1 + 0x30))
            (param_1," function StateMachineLibraryCodeMD5Checksum(): string",
             StateMachineLibraryCodeMD5Checksum);
  (**(code **)(*param_1 + 0x30))
            (param_1," function StateMachineLibraryInstrSize(): Integer",
             StateMachineLibraryInstrSize);
  (**(code **)(*param_1 + 0x30))
            (param_1," function StateMachineLibraryCodeSize(): Integer",StateMachineLibraryCodeSize)
  ;
  (**(code **)(*param_1 + 0x30))
            (param_1," function StateMachineGlobalInstrSize(): Integer",StateMachineGlobalInstrSize)
  ;
  (**(code **)(*param_1 + 0x30))
            (param_1," function StateMachineGlobalCodeSize(): Integer",StateMachineGlobalCodeSize);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure StateMachineLibraryCompile()",StateMachineLibraryCompile);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure StateMachineLibraryFlush()",StateMachineLibraryFlush);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure StateMachineLoadGlobal()",StateMachineLoadGlobal);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure StateMachineReloadGlobal()",StateMachineReloadGlobal);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure StateMachineGlobalVariablesSaveToParser(const handle: Integer; const justkey: String; const excludeprivate, addchild: Boolean)"
             ,StateMachineGlobalVariablesSaveToParser);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure StateMachineGlobalVariablesLoadFromParser(const handle: Integer; const justkey: String; const excludeprivate, findkey: Boolean)"
             ,StateMachineGlobalVariablesLoadFromParser);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure StateMachineGlobalVariablesLoadFromStack(const statemachinehandle: Integer; const keyclass, keyvar: String)"
             ,StateMachineGlobalVariablesLoadFromStack);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure StateMachineGlobalVariablesSaveToStack(const statemachinehandle: Integer; const keyclass, keyvar: String)"
             ,StateMachineGlobalVariablesSaveToStack);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetAddrFunction(const func: String): Integer",GetAddrFunction);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetAddrGlobal(const keyclass, keyvar: String): Integer",
             GetAddrGlobal);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetAddrInteger(var v: Integer): Integer",GetAddrInteger);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetAddrFloat(var v: Float): Integer",GetAddrFloat);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetAddrString(var v: String): Integer",GetAddrString);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetAddrBoolean(var v: Boolean): Integer",GetAddrBoolean);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetAddrPointer(var v: Pointer): Integer",GetAddrPointer);
  (**(code **)(*param_1 + 0x30))(param_1," function GetAddrByte(var v: Byte): Integer",GetAddrByte);
  (**(code **)(*param_1 + 0x30))(param_1," function GetAddrChar(var v: Char): Integer",GetAddrChar);
  (**(code **)(*param_1 + 0x30))(param_1," function GetAddrWord(var v: Word): Integer",GetAddrWord);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetPtrFunction(const func: String): Pointer",GetPtrFunction);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetPtrGlobal(const keyclass, keyvar: String): Pointer",GetPtrGlobal)
  ;
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetPtrInteger(var v: Integer): Pointer",GetPtrInteger);
  (**(code **)(*param_1 + 0x30))(param_1," function GetPtrFloat(var v: Float): Pointer",GetPtrFloat)
  ;
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetPtrString(var v: String): Pointer",GetPtrString);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetPtrBoolean(var v: Boolean): Pointer",GetPtrBoolean);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetPtrPointer(var v: Pointer): Pointer",GetPtrPointer);
  (**(code **)(*param_1 + 0x30))(param_1," function GetPtrByte(var v: Byte): Pointer",GetPtrByte);
  (**(code **)(*param_1 + 0x30))(param_1," function GetPtrChar(var v: Char): Pointer",GetPtrChar);
  (**(code **)(*param_1 + 0x30))(param_1," function GetPtrWord(var v: Word): Pointer",GetPtrWord);
  (**(code **)(*param_1 + 0x30))
            (param_1," function AddrToPointer(const addr: Integer): Pointer",AddrToPointer);
  (**(code **)(*param_1 + 0x30))
            (param_1," function PointerToAddr(const p: Pointer): Integer",PointerToAddr);
  (**(code **)(*param_1 + 0x30))(param_1,"procedure GetMem(var p: Pointer; size: Integer)",GetMem);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure ReallocMem(var p: Pointer; size: Integer)",ReallocMem);
  (**(code **)(*param_1 + 0x30))(param_1,"procedure FreeMem(const p: Pointer)",FreeMem);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure MoveMem(const source: Pointer; var dest: Pointer; count: Integer)",
             MoveMem);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure FillMem(var p: Pointer; size, val: Integer)",FillMem);
  (**(code **)(*param_1 + 0x30))(param_1," function Assigned(const p: Pointer): Boolean",Assigned);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure StateMachineRegisterUnitsToLog(funcs, consts, vars, types: Boolean)"
             ,StateMachineRegisterUnitsToLog);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure StateMachineReloadScript(const filescript: String)",
             StateMachineReloadScript);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure StateMachineReloadLibrary",StateMachineReloadLibrary);
  (**(code **)(*param_1 + 0x30))(param_1,"procedure StateMachineReloadGUI",StateMachineReloadGUI);
  (**(code **)(*param_1 + 0x30))(param_1,"procedure EvaluateCode(const code: String)",EvaluateCode);
  (**(code **)(*param_1 + 0x30))
            (param_1," function EvaluateFile(const filename: String): Boolean",EvaluateFile);
  (**(code **)(*param_1 + 0x30))
            (param_1," function EvaluateCodeThread(const code: String): Boolean",EvaluateCodeThread)
  ;
  (**(code **)(*param_1 + 0x30))
            (param_1," function EvaluateFileThread(const filename: String): Boolean",
             EvaluateFileThread);
  (**(code **)(*param_1 + 0x30))(param_1,"procedure LockThreadAcquire",LockThreadAcquire);
  (**(code **)(*param_1 + 0x30))(param_1,"procedure LockThreadRelease",LockThreadRelease);
  (**(code **)(*param_1 + 0x30))
            (param_1," function RefreshFileList(const path: String): Integer",RefreshFileList);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetFileListNameByIndex(const index: Integer): String",
             GetFileListNameByIndex);
  (**(code **)(*param_1 + 0x30))
            (param_1," function StateMachineGetMapSMHandle: Integer",StateMachineGetMapSMHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1," function StateMachineGetGUISMHandle: Integer",StateMachineGetGUISMHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1," function StateMachineGetGrpSMHandle(const racename: String): Integer",
             StateMachineGetGrpSMHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1," function StateMachineGetPlrSMHandle(const racename: String): Integer",
             StateMachineGetPlrSMHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function StateMachineGetObjSMHandle(const racename, basename: String): Integer",
             StateMachineGetObjSMHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function StateMachineGetGrpSMHandleByRaceInd(const raceind: Integer): Integer",
             StateMachineGetGrpSMHandleByRaceInd);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function StateMachineGetPlrSMHandleByRaceInd(const raceind: Integer): Integer",
             StateMachineGetPlrSMHandleByRaceInd);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function StateMachineGetObjSMHandleByRaceInd(const raceind: Integer; const basename: String): Integer"
             ,StateMachineGetObjSMHandleByRaceInd);
  (**(code **)(*param_1 + 0x30))
            (param_1," function StateMachineGetOwnerHndByHandle(const smhnd: Integer): Integer",
             StateMachineGetOwnerHndByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function StateMachineGetStateNameByInd(const smhnd, stateind: Integer): String",
             StateMachineGetStateNameByInd);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function StateMachineGetStateIndByName(const smhnd: Integer; const statename: String): Integer"
             ,StateMachineGetStateIndByName);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function StateMachineGetStateHndByInd(const smhnd, stateind: Integer): Integer",
             StateMachineGetStateHndByInd);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function StateMachineGetStateHndByName(const smhnd: Integer; const statename: String): Integer"
             ,StateMachineGetStateHndByName);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure StateMachineExecuteByInd(const smhnd, stateind: Integer)",
             StateMachineExecuteByInd);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure StateExecuteByHnd(const smhnd, statehnd: Integer)",StateExecuteByHnd
            );
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure StateExecuteTagByHnd(const smhnd, statehnd, taghandle: Integer)",
             StateExecuteTagByHnd);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure StateDirectExecuteByHnd(const smhnd, statehnd: Integer)",
             StateDirectExecuteByHnd);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure StateDirectExecuteTagByHnd(const smhnd, statehnd, taghandle: Integer)",
             StateDirectExecuteTagByHnd);
  (**(code **)(*param_1 + 0x30))
            (param_1," function StateMachineGetArgsCount(const smhnd: Integer): Integer",
             StateMachineGetArgsCount);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function StateMachineGetArgIndByKey(const smhnd: Integer; const key: String; const size: Integer): Integer"
             ,StateMachineGetArgIndByKey);
  (**(code **)(*param_1 + 0x30))
            (param_1," function StateMachineGetArgKeyByInd(const smhnd, argind: Integer): String",
             StateMachineGetArgKeyByInd);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure StateMachineGetArgInfoByInd(const smhnd, argind: Integer; var key: String; var size: Integer; var typ: String; var enbl: Boolean)"
             ,StateMachineGetArgInfoByInd);
  (**(code **)(*param_1 + 0x30))
            (param_1," function StateMachineGetArgDataByInd(const smhnd, argind: Integer): Pointer",
             StateMachineGetArgDataByInd);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure StateMachineSetArgDataByInd(const smhnd, argind: Integer; data: Pointer)",
             StateMachineSetArgDataByInd);
  (**(code **)(*param_1 + 0x30))
            (param_1," function StateGetArgsCount(const statehnd: Integer): Integer",
             StateGetArgsCount);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function StateGetArgIndByKey(const statehnd: Integer; const key: String; const size: Integer): Integer"
             ,StateGetArgIndByKey);
  (**(code **)(*param_1 + 0x30))
            (param_1," function StateGetArgKeyByInd(const statehnd, argind: Integer): String",
             StateGetArgKeyByInd);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure StateGetArgInfoByInd(const statehnd, argind: Integer; var key: String; var size: Integer; var typ: String; var enbl: Boolean)"
             ,StateGetArgInfoByInd);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function StateGetArgDataByInd(const smhnd, statehnd, argind: Integer): Pointer",
             StateGetArgDataByInd);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure StateSetArgDataByInd(const smhnd, statehnd, argind: Integer; data: Pointer)"
             ,StateSetArgDataByInd);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetStateOwnerStateMachineHandle(const statehnd: Integer): Integer",
             GetStateOwnerStateMachineHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetGameObjectStateMachineHandle(const gohnd: Integer): Integer",
             GetGameObjectStateMachineHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetGroupStateMachineHandle(const grhnd: Integer): Integer",
             GetGroupStateMachineHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetPlayerStateMachineHandle(const plhnd: Integer): Integer",
             GetPlayerStateMachineHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetCurrentStateHandle: Integer",GetCurrentStateHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetCurrentStateName: String",GetCurrentStateName);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetCurrentStateIndex: Integer",GetCurrentStateIndex);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetCurrentStateFileName: String",GetCurrentStateFileName);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetCurrentStateMachineFileName: String",
             GetCurrentStateMachineFileName);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetCurrentStateIsUsedFile: Boolean",GetCurrentStateIsUsedFile);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetCurrentStateUsedFileName: String",GetCurrentStateUsedFileName);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetTagObjectByStateMachine(const smhnd: Integer): Integer",
             GetTagObjectByStateMachine);
  (**(code **)(*param_1 + 0x30))
            (param_1," function CreateTypeBase(const typ: Pointer): Pointer",CreateTypeBase);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure DestroyTypeBase(const typ: Pointer; var addr: Pointer)",
             DestroyTypeBase);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure ConstructorTypeBase(const typ, addr: Pointer)",ConstructorTypeBase);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure DestructorTypeBase(const typ, addr: Pointer)",DestructorTypeBase);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetTypeNameByTypeBase(const typ: Pointer): String",
             GetTypeNameByTypeBase);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function GetTypeBaseByTypeName(const typnam: String; const findinserialtypes: Boolean): Pointer"
             ,GetTypeBaseByTypeName);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function GetStreamSizeTypeBase(const typ, addr: Pointer; const nam: String; const sm: Integer; useproc: boolean): Integer"
             ,GetStreamSizeTypeBase);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure SaveStreamTypeBase(const fs: Integer; const typ, addr: Pointer; const nam: String; const sm: Integer; useproc: boolean)"
             ,SaveStreamTypeBase);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure LoadStreamTypeBase(const fs: Integer; const typ, addr: Pointer; const nam: String; const sm: Integer; useproc: boolean)"
             ,LoadStreamTypeBase);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure MergeStreamTypeBase(const fs: Integer; const typdst, addr: Pointer; const nam: String; const sm: Integer; useproc: boolean; const typsrc: Pointer; const compared: boolean)"
             ,MergeStreamTypeBase);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure SeekStreamTypeBase(const fs: Integer; const typ: Pointer; const nam: String; const sm: Integer; useproc: boolean)"
             ,SeekStreamTypeBase);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function DScriptIsSameTypeBase(const typ1, typ2: Pointer; const compared: Boolean): Boolean"
             ,DScriptIsSameTypeBase);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure DScriptAssignDataTypeBase(const typsrc, typdst, addrsrc, addrdst: Pointer; const compared: Boolean)"
             ,DScriptAssignDataTypeBase);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SaveClassToFile(const filename, classname: String)",SaveClassToFile)
  ;
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure MachineLibrarySaveSerialsToFile(const filename: String)",
             MachineLibrarySaveSerialsToFile);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure MachineLibraryToSerialTypes(const clean: Boolean)",
             MachineLibraryToSerialTypes);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SerializedToSerialTypes(const clean: Boolean)",
             SerializedToSerialTypes);
  (**(code **)(*param_1 + 0x30))(param_1,"procedure CleanSerialTypes",CleanSerialTypes);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure ArgumentsToSerialTypes(const smhnd: Integer)",ArgumentsToSerialTypes
            );
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SaveSerialToParser(const parserhnd: Integer; clean: Boolean)",
             SaveSerialToParser);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure LoadSerialFromParser(const parserhnd: Integer; clean: Boolean)",
             LoadSerialFromParser);
  (**(code **)(*param_1 + 0x30))(param_1," function SizeOfSerialTypes: Integer",SizeOfSerialTypes);
  (**(code **)(*param_1 + 0x34))(param_1,"nil=0");
  (**(code **)(*param_1 + 0x34))(param_1,"null=0");
  return 1;
}


