// =============================================================== //
// Bucket: snd
// Functions: 71
// =============================================================== //
//
// Table of contents:
//   AddSndAmbientThreadSound                                     @ 006bb510  body=31, callers=0
//   GetSndAmbientThreadCurrentRange                              @ 006bb774  body=25, callers=0
//   GetSndAmbientThreadHandleByName                              @ 006bb4e4  body=43, callers=0
//   GetSndAmbientThreadLoop                                      @ 006bb650  body=21, callers=0
//   GetSndAmbientThreadMute                                      @ 006bb620  body=21, callers=0
//   GetSndAmbientThreadPause                                     @ 006bb5f0  body=21, callers=0
//   GetSndAmbientThreadPriority                                  @ 006bb5c0  body=21, callers=0
//   GetSndAmbientThreadRanges                                    @ 006bb754  body=30, callers=0
//   GetSndAmbientThreadSetPlaying                                @ 006bb4d0  body=19, callers=0
//   GetSndAmbientThreadSoundDelay                                @ 006bb6e8  body=32, callers=0
//   GetSndAmbientThreadSoundFrequency                            @ 006bb6b8  body=21, callers=0
//   GetSndAmbientThreadSoundHandleByIndex                        @ 006bb550  body=31, callers=0
//   GetSndAmbientThreadSoundHandleByName                         @ 006bb530  body=31, callers=0
//   GetSndAmbientThreadSoundVolume                               @ 006bb680  body=32, callers=0
//   GetSndAmbientThreadUseRanges                                 @ 006bb720  body=21, callers=0
//   GetSndSoundConeOutsideVolume                                 @ 006bbcb0  body=35, callers=0
//   GetSndSoundFrequency                                         @ 006bb914  body=24, callers=0
//   GetSndSoundGroup                                             @ 006bbad4  body=24, callers=0
//   GetSndSoundInsideConeAngle                                   @ 006bbc30  body=35, callers=0
//   GetSndSoundKillSndOutRad                                     @ 006bbcf0  body=24, callers=0
//   GetSndSoundLoop                                              @ 006bba6c  body=28, callers=0
//   GetSndSoundMaxDist                                           @ 006bbbf0  body=35, callers=0
//   GetSndSoundMaxRadius                                         @ 006bbb70  body=35, callers=0
//   GetSndSoundMinDist                                           @ 006bbbb0  body=35, callers=0
//   GetSndSoundMute                                              @ 006bb9f4  body=21, callers=0
//   GetSndSoundOutsideConeAngle                                  @ 006bbc70  body=35, callers=0
//   GetSndSoundPause                                             @ 006bba24  body=21, callers=0
//   GetSndSoundPlaying                                           @ 006bb9dc  body=23, callers=0
//   GetSndSoundPriority                                          @ 006bbaa4  body=24, callers=0
//   GetSndSoundRadius                                            @ 006bbb4c  body=35, callers=0
//   GetSndSoundRandomOffset                                      @ 006bbd24  body=24, callers=0
//   GetSndSoundSourceName                                        @ 006bb964  body=43, callers=0
//   GetSndSoundVolume                                            @ 006bb8d4  body=35, callers=0
//   SetSndAmbientThreadActiveSoundByName                         @ 006bb570  body=54, callers=0
//   SetSndAmbientThreadCurrentRange                              @ 006bb790  body=20, callers=0
//   SetSndAmbientThreadLoop                                      @ 006bb638  body=22, callers=0
//   SetSndAmbientThreadMute                                      @ 006bb608  body=22, callers=0
//   SetSndAmbientThreadPause                                     @ 006bb5d8  body=22, callers=0
//   SetSndAmbientThreadPriority                                  @ 006bb5a8  body=22, callers=0
//   SetSndAmbientThreadRanges                                    @ 006bb738  body=26, callers=0
//   SetSndAmbientThreadResetCurrentDelay                         @ 006bb7bc  body=19, callers=0
//   SetSndAmbientThreadSetPlaying                                @ 006bb3c0  body=26, callers=0
//   SetSndAmbientThreadSetPlayingFade                            @ 006bb3dc  body=78, callers=0
//   SetSndAmbientThreadSetPlayingFade2                           @ 006bb430  body=156, callers=0
//   SetSndAmbientThreadSoundDelay                                @ 006bb6d0  body=22, callers=0
//   SetSndAmbientThreadSoundFrequency                            @ 006bb6a0  body=22, callers=0
//   SetSndAmbientThreadSoundVolume                               @ 006bb668  body=22, callers=0
//   SetSndAmbientThreadUseRanges                                 @ 006bb708  body=22, callers=0
//   SetSndSoundConeOutsideVolume                                 @ 006bbc94  body=25, callers=0
//   SetSndSoundFadePlaying                                       @ 006bb990  body=46, callers=0
//   SetSndSoundFrequency                                         @ 006bb8f8  body=25, callers=0
//   SetSndSoundGroup                                             @ 006bbabc  body=23, callers=0
//   SetSndSoundInsideConeAngle                                   @ 006bbc14  body=25, callers=0
//   SetSndSoundKillSndOutRad                                     @ 006bbcd4  body=25, callers=0
//   SetSndSoundLoop                                              @ 006bba3c  body=48, callers=0
//   SetSndSoundMaxDist                                           @ 006bbbd4  body=25, callers=0
//   SetSndSoundMaxRadius                                         @ 006bbb08  body=25, callers=0
//   SetSndSoundMinDist                                           @ 006bbb94  body=25, callers=0
//   SetSndSoundMute                                              @ 006bb7a4  body=22, callers=0
//   SetSndSoundOutsideConeAngle                                  @ 006bbc54  body=25, callers=0
//   SetSndSoundPause                                             @ 006bba0c  body=22, callers=0
//   SetSndSoundPlaying                                           @ 006bb9c0  body=26, callers=0
//   SetSndSoundPriority                                          @ 006bba88  body=25, callers=0
//   SetSndSoundRadius                                            @ 006bbaec  body=25, callers=0
//   SetSndSoundRadiuses                                          @ 006bbb24  body=38, callers=0
//   SetSndSoundRandomOffset                                      @ 006bbd08  body=25, callers=0
//   SetSndSoundSourceName                                        @ 006bb92c  body=53, callers=0
//   SetSndSoundVolume                                            @ 006bb8b8  body=25, callers=0
//   SndGetOrCreateAmbientThread                                  @ 006bb324  body=71, callers=0
//   SndGetOrCreateSound                                          @ 006bb7d0  body=129, callers=0
//   SndRemoveSound                                               @ 006bb854  body=98, callers=0
//
// =============================================================== //

// ====================================================================== //
// addr:      006bb510
// name:      AddSndAmbientThreadSound
// signature: DWS-native: function AddSndAmbientThreadSound(const name: String; thread: Integer): Integer
// body_size: 31
// callers (0): (none)
// callees (1): FUN_00834f70
// ====================================================================== //


/* DWS-native: function AddSndAmbientThreadSound(const name: String; thread: Integer): Integer */

int __stdcall AddSndAmbientThreadSound(char *name,int thread)

