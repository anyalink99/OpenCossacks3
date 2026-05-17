// =============================================================== //
// Bucket: pfx/_misc
// Functions: 14
// =============================================================== //
//
// Table of contents:
//   GetPFXAnimatedSpriteFXManagerExisted                         @ 006df8c0  body=32, callers=0
//   GetPFXAtmosphereFXManagerExisted                             @ 006df880  body=32, callers=0
//   GetPFXFountainFXManagerExisted                               @ 006df840  body=32, callers=0
//   GetPFXManagerExisted                                         @ 006deaa0  body=37, callers=0
//   GetPFXManagerType                                            @ 006deb1c  body=80, callers=0
//   GetPFXSpriteFXManagerExisted                                 @ 006df8a0  body=32, callers=0
//   GetPFXThorFXManagerExisted                                   @ 006df8e0  body=32, callers=0
//   GetPFXThorFXManagerMaxPoints                                 @ 006df900  body=61, callers=0
//   GetPFXTracerFXManagerExisted                                 @ 006df820  body=32, callers=0
//   GetPFXTrailFXManagerExisted                                  @ 006df860  body=32, callers=0
//   LoadPFXManagerFromParser                                     @ 006dec20  body=61, callers=0
//   SavePFXManagerToParser                                       @ 006debe0  body=61, callers=0
//   SetPFXManagerType                                            @ 006deb6c  body=69, callers=0
//   SetPFXThorFXManagerMaxPoints                                 @ 006df940  body=62, callers=0
//
// =============================================================== //

// ====================================================================== //
// addr:      006df8c0
// name:      GetPFXAnimatedSpriteFXManagerExisted
// signature: DWS-native: function GetPFXAnimatedSpriteFXManagerExisted(const managername: String): Boolean
// body_size: 32
// callers (0): (none)
// callees (2): FUN_00760984, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetPFXAnimatedSpriteFXManagerExisted(const managername: String): Boolean */

bool __stdcall GetPFXAnimatedSpriteFXManagerExisted(char *managername)

{
  undefined1 uVar1;
  int iVar2;
  
  iVar2 = GetDMScriptRoot();
  uVar1 = FUN_00760984(*(undefined4 *)(*(int *)(*(int *)(iVar2 + 0x4c) + 0x50) + 0x88),managername);
  return (bool)uVar1;
}


// ====================================================================== //
// addr:      006df880
// name:      GetPFXAtmosphereFXManagerExisted
// signature: DWS-native: function GetPFXAtmosphereFXManagerExisted(const managername: String): Boolean
// body_size: 32
// callers (0): (none)
// callees (2): FUN_00760944, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetPFXAtmosphereFXManagerExisted(const managername: String): Boolean */

bool __stdcall GetPFXAtmosphereFXManagerExisted(char *managername)

{
  undefined1 uVar1;
  int iVar2;
  
  iVar2 = GetDMScriptRoot();
  uVar1 = FUN_00760944(*(undefined4 *)(*(int *)(*(int *)(iVar2 + 0x4c) + 0x50) + 0x88),managername);
  return (bool)uVar1;
}


// ====================================================================== //
// addr:      006df840
// name:      GetPFXFountainFXManagerExisted
// signature: DWS-native: function GetPFXFountainFXManagerExisted(const managername: String): Boolean
// body_size: 32
// callers (0): (none)
// callees (2): FUN_00760904, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetPFXFountainFXManagerExisted(const managername: String): Boolean */

bool __stdcall GetPFXFountainFXManagerExisted(char *managername)

{
  undefined1 uVar1;
  int iVar2;
  
  iVar2 = GetDMScriptRoot();
  uVar1 = FUN_00760904(*(undefined4 *)(*(int *)(*(int *)(iVar2 + 0x4c) + 0x50) + 0x88),managername);
  return (bool)uVar1;
}


// ====================================================================== //
// addr:      006deaa0
// name:      GetPFXManagerExisted
// signature: DWS-native: function GetPFXManagerExisted(const managername: String): Boolean
// body_size: 37
// callers (0): (none)
// callees (2): FUN_0076046c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetPFXManagerExisted(const managername: String): Boolean */

bool __stdcall GetPFXManagerExisted(char *managername)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_0076046c(*(undefined4 *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x50) + 0x88),managername);
  return iVar1 != 0;
}


