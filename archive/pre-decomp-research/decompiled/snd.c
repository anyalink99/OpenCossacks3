// =============================================================== //
// Bucket: snd
// Functions: 71
// =============================================================== //
//
// Table of contents:
//   AddSndAmbientThreadSound                                     @ 006bb510  body=31, c=0/1
//   GetSndAmbientThreadCurrentRange                              @ 006bb774  body=25, c=0/0
//   GetSndAmbientThreadHandleByName                              @ 006bb4e4  body=43, c=0/3
//   GetSndAmbientThreadLoop                                      @ 006bb650  body=21, c=0/0
//   GetSndAmbientThreadMute                                      @ 006bb620  body=21, c=0/0
//   GetSndAmbientThreadPause                                     @ 006bb5f0  body=21, c=0/0
//   GetSndAmbientThreadPriority                                  @ 006bb5c0  body=21, c=0/0
//   GetSndAmbientThreadRanges                                    @ 006bb754  body=30, c=0/0
//   GetSndAmbientThreadSetPlaying                                @ 006bb4d0  body=19, c=0/0
//   GetSndAmbientThreadSoundDelay                                @ 006bb6e8  body=32, c=0/0
//   GetSndAmbientThreadSoundFrequency                            @ 006bb6b8  body=21, c=0/0
//   GetSndAmbientThreadSoundHandleByIndex                        @ 006bb550  body=31, c=0/1
//   GetSndAmbientThreadSoundHandleByName                         @ 006bb530  body=31, c=0/1
//   GetSndAmbientThreadSoundVolume                               @ 006bb680  body=32, c=0/0
//   GetSndAmbientThreadUseRanges                                 @ 006bb720  body=21, c=0/0
//   GetSndSoundConeOutsideVolume                                 @ 006bbcb0  body=35, c=0/0
//   GetSndSoundFrequency                                         @ 006bb914  body=24, c=0/0
//   GetSndSoundGroup                                             @ 006bbad4  body=24, c=0/0
//   GetSndSoundInsideConeAngle                                   @ 006bbc30  body=35, c=0/0
//   GetSndSoundKillSndOutRad                                     @ 006bbcf0  body=24, c=0/0
//   GetSndSoundLoop                                              @ 006bba6c  body=28, c=0/0
//   GetSndSoundMaxDist                                           @ 006bbbf0  body=35, c=0/0
//   GetSndSoundMaxRadius                                         @ 006bbb70  body=35, c=0/0
//   GetSndSoundMinDist                                           @ 006bbbb0  body=35, c=0/0
//   GetSndSoundMute                                              @ 006bb9f4  body=21, c=0/0
//   GetSndSoundOutsideConeAngle                                  @ 006bbc70  body=35, c=0/0
//   GetSndSoundPause                                             @ 006bba24  body=21, c=0/0
//   GetSndSoundPlaying                                           @ 006bb9dc  body=23, c=0/1
//   GetSndSoundPriority                                          @ 006bbaa4  body=24, c=0/0
//   GetSndSoundRadius                                            @ 006bbb4c  body=35, c=0/0
//   GetSndSoundRandomOffset                                      @ 006bbd24  body=24, c=0/0
//   GetSndSoundSourceName                                        @ 006bb964  body=43, c=0/2
//   GetSndSoundVolume                                            @ 006bb8d4  body=35, c=0/0
//   SetSndAmbientThreadActiveSoundByName                         @ 006bb570  body=54, c=0/2
//   SetSndAmbientThreadCurrentRange                              @ 006bb790  body=20, c=0/0
//   SetSndAmbientThreadLoop                                      @ 006bb638  body=22, c=0/1
//   SetSndAmbientThreadMute                                      @ 006bb608  body=22, c=0/1
//   SetSndAmbientThreadPause                                     @ 006bb5d8  body=22, c=0/1
//   SetSndAmbientThreadPriority                                  @ 006bb5a8  body=22, c=0/1
//   SetSndAmbientThreadRanges                                    @ 006bb738  body=26, c=0/0
//   SetSndAmbientThreadResetCurrentDelay                         @ 006bb7bc  body=19, c=0/1
//   SetSndAmbientThreadSetPlaying                                @ 006bb3c0  body=26, c=0/1
//   SetSndAmbientThreadSetPlayingFade                            @ 006bb3dc  body=78, c=0/2
//   SetSndAmbientThreadSetPlayingFade2                           @ 006bb430  body=156, c=0/4
//   SetSndAmbientThreadSoundDelay                                @ 006bb6d0  body=22, c=0/1
//   SetSndAmbientThreadSoundFrequency                            @ 006bb6a0  body=22, c=0/1
//   SetSndAmbientThreadSoundVolume                               @ 006bb668  body=22, c=0/1
//   SetSndAmbientThreadUseRanges                                 @ 006bb708  body=22, c=0/1
//   SetSndSoundConeOutsideVolume                                 @ 006bbc94  body=25, c=0/1
//   SetSndSoundFadePlaying                                       @ 006bb990  body=46, c=0/1
//   SetSndSoundFrequency                                         @ 006bb8f8  body=25, c=0/1
//   SetSndSoundGroup                                             @ 006bbabc  body=23, c=0/0
//   SetSndSoundInsideConeAngle                                   @ 006bbc14  body=25, c=0/1
//   SetSndSoundKillSndOutRad                                     @ 006bbcd4  body=25, c=0/1
//   SetSndSoundLoop                                              @ 006bba3c  body=48, c=0/1
//   SetSndSoundMaxDist                                           @ 006bbbd4  body=25, c=0/1
//   SetSndSoundMaxRadius                                         @ 006bbb08  body=25, c=0/1
//   SetSndSoundMinDist                                           @ 006bbb94  body=25, c=0/1
//   SetSndSoundMute                                              @ 006bb7a4  body=22, c=0/1
//   SetSndSoundOutsideConeAngle                                  @ 006bbc54  body=25, c=0/1
//   SetSndSoundPause                                             @ 006bba0c  body=22, c=0/1
//   SetSndSoundPlaying                                           @ 006bb9c0  body=26, c=0/1
//   SetSndSoundPriority                                          @ 006bba88  body=25, c=0/1
//   SetSndSoundRadius                                            @ 006bbaec  body=25, c=0/1
//   SetSndSoundRadiuses                                          @ 006bbb24  body=38, c=0/2
//   SetSndSoundRandomOffset                                      @ 006bbd08  body=25, c=0/1
//   SetSndSoundSourceName                                        @ 006bb92c  body=53, c=0/2
//   SetSndSoundVolume                                            @ 006bb8b8  body=25, c=0/1
//   SndGetOrCreateAmbientThread                                  @ 006bb324  body=71, c=0/4
//   SndGetOrCreateSound                                          @ 006bb7d0  body=129, c=0/6
//   SndRemoveSound                                               @ 006bb854  body=98, c=0/4
//
// =============================================================== //

