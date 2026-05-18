// addr:     006abfb0
// name:     SetMapNeeded
// signature: DWS-native: procedure SetMapNeeded(filen,zonen,presetn:String;w,h,c,k0,k1,setind,seasind,watind:Integer;mapinffile,trigfile,sndvolfile,ambsndfile,inimachfile,inimachstate,guifile,guistate,lightname,casttype,poststate:String;border,needed:Boolean)
// body_size: 632
// callers:   (none)
// callees:   GetDMScriptRoot, _System_LStrAddRef, _System_LStrArrayClr, _System_LStrAsg, _System_PackInt64
// ----------------------------------------------------------------------


/* DWS-native: procedure
   SetMapNeeded(filen,zonen,presetn:String;w,h,c,k0,k1,setind,seasind,watind:Integer;mapinffile,trigfile,sndvolfile,ambsndfile,inimachfile,inimachstate,guifile,guistate,lightname,casttype,poststate:String;border,needed:Boolean)
    */

void __stdcall
SetMapNeeded(char *filen,char *zonen,char *presetn,int w,int h,int c,int k0,int k1,int setind,
            int seasind,int watind,char *mapinffile,char *trigfile,char *sndvolfile,char *ambsndfile
            ,char *inimachfile,char *inimachstate,char *guifile,char *guistate,char *lightname,
            char *casttype,char *poststate,bool border,bool needed)

{
  int iVar1;
  undefined *puVar2;
  undefined4 uVar3;
  undefined4 extraout_EDX;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_10;
  undefined1 *puStack_c;
  undefined1 *puStack_8;
  
  puStack_8 = (undefined1 *)0x6abfbb;
  _System_LStrAddRef(filen);
  puStack_8 = (undefined1 *)0x6abfc3;
  _System_LStrAddRef(zonen);
  puStack_8 = (undefined1 *)0x6abfcb;
  _System_LStrAddRef(presetn);
  puStack_8 = (undefined1 *)0x6abfd3;
  _System_LStrAddRef(mapinffile);
  puStack_8 = (undefined1 *)0x6abfdb;
  _System_LStrAddRef(trigfile);
  puStack_8 = (undefined1 *)0x6abfe3;
  _System_LStrAddRef(sndvolfile);
  puStack_8 = (undefined1 *)0x6abfeb;
  _System_LStrAddRef(ambsndfile);
  puStack_8 = (undefined1 *)0x6abff3;
  _System_LStrAddRef(inimachfile);
  puStack_8 = (undefined1 *)0x6abffb;
  _System_LStrAddRef(inimachstate);
  puStack_8 = (undefined1 *)0x6ac003;
  _System_LStrAddRef(guifile);
  puStack_8 = (undefined1 *)0x6ac00b;
  _System_LStrAddRef(guistate);
  puStack_8 = (undefined1 *)0x6ac013;
  _System_LStrAddRef(lightname);
  puStack_8 = (undefined1 *)0x6ac01b;
  _System_LStrAddRef(casttype);
  puStack_8 = (undefined1 *)0x6ac023;
  _System_LStrAddRef(poststate);
  puStack_c = &LAB_006ac228;
  uStack_10 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_10;
  puStack_8 = &stack0xfffffffc;
  puVar2 = GetDMScriptRoot();
  *(bool *)(*(int *)(puVar2 + 0x4c) + 0xf1) = needed;
  puVar2 = GetDMScriptRoot();
  _System_LStrAsg((char **)(*(int *)(puVar2 + 0x4c) + 0xf4),filen);
  puVar2 = GetDMScriptRoot();
  _System_LStrAsg((char **)(*(int *)(puVar2 + 0x4c) + 0xf8),zonen);
  puVar2 = GetDMScriptRoot();
  _System_LStrAsg((char **)(*(int *)(puVar2 + 0x4c) + 0xfc),presetn);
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
  *(bool *)(*(int *)(puVar2 + 0x4c) + 0x14c) = border;
  puVar2 = GetDMScriptRoot();
  _System_LStrAsg((char **)(*(int *)(puVar2 + 0x4c) + 0x150),poststate);
  *in_FS_OFFSET = uStack_10;
  puStack_8 = &LAB_006ac22f;
  puStack_c = (undefined1 *)0x6ac21a;
  _System_LStrArrayClr(&filen,3);
  puStack_c = (undefined1 *)0x6ac227;
  _System_LStrArrayClr(&mapinffile,0xb);
  return;
}