{
  int iVar1;
  
  if (thread == 0) {
    iVar1 = 0;
  }
  else {
    iVar1 = FUN_00834f70(*(undefined4 *)(thread + 8),name);
  }
  return iVar1;
}


// ====================================================================== //
// addr:      006bb774
// name:      GetSndAmbientThreadCurrentRange
// signature: DWS-native: function GetSndAmbientThreadCurrentRange(thread: Integer): Integer
// body_size: 25
// callers (0): (none)
// callees (0): (none)
// ====================================================================== //


/* DWS-native: function GetSndAmbientThreadCurrentRange(thread: Integer): Integer */

int __stdcall GetSndAmbientThreadCurrentRange(int thread)

{
  uint uVar1;
  
  if (thread == 0) {
    uVar1 = 0xff;
  }
  else {
    uVar1 = (uint)*(byte *)(thread + 0x39);
  }
  return uVar1;
}


// ====================================================================== //
// addr:      006bb4e4
// name:      GetSndAmbientThreadHandleByName
// signature: DWS-native: function GetSndAmbientThreadHandleByName(const name: String): Integer
// body_size: 43
// callers (0): (none)
// callees (3): FUN_007102a4, FUN_00836294, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetSndAmbientThreadHandleByName(const name: String): Integer */

int __stdcall GetSndAmbientThreadHandleByName(char *name)

{
  int iVar1;
  undefined4 uVar2;
  
  iVar1 = GetDMScriptRoot();
  if (*(int *)(iVar1 + 0x4c) == 0) {
    iVar1 = 0;
  }
  else {
    iVar1 = GetDMScriptRoot();
    uVar2 = FUN_007102a4(*(undefined4 *)(iVar1 + 0x4c));
    iVar1 = FUN_00836294(uVar2,name);
  }
  return iVar1;
}


// ====================================================================== //
// addr:      006bb650
// name:      GetSndAmbientThreadLoop
// signature: DWS-native: function GetSndAmbientThreadLoop(thread: Integer): Boolean
// body_size: 21
// callers (0): (none)
// callees (0): (none)
// ====================================================================== //


/* DWS-native: function GetSndAmbientThreadLoop(thread: Integer): Boolean */

bool __stdcall GetSndAmbientThreadLoop(int thread)

{
  undefined1 uVar1;
  
  if (thread == 0) {
    uVar1 = 0;
  }
  else {
    uVar1 = *(undefined1 *)(thread + 0x13);
  }
  return (bool)uVar1;
}


// ====================================================================== //
// addr:      006bb620
// name:      GetSndAmbientThreadMute
// signature: DWS-native: function GetSndAmbientThreadMute(thread: Integer): Boolean
// body_size: 21
// callers (0): (none)
// callees (0): (none)
// ====================================================================== //


/* DWS-native: function GetSndAmbientThreadMute(thread: Integer): Boolean */

bool __stdcall GetSndAmbientThreadMute(int thread)

{
  undefined1 uVar1;
  
  if (thread == 0) {
    uVar1 = 0;
  }
  else {
    uVar1 = *(undefined1 *)(thread + 0x11);
  }
  return (bool)uVar1;
}


// ====================================================================== //
// addr:      006bb5f0
// name:      GetSndAmbientThreadPause
// signature: DWS-native: function GetSndAmbientThreadPause(thread: Integer): Boolean
// body_size: 21
// callers (0): (none)
// callees (0): (none)
// ====================================================================== //


/* DWS-native: function GetSndAmbientThreadPause(thread: Integer): Boolean */

bool __stdcall GetSndAmbientThreadPause(int thread)

{
  undefined1 uVar1;
  
  if (thread == 0) {
    uVar1 = 0;
  }
  else {
    uVar1 = *(undefined1 *)(thread + 0x12);
  }
  return (bool)uVar1;
}


// ====================================================================== //
// addr:      006bb5c0
// name:      GetSndAmbientThreadPriority
// signature: DWS-native: function GetSndAmbientThreadPriority(thread: Integer): Integer
// body_size: 21
// callers (0): (none)
// callees (0): (none)
// ====================================================================== //


/* DWS-native: function GetSndAmbientThreadPriority(thread: Integer): Integer */

int __stdcall GetSndAmbientThreadPriority(int thread)

{
  int iVar1;
  
  if (thread == 0) {
    iVar1 = 0;
  }
  else {
    iVar1 = *(int *)(thread + 0x14);
  }
  return iVar1;
}


// ====================================================================== //
// addr:      006bb754
// name:      GetSndAmbientThreadRanges
// signature: DWS-native: procedure GetSndAmbientThreadRanges(thread: Integer; var low: Float; var high: Float)
// body_size: 30
// callers (0): (none)
// callees (0): (none)
// ====================================================================== //


/* DWS-native: procedure GetSndAmbientThreadRanges(thread: Integer; var low: Float; var high: Float)
    */

void __stdcall GetSndAmbientThreadRanges(int thread,float *low,float *high)

{
  if (thread != 0) {
    *low = *(float *)(thread + 0x30);
    *high = *(float *)(thread + 0x34);
  }
  return;
}


// ====================================================================== //
// addr:      006bb4d0
// name:      GetSndAmbientThreadSetPlaying
// signature: DWS-native: function GetSndAmbientThreadSetPlaying(thread: Integer): Boolean
// body_size: 19
// callers (0): (none)
// callees (0): (none)
// ====================================================================== //


/* DWS-native: function GetSndAmbientThreadSetPlaying(thread: Integer): Boolean */

bool __stdcall GetSndAmbientThreadSetPlaying(int thread)

{
  undefined1 in_DL;
  
  if (thread != 0) {
    in_DL = *(undefined1 *)(thread + 0x10);
  }
  return (bool)in_DL;
}


// ====================================================================== //
// addr:      006bb6e8
// name:      GetSndAmbientThreadSoundDelay
// signature: DWS-native: function GetSndAmbientThreadSoundDelay(threadsound: Integer): Float
// body_size: 32
// callers (0): (none)
// callees (0): (none)
// ====================================================================== //


/* DWS-native: function GetSndAmbientThreadSoundDelay(threadsound: Integer): Float */

float __stdcall GetSndAmbientThreadSoundDelay(int threadsound)

{
  float fVar1;
  
  if (threadsound == 0) {
    fVar1 = 0.0;
  }
  else {
    fVar1 = *(float *)(threadsound + 0x14);
  }
  return fVar1;
}


// ====================================================================== //
// addr:      006bb6b8
// name:      GetSndAmbientThreadSoundFrequency
// signature: DWS-native: function GetSndAmbientThreadSoundFrequency(threadsound: Integer): Integer
// body_size: 21
// callers (0): (none)
// callees (0): (none)
// ====================================================================== //


/* DWS-native: function GetSndAmbientThreadSoundFrequency(threadsound: Integer): Integer */

int __stdcall GetSndAmbientThreadSoundFrequency(int threadsound)

{
  int iVar1;
  
  if (threadsound == 0) {
    iVar1 = 0;
  }
  else {
    iVar1 = *(int *)(threadsound + 0x1c);
  }
  return iVar1;
}