// --- AddSndAmbientThreadSound  @006bb510  body=31  c=0/1 ---
//   callees: FUN_00834f70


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


// --- GetSndAmbientThreadCurrentRange  @006bb774  body=25  c=0/0 ---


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


// --- GetSndAmbientThreadHandleByName  @006bb4e4  body=43  c=0/3 ---
//   callees: FUN_007102a4, FUN_00836294, GetDMScriptRoot


/* DWS-native: function GetSndAmbientThreadHandleByName(const name: String): Integer */

int __stdcall GetSndAmbientThreadHandleByName(char *name)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  undefined4 uVar3;
  
  pDVar1 = GetDMScriptRoot();
  if (pDVar1->submanager == (TGameSubManager *)0x0) {
    iVar2 = 0;
  }
  else {
    pDVar1 = GetDMScriptRoot();
    uVar3 = FUN_007102a4(pDVar1->submanager);
    iVar2 = FUN_00836294(uVar3,name);
  }
  return iVar2;
}


// --- GetSndAmbientThreadLoop  @006bb650  body=21  c=0/0 ---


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


// --- GetSndAmbientThreadMute  @006bb620  body=21  c=0/0 ---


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


// --- GetSndAmbientThreadPause  @006bb5f0  body=21  c=0/0 ---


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


