// addr:     006abdbc
// name:     GetMapNeeded
// signature: DWS-native: procedure GetMapNeeded(var filen,zonen,presetn:String;var w,h,c,k0,k1,setind,seasind,watind:Integer;var mapinffile,trigfile,sndvolfile,ambsndfile,inimachfile,inimachstate,guifile,guistate,lightname,casttype,poststate:String;var border,needed:Boolean)
// body_size: 498
// callers:   (none)
// callees:   GetDMScriptRoot, _System_LStrAsg, _System_UnpackInt64
// ----------------------------------------------------------------------


/* DWS-native: procedure GetMapNeeded(var filen,zonen,presetn:String;var
   w,h,c,k0,k1,setind,seasind,watind:Integer;var
   mapinffile,trigfile,sndvolfile,ambsndfile,inimachfile,inimachstate,guifile,guistate,lightname,casttype,poststate:String;var
   border,needed:Boolean) */

void __stdcall
GetMapNeeded(char **filen,char *zonen,char *presetn,int *w,int h,int c,int k0,int k1,int setind,
            int seasind,int watind,char **mapinffile,char *trigfile,char *sndvolfile,
            char *ambsndfile,char *inimachfile,char *inimachstate,char *guifile,char *guistate,
            char *lightname,char *casttype,char *poststate,bool *border,bool needed)

{
  undefined *puVar1;
  int _unused_ecx;
  undefined3 in_stack_00000061;
  
  puVar1 = GetDMScriptRoot();
  *_needed = *(undefined1 *)(*(int *)(puVar1 + 0x4c) + 0xf1);
  puVar1 = GetDMScriptRoot();
  _System_LStrAsg(filen,*(char **)(*(int *)(puVar1 + 0x4c) + 0xf4));
  puVar1 = GetDMScriptRoot();
  _System_LStrAsg((char **)zonen,*(char **)(*(int *)(puVar1 + 0x4c) + 0xf8));
  puVar1 = GetDMScriptRoot();
  _System_LStrAsg((char **)presetn,*(char **)(*(int *)(puVar1 + 0x4c) + 0xfc));
  puVar1 = GetDMScriptRoot();
  *w = *(int *)(*(int *)(puVar1 + 0x4c) + 0x100);
  puVar1 = GetDMScriptRoot();
  *(undefined4 *)h = *(undefined4 *)(*(int *)(puVar1 + 0x4c) + 0x104);
  puVar1 = GetDMScriptRoot();
  *(undefined4 *)c = *(undefined4 *)(*(int *)(puVar1 + 0x4c) + 0x108);
  puVar1 = GetDMScriptRoot();
  _System_UnpackInt64((int *)k0,(int *)k1,_unused_ecx,*(int *)(*(int *)(puVar1 + 0x4c) + 0x110),
                      *(int *)(*(int *)(puVar1 + 0x4c) + 0x114));
  puVar1 = GetDMScriptRoot();
  *(undefined4 *)setind = *(undefined4 *)(*(int *)(puVar1 + 0x4c) + 0x118);
  puVar1 = GetDMScriptRoot();
  *(undefined4 *)seasind = *(undefined4 *)(*(int *)(puVar1 + 0x4c) + 0x11c);
  puVar1 = GetDMScriptRoot();
  *(undefined4 *)watind = *(undefined4 *)(*(int *)(puVar1 + 0x4c) + 0x120);
  puVar1 = GetDMScriptRoot();
  _System_LStrAsg(mapinffile,*(char **)(*(int *)(puVar1 + 0x4c) + 0x124));
  puVar1 = GetDMScriptRoot();
  _System_LStrAsg((char **)trigfile,*(char **)(*(int *)(puVar1 + 0x4c) + 0x128));
  puVar1 = GetDMScriptRoot();
  _System_LStrAsg((char **)sndvolfile,*(char **)(*(int *)(puVar1 + 0x4c) + 300));
  puVar1 = GetDMScriptRoot();
  _System_LStrAsg((char **)ambsndfile,*(char **)(*(int *)(puVar1 + 0x4c) + 0x130));
  puVar1 = GetDMScriptRoot();
  _System_LStrAsg((char **)inimachfile,*(char **)(*(int *)(puVar1 + 0x4c) + 0x134));
  puVar1 = GetDMScriptRoot();
  _System_LStrAsg((char **)inimachstate,*(char **)(*(int *)(puVar1 + 0x4c) + 0x138));
  puVar1 = GetDMScriptRoot();
  _System_LStrAsg((char **)guifile,*(char **)(*(int *)(puVar1 + 0x4c) + 0x13c));
  puVar1 = GetDMScriptRoot();
  _System_LStrAsg((char **)guistate,*(char **)(*(int *)(puVar1 + 0x4c) + 0x140));
  puVar1 = GetDMScriptRoot();
  _System_LStrAsg((char **)lightname,*(char **)(*(int *)(puVar1 + 0x4c) + 0x144));
  puVar1 = GetDMScriptRoot();
  _System_LStrAsg((char **)casttype,*(char **)(*(int *)(puVar1 + 0x4c) + 0x148));
  puVar1 = GetDMScriptRoot();
  *border = *(bool *)(*(int *)(puVar1 + 0x4c) + 0x14c);
  puVar1 = GetDMScriptRoot();
  _System_LStrAsg((char **)poststate,*(char **)(*(int *)(puVar1 + 0x4c) + 0x150));
  return;
}