// ====================================================================== //
// addr:      006bb550
// name:      GetSndAmbientThreadSoundHandleByIndex
// signature: DWS-native: function GetSndAmbientThreadSoundHandleByIndex(index: Integer; thread: Integer): Integer
// body_size: 31
// callers (0): (none)
// callees (1): FUN_00834e0c
// ====================================================================== //


/* DWS-native: function GetSndAmbientThreadSoundHandleByIndex(index: Integer; thread: Integer):
   Integer */

int __stdcall GetSndAmbientThreadSoundHandleByIndex(int index,int thread)

{
  int iVar1;
  
  if (thread == 0) {
    iVar1 = 0;
  }
  else {
    iVar1 = FUN_00834e0c(*(undefined4 *)(thread + 8),index);
  }
  return iVar1;
}


// ====================================================================== //
// addr:      006bb530
// name:      GetSndAmbientThreadSoundHandleByName
// signature: DWS-native: function GetSndAmbientThreadSoundHandleByName(const name: String; thread: Integer): Integer
// body_size: 31
// callers (0): (none)
// callees (1): FUN_00834e34
// ====================================================================== //


/* DWS-native: function GetSndAmbientThreadSoundHandleByName(const name: String; thread: Integer):
   Integer */

int __stdcall GetSndAmbientThreadSoundHandleByName(char *name,int thread)

{
  int iVar1;
  
  if (thread == 0) {
    iVar1 = 0;
  }
  else {
    iVar1 = FUN_00834e34(*(undefined4 *)(thread + 8),name);
  }
  return iVar1;
}


// ====================================================================== //
// addr:      006bb680
// name:      GetSndAmbientThreadSoundVolume
// signature: DWS-native: function GetSndAmbientThreadSoundVolume(threadsound: Integer): Float
// body_size: 32
// callers (0): (none)
// callees (0): (none)
// ====================================================================== //


/* DWS-native: function GetSndAmbientThreadSoundVolume(threadsound: Integer): Float */

float __stdcall GetSndAmbientThreadSoundVolume(int threadsound)

{
  float fVar1;
  
  if (threadsound == 0) {
    fVar1 = 0.0;
  }
  else {
    fVar1 = *(float *)(threadsound + 0x18);
  }
  return fVar1;
}


// ====================================================================== //
// addr:      006bb720
// name:      GetSndAmbientThreadUseRanges
// signature: DWS-native: function GetSndAmbientThreadUseRanges(thread: Integer): Boolean
// body_size: 21
// callers (0): (none)
// callees (0): (none)
// ====================================================================== //


/* DWS-native: function GetSndAmbientThreadUseRanges(thread: Integer): Boolean */

bool __stdcall GetSndAmbientThreadUseRanges(int thread)

{
  undefined1 uVar1;
  
  if (thread == 0) {
    uVar1 = 0;
  }
  else {
    uVar1 = *(undefined1 *)(thread + 0x38);
  }
  return (bool)uVar1;
}


// ====================================================================== //
// addr:      006bbcb0
// name:      GetSndSoundConeOutsideVolume
// signature: DWS-native: function GetSndSoundConeOutsideVolume(sound: Integer): Float
// body_size: 35
// callers (0): (none)
// callees (0): (none)
// ====================================================================== //


/* DWS-native: function GetSndSoundConeOutsideVolume(sound: Integer): Float */

float __stdcall GetSndSoundConeOutsideVolume(int sound)

{
  float fVar1;
  
  if (sound == 0) {
    fVar1 = 0.0;
  }
  else {
    fVar1 = *(float *)(*(int *)(sound + 0x18) + 0x30);
  }
  return fVar1;
}


// ====================================================================== //
// addr:      006bb914
// name:      GetSndSoundFrequency
// signature: DWS-native: function GetSndSoundFrequency(sound: Integer): Integer
// body_size: 24
// callers (0): (none)
// callees (0): (none)
// ====================================================================== //


/* DWS-native: function GetSndSoundFrequency(sound: Integer): Integer */

int __stdcall GetSndSoundFrequency(int sound)

{
  int iVar1;
  
  if (sound == 0) {
    iVar1 = 0;
  }
  else {
    iVar1 = *(int *)(*(int *)(sound + 0x18) + 0x48);
  }
  return iVar1;
}


// ====================================================================== //
// addr:      006bbad4
// name:      GetSndSoundGroup
// signature: DWS-native: function GetSndSoundGroup(sound: Integer): Integer
// body_size: 24
// callers (0): (none)
// callees (0): (none)
// ====================================================================== //


/* DWS-native: function GetSndSoundGroup(sound: Integer): Integer */

int __stdcall GetSndSoundGroup(int sound)

{
  int iVar1;
  
  if (sound == 0) {
    iVar1 = 0;
  }
  else {
    iVar1 = *(int *)(*(int *)(sound + 0x18) + 0x14);
  }
  return iVar1;
}


// ====================================================================== //
// addr:      006bbc30
// name:      GetSndSoundInsideConeAngle
// signature: DWS-native: function GetSndSoundInsideConeAngle(sound: Integer): Float
// body_size: 35
// callers (0): (none)
// callees (0): (none)
// ====================================================================== //


/* DWS-native: function GetSndSoundInsideConeAngle(sound: Integer): Float */

float __stdcall GetSndSoundInsideConeAngle(int sound)

{
  float fVar1;
  
  if (sound == 0) {
    fVar1 = 0.0;
  }
  else {
    fVar1 = *(float *)(*(int *)(sound + 0x18) + 0x28);
  }
  return fVar1;
}


// ====================================================================== //
// addr:      006bbcf0
// name:      GetSndSoundKillSndOutRad
// signature: DWS-native: function GetSndSoundKillSndOutRad(sound: Integer): Boolean
// body_size: 24
// callers (0): (none)
// callees (0): (none)
// ====================================================================== //


/* DWS-native: function GetSndSoundKillSndOutRad(sound: Integer): Boolean */

bool __stdcall GetSndSoundKillSndOutRad(int sound)

{
  undefined1 uVar1;
  
  if (sound == 0) {
    uVar1 = 0;
  }
  else {
    uVar1 = *(undefined1 *)(*(int *)(sound + 0x18) + 0xc);
  }
  return (bool)uVar1;
}


// ====================================================================== //
// addr:      006bba6c
// name:      GetSndSoundLoop
// signature: DWS-native: function GetSndSoundLoop(sound: Integer): Boolean
// body_size: 28
// callers (0): (none)
// callees (0): (none)
// ====================================================================== //


/* DWS-native: function GetSndSoundLoop(sound: Integer): Boolean */

bool __stdcall GetSndSoundLoop(int sound)

{
  bool bVar1;
  
  if (sound == 0) {
    bVar1 = false;
  }
  else {
    bVar1 = 1 < *(int *)(*(int *)(sound + 0x18) + 0x44);
  }
  return bVar1;
}


// ====================================================================== //
// addr:      006bbbf0
// name:      GetSndSoundMaxDist
// signature: DWS-native: function GetSndSoundMaxDist(sound: Integer): Float
// body_size: 35
// callers (0): (none)
// callees (0): (none)
// ====================================================================== //


/* DWS-native: function GetSndSoundMaxDist(sound: Integer): Float */

float __stdcall GetSndSoundMaxDist(int sound)