// --- GetSndAmbientThreadPriority  @006bb5c0  body=21  c=0/0 ---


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


// --- GetSndAmbientThreadRanges  @006bb754  body=30  c=0/0 ---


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


// --- GetSndAmbientThreadSetPlaying  @006bb4d0  body=19  c=0/0 ---


/* DWS-native: function GetSndAmbientThreadSetPlaying(thread: Integer): Boolean */

bool __stdcall GetSndAmbientThreadSetPlaying(int thread)

{
  undefined1 in_DL;
  
  if (thread != 0) {
    in_DL = *(undefined1 *)(thread + 0x10);
  }
  return (bool)in_DL;
}


// --- GetSndAmbientThreadSoundDelay  @006bb6e8  body=32  c=0/0 ---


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


// --- GetSndAmbientThreadSoundFrequency  @006bb6b8  body=21  c=0/0 ---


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


// --- GetSndAmbientThreadSoundHandleByIndex  @006bb550  body=31  c=0/1 ---
//   callees: FUN_00834e0c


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


// --- GetSndAmbientThreadSoundHandleByName  @006bb530  body=31  c=0/1 ---
//   callees: FUN_00834e34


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


// --- GetSndAmbientThreadSoundVolume  @006bb680  body=32  c=0/0 ---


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


// --- GetSndAmbientThreadUseRanges  @006bb720  body=21  c=0/0 ---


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


// --- GetSndSoundConeOutsideVolume  @006bbcb0  body=35  c=0/0 ---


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


// --- GetSndSoundFrequency  @006bb914  body=24  c=0/0 ---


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


// --- GetSndSoundGroup  @006bbad4  body=24  c=0/0 ---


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


// --- GetSndSoundInsideConeAngle  @006bbc30  body=35  c=0/0 ---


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


// --- GetSndSoundKillSndOutRad  @006bbcf0  body=24  c=0/0 ---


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


// --- GetSndSoundLoop  @006bba6c  body=28  c=0/0 ---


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


// --- GetSndSoundMaxDist  @006bbbf0  body=35  c=0/0 ---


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


// --- GetSndSoundMaxRadius  @006bbb70  body=35  c=0/0 ---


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


// --- GetSndSoundMinDist  @006bbbb0  body=35  c=0/0 ---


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


// --- GetSndSoundMute  @006bb9f4  body=21  c=0/0 ---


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


// --- GetSndSoundOutsideConeAngle  @006bbc70  body=35  c=0/0 ---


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


// --- GetSndSoundPause  @006bba24  body=21  c=0/0 ---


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


// --- GetSndSoundPlaying  @006bb9dc  body=23  c=0/1 ---
//   callees: FUN_00516980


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


// --- GetSndSoundPriority  @006bbaa4  body=24  c=0/0 ---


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


// --- GetSndSoundRadius  @006bbb4c  body=35  c=0/0 ---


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


// --- GetSndSoundRandomOffset  @006bbd24  body=24  c=0/0 ---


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


// --- GetSndSoundSourceName  @006bb964  body=43  c=0/2 ---
//   callees: _System_LStrAsg, _System_LStrClr


/* DWS-native: function GetSndSoundSourceName(sound: Integer): String */

char * __stdcall GetSndSoundSourceName(int sound)

{
  int in_stack_00000008;
  
  if (in_stack_00000008 == 0) {
    sound = (int)_System_LStrClr((char **)sound);
  }
  else {
    _System_LStrAsg((char **)sound,*(char **)(*(int *)(in_stack_00000008 + 0x18) + 0x3c));
  }
  return (char *)sound;
}


// --- GetSndSoundVolume  @006bb8d4  body=35  c=0/0 ---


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


