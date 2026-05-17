// addr:     006b3120
// name:     RandomHeightTerrain
// signature: DWS-native: procedure RandomHeightTerrain(const x, y: Integer; const round: Boolean; const mb: Integer; const delta: Float)
// body_size: 53
// callers:   (none)
// callees:   FUN_00705944, FUN_007101f8, FUN_0080f978
// ----------------------------------------------------------------------


/* DWS-native: procedure RandomHeightTerrain(const x, y: Integer; const round: Boolean; const mb:
   Integer; const delta: Float) */

void RandomHeightTerrain(void)

{
  int iVar1;
  uint uVar2;
  uint uVar3;
  undefined4 uVar4;
  undefined4 in_stack_00000004;
  undefined4 in_stack_00000008;
  byte in_stack_0000000c;
  byte in_stack_00000010;
  undefined4 in_stack_00000014;
  
  iVar1 = FUN_00705944();
  if (*(int *)(iVar1 + 0x4c) != 0) {
    uVar2 = (uint)in_stack_0000000c;
    uVar3 = (uint)in_stack_00000010;
    iVar1 = FUN_00705944();
    uVar4 = FUN_007101f8(*(undefined4 *)(iVar1 + 0x4c));
    FUN_0080f978(uVar4,in_stack_00000004,in_stack_00000008,in_stack_00000014,uVar3,uVar2);
  }
  return;
}