{
  float fVar1;
  
  if (sound == 0) {
    fVar1 = 0.0;
  }
  else {
    fVar1 = *(float *)(*(int *)(sound + 0x18) + 0x24);
  }
  return fVar1;
}


// ====================================================================== //
// addr:      006bbb70
// name:      GetSndSoundMaxRadius
// signature: DWS-native: function GetSndSoundMaxRadius(sound: Integer): Float
// body_size: 35
// callers (0): (none)
// callees (0): (none)
// ====================================================================== //


/* DWS-native: function GetSndSoundMaxRadius(sound: Integer): Float */

float __stdcall GetSndSoundMaxRadius(int sound)

{
  float fVar1;
  
  if (sound == 0) {
    fVar1 = 0.0;
  }
  else {
    fVar1 = *(float *)(*(int *)(sound + 0x18) + 0x50);
  }
  return fVar1;
}


// ====================================================================== //
// addr:      006bbbb0
// name:      GetSndSoundMinDist
// signature: DWS-native: function GetSndSoundMinDist(sound: Integer): Float
// body_size: 35
// callers (0): (none)
// callees (0): (none)
// ====================================================================== //


/* DWS-native: function GetSndSoundMinDist(sound: Integer): Float */

float __stdcall GetSndSoundMinDist(int sound)

{
  float fVar1;
  
  if (sound == 0) {
    fVar1 = 0.0;
  }
  else {
    fVar1 = *(float *)(*(int *)(sound + 0x18) + 0x20);
  }
  return fVar1;
}


// ====================================================================== //
// addr:      006bb9f4
// name:      GetSndSoundMute
// signature: DWS-native: function GetSndSoundMute(sound: Integer): Boolean
// body_size: 21
// callers (0): (none)
// callees (0): (none)
// ====================================================================== //


/* DWS-native: function GetSndSoundMute(sound: Integer): Boolean */

bool __stdcall GetSndSoundMute(int sound)

{
  undefined1 uVar1;
  
  if (sound == 0) {
    uVar1 = 0;
  }
  else {
    uVar1 = *(undefined1 *)(sound + 0x31);
  }
  return (bool)uVar1;
}


// ====================================================================== //
// addr:      006bbc70
// name:      GetSndSoundOutsideConeAngle
// signature: DWS-native: function GetSndSoundOutsideConeAngle(sound: Integer): Float
// body_size: 35
// callers (0): (none)
// callees (0): (none)
// ====================================================================== //


/* DWS-native: function GetSndSoundOutsideConeAngle(sound: Integer): Float */

float __stdcall GetSndSoundOutsideConeAngle(int sound)

{
  float fVar1;
  
  if (sound == 0) {
    fVar1 = 0.0;
  }
  else {
    fVar1 = *(float *)(*(int *)(sound + 0x18) + 0x2c);
  }
  return fVar1;
}


// ====================================================================== //
// addr:      006bba24
// name:      GetSndSoundPause
// signature: DWS-native: function GetSndSoundPause(sound: Integer): Boolean
// body_size: 21
// callers (0): (none)
// callees (0): (none)
// ====================================================================== //


/* DWS-native: function GetSndSoundPause(sound: Integer): Boolean */

bool __stdcall GetSndSoundPause(int sound)

{
  undefined1 uVar1;
  
  if (sound == 0) {
    uVar1 = 0;
  }
  else {
    uVar1 = *(undefined1 *)(sound + 0x32);
  }
  return (bool)uVar1;
}


// ====================================================================== //
// addr:      006bb9dc
// name:      GetSndSoundPlaying
// signature: DWS-native: function GetSndSoundPlaying(sound: Integer): Boolean
// body_size: 23
// callers (0): (none)
// callees (1): FUN_00516980
// ====================================================================== //


/* DWS-native: function GetSndSoundPlaying(sound: Integer): Boolean */

bool __stdcall GetSndSoundPlaying(int sound)

{
  undefined1 uVar1;
  
  if (sound == 0) {
    uVar1 = 0;
  }
  else {
    uVar1 = FUN_00516980();
  }
  return (bool)uVar1;
}


// ====================================================================== //
// addr:      006bbaa4
// name:      GetSndSoundPriority
// signature: DWS-native: function GetSndSoundPriority(sound: Integer): Integer
// body_size: 24
// callers (0): (none)
// callees (0): (none)
// ====================================================================== //


/* DWS-native: function GetSndSoundPriority(sound: Integer): Integer */

int __stdcall GetSndSoundPriority(int sound)

{
  int iVar1;
  
  if (sound == 0) {
    iVar1 = 0;
  }
  else {
    iVar1 = *(int *)(*(int *)(sound + 0x18) + 0x18);
  }
  return iVar1;
}


// ====================================================================== //
// addr:      006bbb4c
// name:      GetSndSoundRadius
// signature: DWS-native: function GetSndSoundRadius(sound: Integer): Float
// body_size: 35
// callers (0): (none)
// callees (0): (none)
// ====================================================================== //


/* DWS-native: function GetSndSoundRadius(sound: Integer): Float */

float __stdcall GetSndSoundRadius(int sound)

{
  float fVar1;
  
  if (sound == 0) {
    fVar1 = 0.0;
  }
  else {
    fVar1 = *(float *)(*(int *)(sound + 0x18) + 0x4c);
  }
  return fVar1;
}


// ====================================================================== //
// addr:      006bbd24
// name:      GetSndSoundRandomOffset
// signature: DWS-native: function GetSndSoundRandomOffset(sound: Integer): Integer
// body_size: 24
// callers (0): (none)
// callees (0): (none)
// ====================================================================== //


/* DWS-native: function GetSndSoundRandomOffset(sound: Integer): Integer */

int __stdcall GetSndSoundRandomOffset(int sound)

{
  int iVar1;
  
  if (sound == 0) {
    iVar1 = 0;
  }
  else {
    iVar1 = *(int *)(*(int *)(sound + 0x18) + 0x54);
  }
  return iVar1;
}


// ====================================================================== //
// addr:      006bb964
// name:      GetSndSoundSourceName
// signature: DWS-native: function GetSndSoundSourceName(sound: Integer): String
// body_size: 43
// callers (0): (none)
// callees (2): FUN_00405400, FUN_00405454
// ====================================================================== //


/* DWS-native: function GetSndSoundSourceName(sound: Integer): String */

char * __stdcall GetSndSoundSourceName(int sound)

{
  char *pcVar1;
  int in_stack_00000008;
  
  if (in_stack_00000008 == 0) {
    pcVar1 = (char *)FUN_00405400(sound);
  }
  else {
    pcVar1 = (char *)FUN_00405454(sound,*(undefined4 *)(*(int *)(in_stack_00000008 + 0x18) + 0x3c));
  }
  return pcVar1;
}


// ====================================================================== //
// addr:      006bb8d4
// name:      GetSndSoundVolume
// signature: DWS-native: function GetSndSoundVolume(sound: Integer): Float
// body_size: 35
// callers (0): (none)
// callees (0): (none)
// ====================================================================== //


/* DWS-native: function GetSndSoundVolume(sound: Integer): Float */

float __stdcall GetSndSoundVolume(int sound)

