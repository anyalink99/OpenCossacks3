// =============================================================== //
// Bucket: pfx/_misc
// Functions: 14
// =============================================================== //
//
// Table of contents:
//   GetPFXAnimatedSpriteFXManagerExisted                         @ 006df8c0  body=32, c=0/2
//   GetPFXAtmosphereFXManagerExisted                             @ 006df880  body=32, c=0/2
//   GetPFXFountainFXManagerExisted                               @ 006df840  body=32, c=0/2
//   GetPFXManagerExisted                                         @ 006deaa0  body=37, c=0/2
//   GetPFXManagerType                                            @ 006deb1c  body=80, c=0/5
//   GetPFXSpriteFXManagerExisted                                 @ 006df8a0  body=32, c=0/2
//   GetPFXThorFXManagerExisted                                   @ 006df8e0  body=32, c=0/2
//   GetPFXThorFXManagerMaxPoints                                 @ 006df900  body=61, c=0/3
//   GetPFXTracerFXManagerExisted                                 @ 006df820  body=32, c=0/2
//   GetPFXTrailFXManagerExisted                                  @ 006df860  body=32, c=0/2
//   LoadPFXManagerFromParser                                     @ 006dec20  body=61, c=0/4
//   SavePFXManagerToParser                                       @ 006debe0  body=61, c=0/4
//   SetPFXManagerType                                            @ 006deb6c  body=69, c=0/4
//   SetPFXThorFXManagerMaxPoints                                 @ 006df940  body=62, c=0/4
//
// =============================================================== //

// --- GetPFXAnimatedSpriteFXManagerExisted  @006df8c0  body=32  c=0/2 ---
//   callees: FUN_00760984, GetDMScriptRoot


/* DWS-native: function GetPFXAnimatedSpriteFXManagerExisted(const managername: String): Boolean */

bool __stdcall GetPFXAnimatedSpriteFXManagerExisted(char *managername)

{
  undefined1 uVar1;
  undefined *puVar2;
  
  puVar2 = GetDMScriptRoot();
  uVar1 = FUN_00760984(*(undefined4 *)(*(int *)(*(int *)(puVar2 + 0x4c) + 0x50) + 0x88),managername)
  ;
  return (bool)uVar1;
}


// --- GetPFXAtmosphereFXManagerExisted  @006df880  body=32  c=0/2 ---
//   callees: FUN_00760944, GetDMScriptRoot


/* DWS-native: function GetPFXAtmosphereFXManagerExisted(const managername: String): Boolean */

bool __stdcall GetPFXAtmosphereFXManagerExisted(char *managername)

{
  undefined1 uVar1;
  undefined *puVar2;
  
  puVar2 = GetDMScriptRoot();
  uVar1 = FUN_00760944(*(undefined4 *)(*(int *)(*(int *)(puVar2 + 0x4c) + 0x50) + 0x88),managername)
  ;
  return (bool)uVar1;
}


// --- GetPFXFountainFXManagerExisted  @006df840  body=32  c=0/2 ---
//   callees: FUN_00760904, GetDMScriptRoot


/* DWS-native: function GetPFXFountainFXManagerExisted(const managername: String): Boolean */

bool __stdcall GetPFXFountainFXManagerExisted(char *managername)

{
  undefined1 uVar1;
  undefined *puVar2;
  
  puVar2 = GetDMScriptRoot();
  uVar1 = FUN_00760904(*(undefined4 *)(*(int *)(*(int *)(puVar2 + 0x4c) + 0x50) + 0x88),managername)
  ;
  return (bool)uVar1;
}


// --- GetPFXManagerExisted  @006deaa0  body=37  c=0/2 ---
//   callees: FUN_0076046c, GetDMScriptRoot


/* DWS-native: function GetPFXManagerExisted(const managername: String): Boolean */

bool __stdcall GetPFXManagerExisted(char *managername)

{
  undefined *puVar1;
  int iVar2;
  
  puVar1 = GetDMScriptRoot();
  iVar2 = FUN_0076046c(*(undefined4 *)(*(int *)(*(int *)(puVar1 + 0x4c) + 0x50) + 0x88),managername)
  ;
  return iVar2 != 0;
}


