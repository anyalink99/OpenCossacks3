// addr:     006af2b0
// name:     GetAIRegionExtendsByHandle
// signature: DWS-native: procedure GetAIRegionExtendsByHandle(const reghnd: Integer; var minx, miny, maxx, maxy: Float)
// body_size: 83
// callers:   (none)
// callees:   GetDMScriptRoot, ValidateAIRegionHandle
// ----------------------------------------------------------------------


/* DWS-native: procedure GetAIRegionExtendsByHandle(const reghnd: Integer; var minx, miny, maxx,
   maxy: Float) */

void __stdcall GetAIRegionExtendsByHandle(int reghnd,float *minx,float miny,float maxx,float maxy)

{
  undefined *root;
  int iVar1;
  
  root = GetDMScriptRoot();
  iVar1 = ValidateAIRegionHandle(root,reghnd);
  if (iVar1 == 0) {
    *minx = 0.0;
    *(undefined4 *)miny = 0;
    *(undefined4 *)maxx = 0;
    *(undefined4 *)maxy = 0;
  }
  else {
    *minx = *(float *)(iVar1 + 0x14);
    *(undefined4 *)miny = *(undefined4 *)(iVar1 + 0x18);
    *(undefined4 *)maxx = *(undefined4 *)(iVar1 + 0x1c);
    *(undefined4 *)maxy = *(undefined4 *)(iVar1 + 0x20);
  }
  return;
}