// --- SetSndAmbientThreadActiveSoundByName  @006bb570  body=54  c=0/2 ---
//   callees: FUN_00834e34, FUN_00835f0c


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


// --- SetSndAmbientThreadCurrentRange  @006bb790  body=20  c=0/0 ---


/* DWS-native: procedure SetSndAmbientThreadCurrentRange(thread: Integer; arange: Integer) */

void __stdcall SetSndAmbientThreadCurrentRange(int thread,int arange)

{
  if (thread != 0) {
    *(undefined1 *)(thread + 0x39) = (undefined1)arange;
  }
  return;
}


// --- SetSndAmbientThreadLoop  @006bb638  body=22  c=0/1 ---
//   callees: FUN_00835d28


/* DWS-native: procedure SetSndAmbientThreadLoop(value: Boolean; thread: Integer) */

void __stdcall SetSndAmbientThreadLoop(bool value,int thread)

{
  if (thread != 0) {
    FUN_00835d28(thread,value);
  }
  return;
}


// --- SetSndAmbientThreadMute  @006bb608  body=22  c=0/1 ---
//   callees: FUN_00835d10


/* DWS-native: procedure SetSndAmbientThreadMute(value: Boolean; thread: Integer) */

void __stdcall SetSndAmbientThreadMute(bool value,int thread)

{
  if (thread != 0) {
    FUN_00835d10(thread,value);
  }
  return;
}


// --- SetSndAmbientThreadPause  @006bb5d8  body=22  c=0/1 ---
//   callees: FUN_00835d9c


/* DWS-native: procedure SetSndAmbientThreadPause(value: Boolean; thread: Integer) */

void __stdcall SetSndAmbientThreadPause(bool value,int thread)

{
  if (thread != 0) {
    FUN_00835d9c(thread,value);
  }
  return;
}


// --- SetSndAmbientThreadPriority  @006bb5a8  body=22  c=0/1 ---
//   callees: FUN_00835db4


/* DWS-native: procedure SetSndAmbientThreadPriority(value: Integer; thread: Integer) */

void __stdcall SetSndAmbientThreadPriority(int value,int thread)

{
  if (thread != 0) {
    FUN_00835db4(thread,value);
  }
  return;
}


// --- SetSndAmbientThreadRanges  @006bb738  body=26  c=0/0 ---


/* DWS-native: procedure SetSndAmbientThreadRanges(thread: Integer; low: Float; high: Float) */

void __stdcall SetSndAmbientThreadRanges(int thread,float low,float high)

{
  if (thread != 0) {
    *(float *)(thread + 0x30) = low;
    *(float *)(thread + 0x34) = high;
  }
  return;
}


// --- SetSndAmbientThreadResetCurrentDelay  @006bb7bc  body=19  c=0/1 ---
//   callees: FUN_00836aec


/* DWS-native: procedure SetSndAmbientThreadResetCurrentDelay(thread: Integer) */

void __stdcall SetSndAmbientThreadResetCurrentDelay(int thread)

{
  if (thread != 0) {
    FUN_00836aec();
  }
  return;
}


// --- SetSndAmbientThreadSetPlaying  @006bb3c0  body=26  c=0/1 ---
//   callees: FUN_008364d0


/* DWS-native: procedure SetSndAmbientThreadSetPlaying(value: Boolean; thread: Integer) */

void __stdcall SetSndAmbientThreadSetPlaying(bool value,int thread)

{
  if (thread != 0) {
    FUN_008364d0(thread,value,0,0);
  }
  return;
}


// --- SetSndAmbientThreadSetPlayingFade  @006bb3dc  body=78  c=0/2 ---
//   callees: FUN_008364d0, GetDMScriptRoot


/* DWS-native: procedure SetSndAmbientThreadSetPlayingFade(thread: Integer; playing: Boolean;
   fadetime: Float) */

void __stdcall SetSndAmbientThreadSetPlayingFade(int thread,bool playing,float fadetime)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  if ((pDVar1->submanager != (TGameSubManager *)0x0) && (thread != 0)) {
    if (fadetime <= 0.0) {
      FUN_008364d0(thread,playing,0,0);
    }
    else {
      FUN_008364d0(thread,playing,1,fadetime);
    }
  }
  return;
}