// ====================================================================== //
// addr:      006deb1c
// name:      GetPFXManagerType
// signature: DWS-native: function GetPFXManagerType(const managername: String): String
// body_size: 80
// callers (0): (none)
// callees (5): FUN_00405400, FUN_00405454, FUN_0075f3c0, FUN_0076046c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetPFXManagerType(const managername: String): String */

char * __stdcall GetPFXManagerType(char *managername)

{
  int iVar1;
  uint uVar2;
  char *pcVar3;
  undefined4 in_stack_00000008;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_0076046c(*(undefined4 *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x50) + 0x88),
                       in_stack_00000008);
  if (iVar1 == 0) {
    pcVar3 = (char *)FUN_00405400(managername);
  }
  else {
    uVar2 = FUN_0075f3c0(iVar1);
    pcVar3 = (char *)FUN_00405454(managername,*(undefined4 *)(PTR_PTR_008fbdf4 + (uVar2 & 0x7f) * 4)
                                 );
  }
  return pcVar3;
}


// ====================================================================== //
// addr:      006df8a0
// name:      GetPFXSpriteFXManagerExisted
// signature: DWS-native: function GetPFXSpriteFXManagerExisted(const managername: String): Boolean
// body_size: 32
// callers (0): (none)
// callees (2): FUN_00760964, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetPFXSpriteFXManagerExisted(const managername: String): Boolean */

bool __stdcall GetPFXSpriteFXManagerExisted(char *managername)

{
  undefined1 uVar1;
  int iVar2;
  
  iVar2 = GetDMScriptRoot();
  uVar1 = FUN_00760964(*(undefined4 *)(*(int *)(*(int *)(iVar2 + 0x4c) + 0x50) + 0x88),managername);
  return (bool)uVar1;
}


// ====================================================================== //
// addr:      006df8e0
// name:      GetPFXThorFXManagerExisted
// signature: DWS-native: function GetPFXThorFXManagerExisted(const managername: String): Boolean
// body_size: 32
// callers (0): (none)
// callees (2): FUN_007608e4, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetPFXThorFXManagerExisted(const managername: String): Boolean */

bool __stdcall GetPFXThorFXManagerExisted(char *managername)

{
  undefined1 uVar1;
  int iVar2;
  
  iVar2 = GetDMScriptRoot();
  uVar1 = FUN_007608e4(*(undefined4 *)(*(int *)(*(int *)(iVar2 + 0x4c) + 0x50) + 0x88),managername);
  return (bool)uVar1;
}


// ====================================================================== //
// addr:      006df900
// name:      GetPFXThorFXManagerMaxPoints
// signature: DWS-native: function GetPFXThorFXManagerMaxPoints(const managername: String): Integer
// body_size: 61
// callers (0): (none)
// callees (3): FUN_0075f3c0, FUN_0076046c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetPFXThorFXManagerMaxPoints(const managername: String): Integer */

int __stdcall GetPFXThorFXManagerMaxPoints(char *managername)

{
  char cVar1;
  int iVar2;
  
  iVar2 = GetDMScriptRoot();
  iVar2 = FUN_0076046c(*(undefined4 *)(*(int *)(*(int *)(iVar2 + 0x4c) + 0x50) + 0x88),managername);
  if ((iVar2 != 0) && (cVar1 = FUN_0075f3c0(iVar2), cVar1 == '\x04')) {
    return *(int *)(*(int *)(iVar2 + 0x10) + 0x3c);
  }
  return 0;
}


// ====================================================================== //
// addr:      006df820
// name:      GetPFXTracerFXManagerExisted
// signature: DWS-native: function GetPFXTracerFXManagerExisted(const managername: String): Boolean
// body_size: 32
// callers (0): (none)
// callees (2): FUN_007608c4, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetPFXTracerFXManagerExisted(const managername: String): Boolean */

bool __stdcall GetPFXTracerFXManagerExisted(char *managername)

{
  undefined1 uVar1;
  int iVar2;
  
  iVar2 = GetDMScriptRoot();
  uVar1 = FUN_007608c4(*(undefined4 *)(*(int *)(*(int *)(iVar2 + 0x4c) + 0x50) + 0x88),managername);
  return (bool)uVar1;
}