{
  float fVar1;
  
  if (sound == 0) {
    fVar1 = 0.0;
  }
  else {
    fVar1 = *(float *)(*(int *)(sound + 0x18) + 0x1c);
  }
  return fVar1;
}


// ====================================================================== //
// addr:      006bb570
// name:      SetSndAmbientThreadActiveSoundByName
// signature: DWS-native: function SetSndAmbientThreadActiveSoundByName(const name: String; thread: Integer): Boolean
// body_size: 54
// callers (0): (none)
// callees (2): FUN_00834e34, FUN_00835f0c
// ====================================================================== //


/* DWS-native: function SetSndAmbientThreadActiveSoundByName(const name: String; thread: Integer):
   Boolean */

bool __stdcall SetSndAmbientThreadActiveSoundByName(char *name,int thread)

{
  int iVar1;
  bool bVar2;
  
  if (thread == 0) {
    bVar2 = false;
  }
  else {
    iVar1 = FUN_00834e34(*(undefined4 *)(thread + 8),name);
    if (iVar1 == 0) {
      bVar2 = false;
    }
    else {
      bVar2 = true;
      FUN_00835f0c(thread,iVar1);
    }
  }
  return bVar2;
}


// ====================================================================== //
// addr:      006bb790
// name:      SetSndAmbientThreadCurrentRange
// signature: DWS-native: procedure SetSndAmbientThreadCurrentRange(thread: Integer; arange: Integer)
// body_size: 20
// callers (0): (none)
// callees (0): (none)
// ====================================================================== //


/* DWS-native: procedure SetSndAmbientThreadCurrentRange(thread: Integer; arange: Integer) */

void __stdcall SetSndAmbientThreadCurrentRange(int thread,int arange)

{
  if (thread != 0) {
    *(undefined1 *)(thread + 0x39) = (undefined1)arange;
  }
  return;
}


// ====================================================================== //
// addr:      006bb638
// name:      SetSndAmbientThreadLoop
// signature: DWS-native: procedure SetSndAmbientThreadLoop(value: Boolean; thread: Integer)
// body_size: 22
// callers (0): (none)
// callees (1): FUN_00835d28
// ====================================================================== //


/* DWS-native: procedure SetSndAmbientThreadLoop(value: Boolean; thread: Integer) */

void __stdcall SetSndAmbientThreadLoop(bool value,int thread)

{
  if (thread != 0) {
    FUN_00835d28(thread,value);
  }
  return;
}


// ====================================================================== //
// addr:      006bb608
// name:      SetSndAmbientThreadMute
// signature: DWS-native: procedure SetSndAmbientThreadMute(value: Boolean; thread: Integer)
// body_size: 22
// callers (0): (none)
// callees (1): FUN_00835d10
// ====================================================================== //


/* DWS-native: procedure SetSndAmbientThreadMute(value: Boolean; thread: Integer) */

void __stdcall SetSndAmbientThreadMute(bool value,int thread)

{
  if (thread != 0) {
    FUN_00835d10(thread,value);
  }
  return;
}


// ====================================================================== //
// addr:      006bb5d8
// name:      SetSndAmbientThreadPause
// signature: DWS-native: procedure SetSndAmbientThreadPause(value: Boolean; thread: Integer)
// body_size: 22
// callers (0): (none)
// callees (1): FUN_00835d9c
// ====================================================================== //


/* DWS-native: procedure SetSndAmbientThreadPause(value: Boolean; thread: Integer) */

void __stdcall SetSndAmbientThreadPause(bool value,int thread)

{
  if (thread != 0) {
    FUN_00835d9c(thread,value);
  }
  return;
}


// ====================================================================== //
// addr:      006bb5a8
// name:      SetSndAmbientThreadPriority
// signature: DWS-native: procedure SetSndAmbientThreadPriority(value: Integer; thread: Integer)
// body_size: 22
// callers (0): (none)
// callees (1): FUN_00835db4
// ====================================================================== //


/* DWS-native: procedure SetSndAmbientThreadPriority(value: Integer; thread: Integer) */

void __stdcall SetSndAmbientThreadPriority(int value,int thread)

{
  if (thread != 0) {
    FUN_00835db4(thread,value);
  }
  return;
}


// ====================================================================== //
// addr:      006bb738
// name:      SetSndAmbientThreadRanges
// signature: DWS-native: procedure SetSndAmbientThreadRanges(thread: Integer; low: Float; high: Float)
// body_size: 26
// callers (0): (none)
// callees (0): (none)
// ====================================================================== //


/* DWS-native: procedure SetSndAmbientThreadRanges(thread: Integer; low: Float; high: Float) */

void __stdcall SetSndAmbientThreadRanges(int thread,float low,float high)

{
  if (thread != 0) {
    *(float *)(thread + 0x30) = low;
    *(float *)(thread + 0x34) = high;
  }
  return;
}


// ====================================================================== //
// addr:      006bb7bc
// name:      SetSndAmbientThreadResetCurrentDelay
// signature: DWS-native: procedure SetSndAmbientThreadResetCurrentDelay(thread: Integer)
// body_size: 19
// callers (0): (none)
// callees (1): FUN_00836aec
// ====================================================================== //


/* DWS-native: procedure SetSndAmbientThreadResetCurrentDelay(thread: Integer) */

void __stdcall SetSndAmbientThreadResetCurrentDelay(int thread)

{
  if (thread != 0) {
    FUN_00836aec();
  }
  return;
}


// ====================================================================== //
// addr:      006bb3c0
// name:      SetSndAmbientThreadSetPlaying
// signature: DWS-native: procedure SetSndAmbientThreadSetPlaying(value: Boolean; thread: Integer)
// body_size: 26
// callers (0): (none)
// callees (1): FUN_008364d0
// ====================================================================== //


/* DWS-native: procedure SetSndAmbientThreadSetPlaying(value: Boolean; thread: Integer) */

void __stdcall SetSndAmbientThreadSetPlaying(bool value,int thread)

{
  if (thread != 0) {
    FUN_008364d0(thread,value,0,0);
  }
  return;
}


// ====================================================================== //
// addr:      006bb3dc
// name:      SetSndAmbientThreadSetPlayingFade
// signature: DWS-native: procedure SetSndAmbientThreadSetPlayingFade(thread: Integer; playing: Boolean; fadetime: Float)
// body_size: 78
// callers (0): (none)
// callees (2): FUN_008364d0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetSndAmbientThreadSetPlayingFade(thread: Integer; playing: Boolean;
   fadetime: Float) */

void __stdcall SetSndAmbientThreadSetPlayingFade(int thread,bool playing,float fadetime)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  if ((*(int *)(iVar1 + 0x4c) != 0) && (thread != 0)) {
    if (fadetime <= 0.0) {
      FUN_008364d0(thread,playing,0,0);
    }
    else {
      FUN_008364d0(thread,playing,1,fadetime);
    }
  }
  return;
}


// ====================================================================== //
// addr:      006bb430
// name:      SetSndAmbientThreadSetPlayingFade2
// signature: DWS-native: procedure SetSndAmbientThreadSetPlayingFade2(thread: Integer; fadein: Float; const fadewith: String; fadeout: Float)
// body_size: 156
// callers (0): (none)
// callees (4): FUN_007102a4, FUN_00836294, FUN_008364d0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetSndAmbientThreadSetPlayingFade2(thread: Integer; fadein: Float; const
   fadewith: String; fadeout: Float) */