// --- SetSndAmbientThreadSetPlayingFade2  @006bb430  body=156  c=0/4 ---
//   callees: FUN_007102a4, FUN_00836294, FUN_008364d0, GetDMScriptRoot


/* DWS-native: procedure SetSndAmbientThreadSetPlayingFade2(thread: Integer; fadein: Float; const
   fadewith: String; fadeout: Float) */

void __stdcall
SetSndAmbientThreadSetPlayingFade2(int thread,float fadein,char *fadewith,float fadeout)

{
  DMScriptRoot *pDVar1;
  undefined4 uVar2;
  int iVar3;
  
  pDVar1 = GetDMScriptRoot();
  if (pDVar1->submanager != (TGameSubManager *)0x0) {
    if (thread != 0) {
      if (fadein <= 0.0) {
        FUN_008364d0(thread,1,0,0);
      }
      else {
        FUN_008364d0(thread,1,1,fadein);
      }
    }
    pDVar1 = GetDMScriptRoot();
    uVar2 = FUN_007102a4(pDVar1->submanager);
    iVar3 = FUN_00836294(uVar2,fadewith);
    if (iVar3 != 0) {
      if (fadeout <= 0.0) {
        FUN_008364d0(iVar3,0,0,0);
      }
      else {
        FUN_008364d0(iVar3,0,1,fadeout);
      }
    }
  }
  return;
}


// --- SetSndAmbientThreadSoundDelay  @006bb6d0  body=22  c=0/1 ---
//   callees: FUN_00834b68


/* DWS-native: procedure SetSndAmbientThreadSoundDelay(value: Float; threadsound: Integer) */

void __stdcall SetSndAmbientThreadSoundDelay(float value,int threadsound)

{
  if (threadsound != 0) {
    FUN_00834b68();
  }
  return;
}


// --- SetSndAmbientThreadSoundFrequency  @006bb6a0  body=22  c=0/1 ---
//   callees: FUN_00834bac


/* DWS-native: procedure SetSndAmbientThreadSoundFrequency(value: Integer; threadsound: Integer) */

void __stdcall SetSndAmbientThreadSoundFrequency(int value,int threadsound)

{
  if (threadsound != 0) {
    FUN_00834bac(threadsound,value);
  }
  return;
}


// --- SetSndAmbientThreadSoundVolume  @006bb668  body=22  c=0/1 ---
//   callees: FUN_00834bfc


/* DWS-native: procedure SetSndAmbientThreadSoundVolume(value: Float; threadsound: Integer) */

void __stdcall SetSndAmbientThreadSoundVolume(float value,int threadsound)

{
  if (threadsound != 0) {
    FUN_00834bfc();
  }
  return;
}


// --- SetSndAmbientThreadUseRanges  @006bb708  body=22  c=0/1 ---
//   callees: FUN_00836ac4


/* DWS-native: procedure SetSndAmbientThreadUseRanges(thread: Integer; use: Boolean) */

void __stdcall SetSndAmbientThreadUseRanges(int thread,bool use)

{
  if (thread != 0) {
    FUN_00836ac4(thread,use);
  }
  return;
}


// --- SetSndSoundConeOutsideVolume  @006bbc94  body=25  c=0/1 ---
//   callees: FUN_0051530c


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


// --- SetSndSoundFadePlaying  @006bb990  body=46  c=0/1 ---
//   callees: FUN_00516b70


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


// --- SetSndSoundFrequency  @006bb8f8  body=25  c=0/1 ---
//   callees: FUN_005153d0


/* DWS-native: procedure SetSndSoundFrequency(value: Integer; sound: Integer) */

void __stdcall SetSndSoundFrequency(int value,int sound)

{
  if (sound != 0) {
    FUN_005153d0(*(undefined4 *)(sound + 0x18),value);
  }
  return;
}


