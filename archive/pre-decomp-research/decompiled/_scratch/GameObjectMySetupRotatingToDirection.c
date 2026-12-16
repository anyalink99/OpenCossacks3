// addr:     00648d14
// name:     GameObjectMySetupRotatingToDirection
// signature: DWS-native: function GameObjectMySetupRotatingToDirection(dirx, diry, dirz: Float; const sturnleft: String; const sturnright: String; const sidle: String; fanimangle: Float; animtimeinterval: Integer; fminturnangle: Float; busecycles: Boolean): Boolean
// body_size: 386
// callers:   (none)
// callees:   FUN_004a67b8, FUN_004a6a6c, FUN_007d2570, FUN_007d2678, FUN_007d2788, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject, _System_LStrAsg
// ----------------------------------------------------------------------


/* DWS-native: function GameObjectMySetupRotatingToDirection(dirx, diry, dirz: Float; const
   sturnleft: String; const sturnright: String; const sidle: String; fanimangle: Float;
   animtimeinterval: Integer; fminturnangle: Float; busecycles: Boolean): Boolean */

bool __stdcall
GameObjectMySetupRotatingToDirection
          (float dirx,float diry,float dirz,char *sturnleft,char *sturnright,char *sidle,
          float fanimangle,int animtimeinterval,float fminturnangle,bool busecycles)

{
  float fVar1;
  int iVar2;
  bool bVar3;
  char cVar4;
  undefined *puVar5;
  int iVar6;
  bool bVar7;
  float10 in_ST1;
  
  bVar7 = false;
  puVar5 = GetDMScriptRoot();
  bVar3 = IsCurrentExecutionTargetGameObject(puVar5);
  if (bVar3) {
    puVar5 = GetDMScriptRoot();
    puVar5 = GetCurrentExecutionTarget(puVar5);
    iVar6 = *(int *)(puVar5 + 0xcc);
    *(float *)(iVar6 + 0x80) = dirx;
    *(float *)(iVar6 + 0x84) = diry;
    *(float *)(iVar6 + 0x88) = dirz;
    FUN_007d2570(iVar6,3);
    FUN_004a67b8();
    fVar1 = *(float *)PTR_DAT_008fcb40;
    bVar7 = fminturnangle <= (float)(in_ST1 * (float10)fVar1);
    if (bVar7) {
      cVar4 = FUN_007d2678(*(undefined4 *)(puVar5 + 0xcc),3);
      if (cVar4 == '\0') {
        _System_LStrAsg((char **)(*(int *)(puVar5 + 0xcc) + 0x4c),sturnright);
      }
      else {
        _System_LStrAsg((char **)(*(int *)(puVar5 + 0xcc) + 0x4c),sturnleft);
      }
      _System_LStrAsg((char **)(*(int *)(puVar5 + 0xcc) + 0x50),sidle);
      if (busecycles) {
        *(byte *)(*(int *)(puVar5 + 0xcc) + 0x49) = *(byte *)(*(int *)(puVar5 + 0xcc) + 0x49) | 1;
      }
      else {
        *(byte *)(*(int *)(puVar5 + 0xcc) + 0x49) = *(byte *)(*(int *)(puVar5 + 0xcc) + 0x49) & 0xfe
        ;
      }
      if (animtimeinterval < 1) {
        animtimeinterval = 1000;
      }
      iVar6 = FUN_004a6a6c();
      iVar6 = iVar6 + -1;
      if (iVar6 < 1) {
        iVar6 = 1;
      }
      iVar2 = *(int *)(puVar5 + 0xcc);
      *(float *)(iVar2 + 0x38) =
           ((float)*(int *)(iVar2 + 0x34) * (float)(in_ST1 * (float10)fVar1)) /
           (float)(animtimeinterval * iVar6);
      *(int *)(iVar2 + 0x128) = iVar6;
      FUN_007d2788(iVar2,CONCAT31((int3)((uint)iVar2 >> 8),3));
    }
  }
  return bVar7;
}