void __stdcall
SetSndAmbientThreadSetPlayingFade2(int thread,float fadein,char *fadewith,float fadeout)

{
  int iVar1;
  undefined4 uVar2;
  
  iVar1 = GetDMScriptRoot();
  if (*(int *)(iVar1 + 0x4c) != 0) {
    if (thread != 0) {
      if (fadein <= 0.0) {
        FUN_008364d0(thread,1,0,0);
      }
      else {
        FUN_008364d0(thread,1,1,fadein);
      }
    }
    iVar1 = GetDMScriptRoot();
    uVar2 = FUN_007102a4(*(undefined4 *)(iVar1 + 0x4c));
    iVar1 = FUN_00836294(uVar2,fadewith);
    if (iVar1 != 0) {
      if (fadeout <= 0.0) {
        FUN_008364d0(iVar1,0,0,0);
      }
      else {
        FUN_008364d0(iVar1,0,1,fadeout);
      }
    }
  }
  return;
}


// ====================================================================== //
// addr:      006bb6d0
// name:      SetSndAmbientThreadSoundDelay
// signature: DWS-native: procedure SetSndAmbientThreadSoundDelay(value: Float; threadsound: Integer)
// body_size: 22
// callers (0): (none)
// callees (1): FUN_00834b68
// ====================================================================== //


/* DWS-native: procedure SetSndAmbientThreadSoundDelay(value: Float; threadsound: Integer) */

void __stdcall SetSndAmbientThreadSoundDelay(float value,int threadsound)

{
  if (threadsound != 0) {
    FUN_00834b68();
  }
  return;
}


// ====================================================================== //
// addr:      006bb6a0
// name:      SetSndAmbientThreadSoundFrequency
// signature: DWS-native: procedure SetSndAmbientThreadSoundFrequency(value: Integer; threadsound: Integer)
// body_size: 22
// callers (0): (none)
// callees (1): FUN_00834bac
// ====================================================================== //


/* DWS-native: procedure SetSndAmbientThreadSoundFrequency(value: Integer; threadsound: Integer) */

void __stdcall SetSndAmbientThreadSoundFrequency(int value,int threadsound)

{
  if (threadsound != 0) {
    FUN_00834bac(threadsound,value);
  }
  return;
}


// ====================================================================== //
// addr:      006bb668
// name:      SetSndAmbientThreadSoundVolume
// signature: DWS-native: procedure SetSndAmbientThreadSoundVolume(value: Float; threadsound: Integer)
// body_size: 22
// callers (0): (none)
// callees (1): FUN_00834bfc
// ====================================================================== //


/* DWS-native: procedure SetSndAmbientThreadSoundVolume(value: Float; threadsound: Integer) */

void __stdcall SetSndAmbientThreadSoundVolume(float value,int threadsound)

{
  if (threadsound != 0) {
    FUN_00834bfc();
  }
  return;
}


// ====================================================================== //
// addr:      006bb708
// name:      SetSndAmbientThreadUseRanges
// signature: DWS-native: procedure SetSndAmbientThreadUseRanges(thread: Integer; use: Boolean)
// body_size: 22
// callers (0): (none)
// callees (1): FUN_00836ac4
// ====================================================================== //


/* DWS-native: procedure SetSndAmbientThreadUseRanges(thread: Integer; use: Boolean) */

void __stdcall SetSndAmbientThreadUseRanges(int thread,bool use)

{
  if (thread != 0) {
    FUN_00836ac4(thread,use);
  }
  return;
}


// ====================================================================== //
// addr:      006bbc94
// name:      SetSndSoundConeOutsideVolume
// signature: DWS-native: procedure SetSndSoundConeOutsideVolume(value: Float; sound: Integer)
// body_size: 25
// callers (0): (none)
// callees (1): FUN_0051530c
// ====================================================================== //


/* DWS-native: procedure SetSndSoundConeOutsideVolume(value: Float; sound: Integer) */

void __stdcall SetSndSoundConeOutsideVolume(float value,int sound)

{
  undefined4 in_ECX;
  undefined4 in_EDX;
  
  if (sound != 0) {
    FUN_0051530c(*(undefined4 *)(sound + 0x18),in_EDX,in_ECX,value);
  }
  return;
}


// ====================================================================== //
// addr:      006bb990
// name:      SetSndSoundFadePlaying
// signature: DWS-native: procedure SetSndSoundFadePlaying(fadein: Boolean; fadetime: Float; sound: Integer)
// body_size: 46
// callers (0): (none)
// callees (1): FUN_00516b70
// ====================================================================== //


/* DWS-native: procedure SetSndSoundFadePlaying(fadein: Boolean; fadetime: Float; sound: Integer) */

void __stdcall SetSndSoundFadePlaying(bool fadein,float fadetime,int sound)

{
  if (sound != 0) {
    if (fadein) {
      FUN_00516b70(sound,1,1,fadetime);
    }
    else {
      FUN_00516b70(sound,0,1,fadetime);
    }
  }
  return;
}


// ====================================================================== //
// addr:      006bb8f8
// name:      SetSndSoundFrequency
// signature: DWS-native: procedure SetSndSoundFrequency(value: Integer; sound: Integer)
// body_size: 25
// callers (0): (none)
// callees (1): FUN_005153d0
// ====================================================================== //


/* DWS-native: procedure SetSndSoundFrequency(value: Integer; sound: Integer) */

void __stdcall SetSndSoundFrequency(int value,int sound)

{
  if (sound != 0) {
    FUN_005153d0(*(undefined4 *)(sound + 0x18),value);
  }
  return;
}


// ====================================================================== //
// addr:      006bbabc
// name:      SetSndSoundGroup
// signature: DWS-native: procedure SetSndSoundGroup(value: Integer; sound: Integer)
// body_size: 23
// callers (0): (none)
// callees (0): (none)
// ====================================================================== //


/* DWS-native: procedure SetSndSoundGroup(value: Integer; sound: Integer) */

void __stdcall SetSndSoundGroup(int value,int sound)

{
  if (sound != 0) {
    *(int *)(*(int *)(sound + 0x18) + 0x14) = value;
  }
  return;
}


// ====================================================================== //
// addr:      006bbc14
// name:      SetSndSoundInsideConeAngle
// signature: DWS-native: procedure SetSndSoundInsideConeAngle(value: Float; sound: Integer)
// body_size: 25
// callers (0): (none)
// callees (1): FUN_005152ac
// ====================================================================== //


/* DWS-native: procedure SetSndSoundInsideConeAngle(value: Float; sound: Integer) */

void __stdcall SetSndSoundInsideConeAngle(float value,int sound)

{
  undefined4 in_ECX;
  undefined4 in_EDX;
  
  if (sound != 0) {
    FUN_005152ac(*(undefined4 *)(sound + 0x18),in_EDX,in_ECX,value);
  }
  return;
}