// --- SetSndSoundGroup  @006bbabc  body=23  c=0/0 ---


/* DWS-native: procedure SetSndSoundGroup(value: Integer; sound: Integer) */

void __stdcall SetSndSoundGroup(int value,int sound)

{
  if (sound != 0) {
    *(int *)(*(int *)(sound + 0x18) + 0x14) = value;
  }
  return;
}


// --- SetSndSoundInsideConeAngle  @006bbc14  body=25  c=0/1 ---
//   callees: FUN_005152ac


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


// --- SetSndSoundKillSndOutRad  @006bbcd4  body=25  c=0/1 ---
//   callees: FUN_00515e20


/* DWS-native: procedure SetSndSoundKillSndOutRad(value: Boolean; sound: Integer) */

void __stdcall SetSndSoundKillSndOutRad(bool value,int sound)

{
  if (sound != 0) {
    FUN_00515e20(*(undefined4 *)(sound + 0x18),value);
  }
  return;
}


// --- SetSndSoundLoop  @006bba3c  body=48  c=0/1 ---
//   callees: FUN_005153bc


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


// --- SetSndSoundMaxDist  @006bbbd4  body=25  c=0/1 ---
//   callees: FUN_00515284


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


// --- SetSndSoundMaxRadius  @006bbb08  body=25  c=0/1 ---
//   callees: FUN_0051541c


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


// --- SetSndSoundMinDist  @006bbb94  body=25  c=0/1 ---
//   callees: FUN_0051525c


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


// --- SetSndSoundMute  @006bb7a4  body=22  c=0/1 ---
//   callees: FUN_00516c54


/* DWS-native: procedure SetSndSoundMute(value: Boolean; sound: Integer) */

void __stdcall SetSndSoundMute(bool value,int sound)

{
  if (sound != 0) {
    FUN_00516c54(sound,value);
  }
  return;
}


// --- SetSndSoundOutsideConeAngle  @006bbc54  body=25  c=0/1 ---
//   callees: FUN_005152dc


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


// --- SetSndSoundPause  @006bba0c  body=22  c=0/1 ---
//   callees: FUN_00516c78


/* DWS-native: procedure SetSndSoundPause(value: Boolean; sound: Integer) */

void __stdcall SetSndSoundPause(bool value,int sound)

{
  if (sound != 0) {
    FUN_00516c78(sound,value);
  }
  return;
}


// --- SetSndSoundPlaying  @006bb9c0  body=26  c=0/1 ---
//   callees: FUN_00516b70


/* DWS-native: procedure SetSndSoundPlaying(value: Boolean; sound: Integer) */

void __stdcall SetSndSoundPlaying(bool value,int sound)

{
  if (sound != 0) {
    FUN_00516b70(sound,value,0,0);
  }
  return;
}


// --- SetSndSoundPriority  @006bba88  body=25  c=0/1 ---
//   callees: FUN_0051521c


/* DWS-native: procedure SetSndSoundPriority(value: Integer; sound: Integer) */

void __stdcall SetSndSoundPriority(int value,int sound)

{
  if (sound != 0) {
    FUN_0051521c(*(undefined4 *)(sound + 0x18),value);
  }
  return;
}


// --- SetSndSoundRadius  @006bbaec  body=25  c=0/1 ---
//   callees: FUN_005153e4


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


// --- SetSndSoundRadiuses  @006bbb24  body=38  c=0/2 ---
//   callees: FUN_005153e4, FUN_0051541c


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


// --- SetSndSoundRandomOffset  @006bbd08  body=25  c=0/1 ---
//   callees: FUN_00515e24


/* DWS-native: procedure SetSndSoundRandomOffset(value: Integer; sound: Integer) */

void __stdcall SetSndSoundRandomOffset(int value,int sound)

{
  if (sound != 0) {
    FUN_00515e24(*(undefined4 *)(sound + 0x18),value);
  }
  return;
}


// --- SetSndSoundSourceName  @006bb92c  body=53  c=0/2 ---
//   callees: FUN_005151e8, FUN_00515390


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


