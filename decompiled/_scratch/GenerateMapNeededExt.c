// addr:     006aba18
// name:     GenerateMapNeededExt
// signature: DWS-native: procedure GenerateMapNeededExt(const filename, zonename, presetname: String; const w,h,c,k0,k1,setind,seasind,watind: Integer; const mapinffile, trigfile, sndvolfile, ambsndfile, inimachfile, inimachstate, guifile, guistate, lightname, casttype: String)
// body_size: 463
// callers:   (none)
// callees:   GetDMScriptRoot, _System_LStrAsg, _System_LStrClr, _System_PackInt64
// ----------------------------------------------------------------------


/* DWS-native: procedure GenerateMapNeededExt(const filename, zonename, presetname: String; const
   w,h,c,k0,k1,setind,seasind,watind: Integer; const mapinffile, trigfile, sndvolfile, ambsndfile,
   inimachfile, inimachstate, guifile, guistate, lightname, casttype: String) */

void __stdcall
GenerateMapNeededExt
          (char *filename,char *zonename,char *presetname,int w,int h,int c,int k0,int k1,int setind
          ,int seasind,int watind,char *mapinffile,char *trigfile,char *sndvolfile,char *ambsndfile,
          char *inimachfile,char *inimachstate,char *guifile,char *guistate,char *lightname,
          char *casttype)

{
  int iVar1;
  undefined *puVar2;
  undefined4 uVar3;
  undefined4 extraout_EDX;
  
  puVar2 = GetDMScriptRoot();
  *(undefined1 *)(*(int *)(puVar2 + 0x4c) + 0xf1) = 1;
  puVar2 = GetDMScriptRoot();
  _System_LStrAsg((char **)(*(int *)(puVar2 + 0x4c) + 0xf4),filename);
  puVar2 = GetDMScriptRoot();
  _System_LStrAsg((char **)(*(int *)(puVar2 + 0x4c) + 0xf8),zonename);
  puVar2 = GetDMScriptRoot();
  _System_LStrAsg((char **)(*(int *)(puVar2 + 0x4c) + 0xfc),presetname);
  puVar2 = GetDMScriptRoot();
  *(int *)(*(int *)(puVar2 + 0x4c) + 0x100) = w;
  puVar2 = GetDMScriptRoot();
  *(int *)(*(int *)(puVar2 + 0x4c) + 0x104) = h;
  puVar2 = GetDMScriptRoot();
  *(int *)(*(int *)(puVar2 + 0x4c) + 0x108) = c;
  uVar3 = _System_PackInt64(k0,k1);
  puVar2 = GetDMScriptRoot();
  iVar1 = *(int *)(puVar2 + 0x4c);
  *(undefined4 *)(iVar1 + 0x110) = uVar3;
  *(undefined4 *)(iVar1 + 0x114) = extraout_EDX;
  puVar2 = GetDMScriptRoot();
  *(int *)(*(int *)(puVar2 + 0x4c) + 0x118) = setind;
  puVar2 = GetDMScriptRoot();
  *(int *)(*(int *)(puVar2 + 0x4c) + 0x11c) = seasind;
  puVar2 = GetDMScriptRoot();
  *(int *)(*(int *)(puVar2 + 0x4c) + 0x120) = watind;
  puVar2 = GetDMScriptRoot();
  _System_LStrAsg((char **)(*(int *)(puVar2 + 0x4c) + 0x124),mapinffile);
  puVar2 = GetDMScriptRoot();
  _System_LStrAsg((char **)(*(int *)(puVar2 + 0x4c) + 0x128),trigfile);
  puVar2 = GetDMScriptRoot();
  _System_LStrAsg((char **)(*(int *)(puVar2 + 0x4c) + 300),sndvolfile);
  puVar2 = GetDMScriptRoot();
  _System_LStrAsg((char **)(*(int *)(puVar2 + 0x4c) + 0x130),ambsndfile);
  puVar2 = GetDMScriptRoot();
  _System_LStrAsg((char **)(*(int *)(puVar2 + 0x4c) + 0x134),inimachfile);
  puVar2 = GetDMScriptRoot();
  _System_LStrAsg((char **)(*(int *)(puVar2 + 0x4c) + 0x138),inimachstate);
  puVar2 = GetDMScriptRoot();
  _System_LStrAsg((char **)(*(int *)(puVar2 + 0x4c) + 0x13c),guifile);
  puVar2 = GetDMScriptRoot();
  _System_LStrAsg((char **)(*(int *)(puVar2 + 0x4c) + 0x140),guistate);
  puVar2 = GetDMScriptRoot();
  _System_LStrAsg((char **)(*(int *)(puVar2 + 0x4c) + 0x144),lightname);
  puVar2 = GetDMScriptRoot();
  _System_LStrAsg((char **)(*(int *)(puVar2 + 0x4c) + 0x148),casttype);
  puVar2 = GetDMScriptRoot();
  *(undefined1 *)(*(int *)(puVar2 + 0x4c) + 0x14c) = 1;
  puVar2 = GetDMScriptRoot();
  _System_LStrClr((char **)(*(int *)(puVar2 + 0x4c) + 0x150));
  return;
}