// ====================================================================== //
// addr:      006bbcd4
// name:      SetSndSoundKillSndOutRad
// signature: DWS-native: procedure SetSndSoundKillSndOutRad(value: Boolean; sound: Integer)
// body_size: 25
// callers (0): (none)
// callees (1): FUN_00515e20
// ====================================================================== //


/* DWS-native: procedure SetSndSoundKillSndOutRad(value: Boolean; sound: Integer) */

void __stdcall SetSndSoundKillSndOutRad(bool value,int sound)

{
  if (sound != 0) {
    FUN_00515e20(*(undefined4 *)(sound + 0x18),value);
  }
  return;
}


// ====================================================================== //
// addr:      006bba3c
// name:      SetSndSoundLoop
// signature: DWS-native: procedure SetSndSoundLoop(value: Boolean; sound: Integer)
// body_size: 48
// callers (0): (none)
// callees (1): FUN_005153bc
// ====================================================================== //


/* DWS-native: procedure SetSndSoundLoop(value: Boolean; sound: Integer) */

void __stdcall SetSndSoundLoop(bool value,int sound)

{
  if (sound != 0) {
    if (value) {
      FUN_005153bc(*(undefined4 *)(sound + 0x18),2);
    }
    else {
      FUN_005153bc(*(undefined4 *)(sound + 0x18),1);
    }
  }
  return;
}


// ====================================================================== //
// addr:      006bbbd4
// name:      SetSndSoundMaxDist
// signature: DWS-native: procedure SetSndSoundMaxDist(value: Float; sound: Integer)
// body_size: 25
// callers (0): (none)
// callees (1): FUN_00515284
// ====================================================================== //


/* DWS-native: procedure SetSndSoundMaxDist(value: Float; sound: Integer) */

void __stdcall SetSndSoundMaxDist(float value,int sound)

{
  undefined4 in_ECX;
  undefined4 in_EDX;
  
  if (sound != 0) {
    FUN_00515284(*(undefined4 *)(sound + 0x18),in_EDX,in_ECX,value);
  }
  return;
}


// ====================================================================== //
// addr:      006bbb08
// name:      SetSndSoundMaxRadius
// signature: DWS-native: procedure SetSndSoundMaxRadius(maxradius: Float; sound: Integer)
// body_size: 25
// callers (0): (none)
// callees (1): FUN_0051541c
// ====================================================================== //


/* DWS-native: procedure SetSndSoundMaxRadius(maxradius: Float; sound: Integer) */

void __stdcall SetSndSoundMaxRadius(float maxradius,int sound)

{
  undefined4 in_ECX;
  undefined4 in_EDX;
  
  if (sound != 0) {
    FUN_0051541c(*(undefined4 *)(sound + 0x18),in_EDX,in_ECX,maxradius);
  }
  return;
}


// ====================================================================== //
// addr:      006bbb94
// name:      SetSndSoundMinDist
// signature: DWS-native: procedure SetSndSoundMinDist(value: Float; sound: Integer)
// body_size: 25
// callers (0): (none)
// callees (1): FUN_0051525c
// ====================================================================== //


/* DWS-native: procedure SetSndSoundMinDist(value: Float; sound: Integer) */

void __stdcall SetSndSoundMinDist(float value,int sound)

{
  undefined4 in_ECX;
  undefined4 in_EDX;
  
  if (sound != 0) {
    FUN_0051525c(*(undefined4 *)(sound + 0x18),in_EDX,in_ECX,value);
  }
  return;
}


// ====================================================================== //
// addr:      006bb7a4
// name:      SetSndSoundMute
// signature: DWS-native: procedure SetSndSoundMute(value: Boolean; sound: Integer)
// body_size: 22
// callers (0): (none)
// callees (1): FUN_00516c54
// ====================================================================== //


/* DWS-native: procedure SetSndSoundMute(value: Boolean; sound: Integer) */

void __stdcall SetSndSoundMute(bool value,int sound)

{
  if (sound != 0) {
    FUN_00516c54(sound,value);
  }
  return;
}


// ====================================================================== //
// addr:      006bbc54
// name:      SetSndSoundOutsideConeAngle
// signature: DWS-native: procedure SetSndSoundOutsideConeAngle(value: Float; sound: Integer)
// body_size: 25
// callers (0): (none)
// callees (1): FUN_005152dc
// ====================================================================== //


/* DWS-native: procedure SetSndSoundOutsideConeAngle(value: Float; sound: Integer) */

void __stdcall SetSndSoundOutsideConeAngle(float value,int sound)

{
  undefined4 in_ECX;
  undefined4 in_EDX;
  
  if (sound != 0) {
    FUN_005152dc(*(undefined4 *)(sound + 0x18),in_EDX,in_ECX,value);
  }
  return;
}


// ====================================================================== //
// addr:      006bba0c
// name:      SetSndSoundPause
// signature: DWS-native: procedure SetSndSoundPause(value: Boolean; sound: Integer)
// body_size: 22
// callers (0): (none)
// callees (1): FUN_00516c78
// ====================================================================== //


/* DWS-native: procedure SetSndSoundPause(value: Boolean; sound: Integer) */

void __stdcall SetSndSoundPause(bool value,int sound)

{
  if (sound != 0) {
    FUN_00516c78(sound,value);
  }
  return;
}


// ====================================================================== //
// addr:      006bb9c0
// name:      SetSndSoundPlaying
// signature: DWS-native: procedure SetSndSoundPlaying(value: Boolean; sound: Integer)
// body_size: 26
// callers (0): (none)
// callees (1): FUN_00516b70
// ====================================================================== //


/* DWS-native: procedure SetSndSoundPlaying(value: Boolean; sound: Integer) */

void __stdcall SetSndSoundPlaying(bool value,int sound)

{
  if (sound != 0) {
    FUN_00516b70(sound,value,0,0);
  }
  return;
}


// ====================================================================== //
// addr:      006bba88
// name:      SetSndSoundPriority
// signature: DWS-native: procedure SetSndSoundPriority(value: Integer; sound: Integer)
// body_size: 25
// callers (0): (none)
// callees (1): FUN_0051521c
// ====================================================================== //


/* DWS-native: procedure SetSndSoundPriority(value: Integer; sound: Integer) */

void __stdcall SetSndSoundPriority(int value,int sound)

{
  if (sound != 0) {
    FUN_0051521c(*(undefined4 *)(sound + 0x18),value);
  }
  return;
}


// ====================================================================== //
// addr:      006bbaec
// name:      SetSndSoundRadius
// signature: DWS-native: procedure SetSndSoundRadius(value: Float; sound: Integer)
// body_size: 25
// callers (0): (none)
// callees (1): FUN_005153e4
// ====================================================================== //


/* DWS-native: procedure SetSndSoundRadius(value: Float; sound: Integer) */

void __stdcall SetSndSoundRadius(float value,int sound)

{
  undefined4 in_ECX;
  undefined4 in_EDX;
  
  if (sound != 0) {
    FUN_005153e4(*(undefined4 *)(sound + 0x18),in_EDX,in_ECX,value);
  }
  return;
}


// ====================================================================== //
// addr:      006bbb24
// name:      SetSndSoundRadiuses
// signature: DWS-native: procedure SetSndSoundRadiuses(rmaxvolume: Float; radius: Float; sound: Integer)
// body_size: 38
// callers (0): (none)
// callees (2): FUN_005153e4, FUN_0051541c
// ====================================================================== //