// ====================================================================== //
// addr:      006df860
// name:      GetPFXTrailFXManagerExisted
// signature: DWS-native: function GetPFXTrailFXManagerExisted(const managername: String): Boolean
// body_size: 32
// callers (0): (none)
// callees (2): FUN_00760924, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetPFXTrailFXManagerExisted(const managername: String): Boolean */

bool __stdcall GetPFXTrailFXManagerExisted(char *managername)

{
  undefined1 uVar1;
  int iVar2;
  
  iVar2 = GetDMScriptRoot();
  uVar1 = FUN_00760924(*(undefined4 *)(*(int *)(*(int *)(iVar2 + 0x4c) + 0x50) + 0x88),managername);
  return (bool)uVar1;
}


// ====================================================================== //
// addr:      006dec20
// name:      LoadPFXManagerFromParser
// signature: DWS-native: procedure LoadPFXManagerFromParser(const managername: String; const parser: Integer)
// body_size: 61
// callers (0): (none)
// callees (4): FUN_006d88c4, FUN_0075fee0, FUN_0076046c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure LoadPFXManagerFromParser(const managername: String; const parser: Integer)
    */

void __stdcall LoadPFXManagerFromParser(char *managername,int parser)

{
  int iVar1;
  int iVar2;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_0076046c(*(undefined4 *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x50) + 0x88),managername);
  iVar2 = FUN_006d88c4(parser);
  if ((iVar1 != 0) && (iVar2 != 0)) {
    FUN_0075fee0(iVar1,iVar2);
  }
  return;
}


// ====================================================================== //
// addr:      006debe0
// name:      SavePFXManagerToParser
// signature: DWS-native: procedure SavePFXManagerToParser(const managername: String; const parser: Integer)
// body_size: 61
// callers (0): (none)
// callees (4): FUN_006d88c4, FUN_00760124, FUN_0076046c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SavePFXManagerToParser(const managername: String; const parser: Integer) */

void __stdcall SavePFXManagerToParser(char *managername,int parser)

{
  int iVar1;
  int iVar2;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_0076046c(*(undefined4 *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x50) + 0x88),managername);
  iVar2 = FUN_006d88c4(parser);
  if ((iVar1 != 0) && (iVar2 != 0)) {
    FUN_00760124(iVar1,iVar2);
  }
  return;
}


// ====================================================================== //
// addr:      006deb6c
// name:      SetPFXManagerType
// signature: DWS-native: procedure SetPFXManagerType(const managername, pfxtype: String)
// body_size: 69
// callers (0): (none)
// callees (4): FUN_0075f490, FUN_0076046c, FUN_00895358, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetPFXManagerType(const managername, pfxtype: String) */

void __stdcall SetPFXManagerType(char *managername,char *pfxtype)

{
  int iVar1;
  undefined4 uVar2;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_0076046c(*(undefined4 *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x50) + 0x88),managername);
  if (iVar1 != 0) {
    uVar2 = FUN_00895358(PTR_PTR_008fbdf4,9,pfxtype,0);
    FUN_0075f490(iVar1,uVar2);
  }
  return;
}


// ====================================================================== //
// addr:      006df940
// name:      SetPFXThorFXManagerMaxPoints
// signature: DWS-native: procedure SetPFXThorFXManagerMaxPoints(const managername: String; const val: Integer)
// body_size: 62
// callers (0): (none)
// callees (4): FUN_0075f3c0, FUN_0076046c, FUN_0087e6a4, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetPFXThorFXManagerMaxPoints(const managername: String; const val: Integer)
    */

void __stdcall SetPFXThorFXManagerMaxPoints(char *managername,int val)

{
  char cVar1;
  int iVar2;
  
  iVar2 = GetDMScriptRoot();
  iVar2 = FUN_0076046c(*(undefined4 *)(*(int *)(*(int *)(iVar2 + 0x4c) + 0x50) + 0x88),managername);
  if (iVar2 != 0) {
    cVar1 = FUN_0075f3c0(iVar2);
    if (cVar1 == '\x04') {
      FUN_0087e6a4(*(undefined4 *)(iVar2 + 0x10),val);
    }
  }
  return;
}


