// addr:     0064c2ec
// name:     GetGameObjectFloatValueByHandle
// signature: DWS-native: function GetGameObjectFloatValueByHandle(gohandle: Integer; const key: String): Float
// body_size: 68
// callers:   (none)
// callees:   FUN_007c32ec, FUN_007c330c, FUN_00863fdc, GetDMScriptRoot, ValidateGameObjectHandle
// ----------------------------------------------------------------------


/* DWS-native: function GetGameObjectFloatValueByHandle(gohandle: Integer; const key: String): Float
    */

float __stdcall GetGameObjectFloatValueByHandle(int gohandle,char *key)

{
  undefined *root;
  int iVar1;
  float fVar2;
  undefined4 uVar3;
  
  root = GetDMScriptRoot();
  iVar1 = ValidateGameObjectHandle(root,gohandle);
  fVar2 = 0.0;
  if (iVar1 != 0) {
    fVar2 = (float)FUN_007c330c(iVar1);
    if (SUB41(fVar2,0) != '\0') {
      uVar3 = FUN_007c32ec(iVar1);
      fVar2 = (float)FUN_00863fdc(uVar3,key);
    }
  }
  return fVar2;
}