/* DWS-native: procedure SetSndSoundRadiuses(rmaxvolume: Float; radius: Float; sound: Integer) */

void __stdcall SetSndSoundRadiuses(float rmaxvolume,float radius,int sound)

{
  undefined4 in_ECX;
  undefined4 extraout_ECX;
  undefined4 in_EDX;
  undefined4 extraout_EDX;
  
  if (sound != 0) {
    FUN_0051541c(*(undefined4 *)(sound + 0x18),in_EDX,in_ECX,rmaxvolume);
    FUN_005153e4(*(undefined4 *)(sound + 0x18),extraout_EDX,extraout_ECX,radius);
  }
  return;
}


// ====================================================================== //
// addr:      006bbd08
// name:      SetSndSoundRandomOffset
// signature: DWS-native: procedure SetSndSoundRandomOffset(value: Integer; sound: Integer)
// body_size: 25
// callers (0): (none)
// callees (1): FUN_00515e24
// ====================================================================== //


/* DWS-native: procedure SetSndSoundRandomOffset(value: Integer; sound: Integer) */

void __stdcall SetSndSoundRandomOffset(int value,int sound)

{
  if (sound != 0) {
    FUN_00515e24(*(undefined4 *)(sound + 0x18),value);
  }
  return;
}


// ====================================================================== //
// addr:      006bb92c
// name:      SetSndSoundSourceName
// signature: DWS-native: procedure SetSndSoundSourceName(const value: String; sound: Integer)
// body_size: 53
// callers (0): (none)
// callees (2): FUN_005151e8, FUN_00515390
// ====================================================================== //


/* DWS-native: procedure SetSndSoundSourceName(const value: String; sound: Integer) */

void __stdcall SetSndSoundSourceName(char *value,int sound)

{
  int iVar1;
  
  if (sound != 0) {
    FUN_00515390(*(undefined4 *)(sound + 0x18),value);
    iVar1 = FUN_005151e8(*(undefined4 *)(sound + 0x18));
    if (iVar1 != 0) {
      (**(code **)(**(int **)(sound + 0x18) + 8))(*(int **)(sound + 0x18),iVar1);
    }
  }
  return;
}


// ====================================================================== //
// addr:      006bb8b8
// name:      SetSndSoundVolume
// signature: DWS-native: procedure SetSndSoundVolume(value: Float; sound: Integer)
// body_size: 25
// callers (0): (none)
// callees (1): FUN_00515230
// ====================================================================== //


/* DWS-native: procedure SetSndSoundVolume(value: Float; sound: Integer) */

void __stdcall SetSndSoundVolume(float value,int sound)

{
  undefined4 in_ECX;
  undefined4 in_EDX;
  
  if (sound != 0) {
    FUN_00515230(*(undefined4 *)(sound + 0x18),in_EDX,in_ECX,value);
  }
  return;
}


// ====================================================================== //
// addr:      006bb324
// name:      SndGetOrCreateAmbientThread
// signature: DWS-native: function SndGetOrCreateAmbientThread(const name: String): Integer
// body_size: 71
// callers (0): (none)
// callees (4): FUN_007102a4, FUN_008360e0, FUN_00836294, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function SndGetOrCreateAmbientThread(const name: String): Integer */

int __stdcall SndGetOrCreateAmbientThread(char *name)

{
  int iVar1;
  undefined4 uVar2;
  
  iVar1 = GetDMScriptRoot();
  if (*(int *)(iVar1 + 0x4c) == 0) {
    iVar1 = 0;
  }
  else {
    iVar1 = GetDMScriptRoot();
    uVar2 = FUN_007102a4(*(undefined4 *)(iVar1 + 0x4c));
    iVar1 = FUN_00836294(uVar2,name);
    if (iVar1 == 0) {
      iVar1 = GetDMScriptRoot();
      uVar2 = FUN_007102a4(*(undefined4 *)(iVar1 + 0x4c));
      iVar1 = FUN_008360e0(uVar2,name);
    }
  }
  return iVar1;
}


// ====================================================================== //
// addr:      006bb7d0
// name:      SndGetOrCreateSound
// signature: DWS-native: function SndGetOrCreateSound(emittertag: Integer; const libraryname: String; owner: Integer): Integer
// body_size: 129
// callers (0): (none)
// callees (6): FUN_0040470c, FUN_005149b0, FUN_005151e8, FUN_0051535c, FUN_00862030, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function SndGetOrCreateSound(emittertag: Integer; const libraryname: String; owner:
   Integer): Integer */

int __stdcall SndGetOrCreateSound(int emittertag,char *libraryname,int owner)

{
  char cVar1;
  int iVar2;
  int iVar3;
  
  iVar3 = 0;
  iVar2 = GetDMScriptRoot();
  if ((*(int *)(iVar2 + 0x4c) != 0) &&
     (cVar1 = FUN_0040470c(owner,&PTR_FUN_004c659c), cVar1 != '\0')) {
    iVar2 = GetDMScriptRoot();
    iVar2 = FUN_00862030(*(undefined4 *)(*(int *)(*(int *)(iVar2 + 0x4c) + 0x50) + 0x78),libraryname
                        );
    if (iVar2 != 0) {
      iVar3 = FUN_005149b0(emittertag,owner);
      if (iVar3 != 0) {
        FUN_0051535c(*(undefined4 *)(iVar3 + 0x18),*(undefined4 *)(iVar2 + 0xc));
      }
      iVar2 = FUN_005151e8(*(undefined4 *)(iVar3 + 0x18));
      if (iVar2 != 0) {
        (**(code **)(**(int **)(iVar3 + 0x18) + 8))(*(int **)(iVar3 + 0x18),iVar2);
      }
    }
  }
  return iVar3;
}


// ====================================================================== //
// addr:      006bb854
// name:      SndRemoveSound
// signature: DWS-native: function SndRemoveSound(emittertag: Integer; owner: Integer): Integer
// body_size: 98
// callers (0): (none)
// callees (4): FUN_00404574, FUN_004c4ab0, FUN_004cc3e4, FUN_004cc8bc
// ====================================================================== //


/* DWS-native: function SndRemoveSound(emittertag: Integer; owner: Integer): Integer */

int __stdcall SndRemoveSound(int emittertag,int owner)

{
  int iVar1;
  undefined4 uVar2;
  int iVar3;
  int in_ECX;
  
  if (owner != 0) {
    iVar1 = FUN_004cc3e4(owner);
    iVar1 = *(int *)(iVar1 + 0xc) + -1;
    if (-1 < iVar1) {
      do {
        uVar2 = FUN_004cc3e4(owner);
        iVar3 = FUN_004cc8bc(uVar2,iVar1);
        if ((iVar3 != 0) && (*(int *)(iVar3 + 0xc) == emittertag)) {
          uVar2 = FUN_004cc3e4(owner);
          FUN_004c4ab0(uVar2,iVar1);
          FUN_00404574(iVar3);
          return in_ECX;
        }
        iVar1 = iVar1 + -1;
      } while (iVar1 != -1);
    }
  }
  return in_ECX;
}


