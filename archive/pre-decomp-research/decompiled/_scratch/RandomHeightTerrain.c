// addr:     006b3120
// name:     RandomHeightTerrain
// signature: DWS-native: procedure RandomHeightTerrain(const x, y: Integer; const round: Boolean; const mb: Integer; const delta: Float)
// body_size: 53
// callers:   (none)
// callees:   FUN_007101f8, FUN_0080f978, GetDMScriptRoot
// ----------------------------------------------------------------------


/* DWS-native: procedure RandomHeightTerrain(const x, y: Integer; const round: Boolean; const mb:
   Integer; const delta: Float) */

void __stdcall RandomHeightTerrain(int x,int y,bool round,int mb,float delta)

{
  undefined *puVar1;
  uint uVar2;
  uint uVar3;
  undefined4 uVar4;
  
  puVar1 = GetDMScriptRoot();
  if (*(int *)(puVar1 + 0x4c) != 0) {
    uVar2 = (uint)round;
    uVar3 = mb & 0xff;
    puVar1 = GetDMScriptRoot();
    uVar4 = FUN_007101f8(*(undefined4 *)(puVar1 + 0x4c));
    FUN_0080f978(uVar4,x,y,delta,uVar3,uVar2);
  }
  return;
}