// --- SetSndSoundVolume  @006bb8b8  body=25  c=0/1 ---
//   callees: FUN_00515230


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


// --- SndGetOrCreateAmbientThread  @006bb324  body=71  c=0/4 ---
//   callees: FUN_007102a4, FUN_008360e0, FUN_00836294, GetDMScriptRoot


/* DWS-native: function SndGetOrCreateAmbientThread(const name: String): Integer */

int __stdcall SndGetOrCreateAmbientThread(char *name)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  undefined4 uVar3;
  
  pDVar1 = GetDMScriptRoot();
  if (pDVar1->submanager == (TGameSubManager *)0x0) {
    iVar2 = 0;
  }
  else {
    pDVar1 = GetDMScriptRoot();
    uVar3 = FUN_007102a4(pDVar1->submanager);
    iVar2 = FUN_00836294(uVar3,name);
    if (iVar2 == 0) {
      pDVar1 = GetDMScriptRoot();
      uVar3 = FUN_007102a4(pDVar1->submanager);
      iVar2 = FUN_008360e0(uVar3,name);
    }
  }
  return iVar2;
}


// --- SndGetOrCreateSound  @006bb7d0  body=129  c=0/6 ---
//   callees: FUN_005149b0, FUN_005151e8, FUN_0051535c, FUN_00862030, GetDMScriptRoot, _System_IsClass


/* DWS-native: function SndGetOrCreateSound(emittertag: Integer; const libraryname: String; owner:
   Integer): Integer */

int __stdcall SndGetOrCreateSound(int emittertag,char *libraryname,int owner)

{
  bool bVar1;
  DMScriptRoot *pDVar2;
  int iVar3;
  int iVar4;
  
  iVar4 = 0;
  pDVar2 = GetDMScriptRoot();
  if ((pDVar2->submanager != (TGameSubManager *)0x0) &&
     (bVar1 = _System_IsClass((undefined *)owner,(undefined *)&PTR_FUN_004c659c), bVar1)) {
    pDVar2 = GetDMScriptRoot();
    iVar3 = FUN_00862030(*(undefined4 *)(*(int *)&pDVar2->submanager->field_0x50 + 0x78),libraryname
                        );
    if (iVar3 != 0) {
      iVar4 = FUN_005149b0(emittertag,owner);
      if (iVar4 != 0) {
        FUN_0051535c(*(undefined4 *)(iVar4 + 0x18),*(undefined4 *)(iVar3 + 0xc));
      }
      iVar3 = FUN_005151e8(*(undefined4 *)(iVar4 + 0x18));
      if (iVar3 != 0) {
        (**(code **)(**(int **)(iVar4 + 0x18) + 8))(*(int **)(iVar4 + 0x18),iVar3);
      }
    }
  }
  return iVar4;
}


// --- SndRemoveSound  @006bb854  body=98  c=0/4 ---
//   callees: BehaviourListItemAt, FUN_004c4ab0, GetGameObjectBehaviours, _TObject_Free


/* DWS-native: function SndRemoveSound(emittertag: Integer; owner: Integer): Integer */

int __stdcall SndRemoveSound(int emittertag,int owner)

{
  int iVar1;
  undefined4 uVar2;
  undefined *obj;
  int in_ECX;
  
  if (owner != 0) {
    iVar1 = GetGameObjectBehaviours(owner);
    iVar1 = *(int *)(iVar1 + 0xc) + -1;
    if (-1 < iVar1) {
      do {
        uVar2 = GetGameObjectBehaviours(owner);
        obj = (undefined *)BehaviourListItemAt(uVar2,iVar1);
        if ((obj != (undefined *)0x0) && (*(int *)(obj + 0xc) == emittertag)) {
          uVar2 = GetGameObjectBehaviours(owner);
          FUN_004c4ab0(uVar2,iVar1);
          _TObject_Free(obj);
          return in_ECX;
        }
        iVar1 = iVar1 + -1;
      } while (iVar1 != -1);
    }
  }
  return in_ECX;
}