// --- GetPFXManagerType  @006deb1c  body=80  c=0/5 ---
//   callees: FUN_0075f3c0, FUN_0076046c, GetDMScriptRoot, _System_LStrAsg, _System_LStrClr


/* DWS-native: function GetPFXManagerType(const managername: String): String */

char * __stdcall GetPFXManagerType(char *managername)

{
  undefined *puVar1;
  int iVar2;
  uint uVar3;
  undefined4 in_stack_00000008;
  
  puVar1 = GetDMScriptRoot();
  iVar2 = FUN_0076046c(*(undefined4 *)(*(int *)(*(int *)(puVar1 + 0x4c) + 0x50) + 0x88),
                       in_stack_00000008);
  if (iVar2 == 0) {
    managername = _System_LStrClr((char **)managername);
  }
  else {
    uVar3 = FUN_0075f3c0(iVar2);
    _System_LStrAsg((char **)managername,*(char **)(PTR_PTR_008fbdf4 + (uVar3 & 0x7f) * 4));
  }
  return managername;
}


// --- GetPFXSpriteFXManagerExisted  @006df8a0  body=32  c=0/2 ---
//   callees: FUN_00760964, GetDMScriptRoot


/* DWS-native: function GetPFXSpriteFXManagerExisted(const managername: String): Boolean */

bool __stdcall GetPFXSpriteFXManagerExisted(char *managername)

{
  undefined1 uVar1;
  undefined *puVar2;
  
  puVar2 = GetDMScriptRoot();
  uVar1 = FUN_00760964(*(undefined4 *)(*(int *)(*(int *)(puVar2 + 0x4c) + 0x50) + 0x88),managername)
  ;
  return (bool)uVar1;
}


// --- GetPFXThorFXManagerExisted  @006df8e0  body=32  c=0/2 ---
//   callees: FUN_007608e4, GetDMScriptRoot


/* DWS-native: function GetPFXThorFXManagerExisted(const managername: String): Boolean */

bool __stdcall GetPFXThorFXManagerExisted(char *managername)

{
  undefined1 uVar1;
  undefined *puVar2;
  
  puVar2 = GetDMScriptRoot();
  uVar1 = FUN_007608e4(*(undefined4 *)(*(int *)(*(int *)(puVar2 + 0x4c) + 0x50) + 0x88),managername)
  ;
  return (bool)uVar1;
}


// --- GetPFXThorFXManagerMaxPoints  @006df900  body=61  c=0/3 ---
//   callees: FUN_0075f3c0, FUN_0076046c, GetDMScriptRoot


/* DWS-native: function GetPFXThorFXManagerMaxPoints(const managername: String): Integer */

int __stdcall GetPFXThorFXManagerMaxPoints(char *managername)

{
  char cVar1;
  undefined *puVar2;
  int iVar3;
  
  puVar2 = GetDMScriptRoot();
  iVar3 = FUN_0076046c(*(undefined4 *)(*(int *)(*(int *)(puVar2 + 0x4c) + 0x50) + 0x88),managername)
  ;
  if ((iVar3 != 0) && (cVar1 = FUN_0075f3c0(iVar3), cVar1 == '\x04')) {
    return *(int *)(*(int *)(iVar3 + 0x10) + 0x3c);
  }
  return 0;
}


// --- GetPFXTracerFXManagerExisted  @006df820  body=32  c=0/2 ---
//   callees: FUN_007608c4, GetDMScriptRoot


/* DWS-native: function GetPFXTracerFXManagerExisted(const managername: String): Boolean */

bool __stdcall GetPFXTracerFXManagerExisted(char *managername)

{
  undefined1 uVar1;
  undefined *puVar2;
  
  puVar2 = GetDMScriptRoot();
  uVar1 = FUN_007608c4(*(undefined4 *)(*(int *)(*(int *)(puVar2 + 0x4c) + 0x50) + 0x88),managername)
  ;
  return (bool)uVar1;
}


// --- GetPFXTrailFXManagerExisted  @006df860  body=32  c=0/2 ---
//   callees: FUN_00760924, GetDMScriptRoot


/* DWS-native: function GetPFXTrailFXManagerExisted(const managername: String): Boolean */

bool __stdcall GetPFXTrailFXManagerExisted(char *managername)

{
  undefined1 uVar1;
  undefined *puVar2;
  
  puVar2 = GetDMScriptRoot();
  uVar1 = FUN_00760924(*(undefined4 *)(*(int *)(*(int *)(puVar2 + 0x4c) + 0x50) + 0x88),managername)
  ;
  return (bool)uVar1;
}


// --- LoadPFXManagerFromParser  @006dec20  body=61  c=0/4 ---
//   callees: FUN_006d88c4, FUN_0075fee0, FUN_0076046c, GetDMScriptRoot


/* DWS-native: procedure LoadPFXManagerFromParser(const managername: String; const parser: Integer)
    */

void __stdcall LoadPFXManagerFromParser(char *managername,int parser)

{
  undefined *puVar1;
  int iVar2;
  int iVar3;
  
  puVar1 = GetDMScriptRoot();
  iVar2 = FUN_0076046c(*(undefined4 *)(*(int *)(*(int *)(puVar1 + 0x4c) + 0x50) + 0x88),managername)
  ;
  iVar3 = FUN_006d88c4(parser);
  if ((iVar2 != 0) && (iVar3 != 0)) {
    FUN_0075fee0(iVar2,iVar3);
  }
  return;
}


// --- SavePFXManagerToParser  @006debe0  body=61  c=0/4 ---
//   callees: FUN_006d88c4, FUN_00760124, FUN_0076046c, GetDMScriptRoot


/* DWS-native: procedure SavePFXManagerToParser(const managername: String; const parser: Integer) */

void __stdcall SavePFXManagerToParser(char *managername,int parser)

{
  undefined *puVar1;
  int iVar2;
  int iVar3;
  
  puVar1 = GetDMScriptRoot();
  iVar2 = FUN_0076046c(*(undefined4 *)(*(int *)(*(int *)(puVar1 + 0x4c) + 0x50) + 0x88),managername)
  ;
  iVar3 = FUN_006d88c4(parser);
  if ((iVar2 != 0) && (iVar3 != 0)) {
    FUN_00760124(iVar2,iVar3);
  }
  return;
}


// --- SetPFXManagerType  @006deb6c  body=69  c=0/4 ---
//   callees: FUN_0075f490, FUN_0076046c, FUN_00895358, GetDMScriptRoot


/* DWS-native: procedure SetPFXManagerType(const managername, pfxtype: String) */

void __stdcall SetPFXManagerType(char *managername,char *pfxtype)

{
  undefined *puVar1;
  int iVar2;
  undefined4 uVar3;
  
  puVar1 = GetDMScriptRoot();
  iVar2 = FUN_0076046c(*(undefined4 *)(*(int *)(*(int *)(puVar1 + 0x4c) + 0x50) + 0x88),managername)
  ;
  if (iVar2 != 0) {
    uVar3 = FUN_00895358(PTR_PTR_008fbdf4,9,pfxtype,0);
    FUN_0075f490(iVar2,uVar3);
  }
  return;
}


// --- SetPFXThorFXManagerMaxPoints  @006df940  body=62  c=0/4 ---
//   callees: FUN_0075f3c0, FUN_0076046c, FUN_0087e6a4, GetDMScriptRoot


/* DWS-native: procedure SetPFXThorFXManagerMaxPoints(const managername: String; const val: Integer)
    */

void __stdcall SetPFXThorFXManagerMaxPoints(char *managername,int val)

{
  char cVar1;
  undefined *puVar2;
  int iVar3;
  
  puVar2 = GetDMScriptRoot();
  iVar3 = FUN_0076046c(*(undefined4 *)(*(int *)(*(int *)(puVar2 + 0x4c) + 0x50) + 0x88),managername)
  ;
  if (iVar3 != 0) {
    cVar1 = FUN_0075f3c0(iVar3);
    if (cVar1 == '\x04') {
      FUN_0087e6a4(*(undefined4 *)(iVar3 + 0x10),val);
    }
  }
  return;
}


