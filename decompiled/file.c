// =============================================================== //
// Bucket: file
// Functions: 13
// =============================================================== //
//
// Table of contents:
//   CloseFile                                                    @ 0060fe24  body=49, callers=0
//   CloseFileStream                                              @ 0060f780  body=35, callers=0
//   DeleteFileStream                                             @ 0060fb40  body=15, callers=0
//   FileAge                                                      @ 0060ea88  body=15, callers=0
//   FileStreamReadInteger                                        @ 0060f7d0  body=39, callers=0
//   FileStreamWriteInteger                                       @ 0060f7a4  body=41, callers=0
//   GetFileListNameByIndex                                       @ 006c4ab0  body=64, callers=0
//   IsFileExists                                                 @ 0060ea78  body=15, callers=0
//   MoveFileStream                                               @ 0060fb50  body=32, callers=0
//   OpenFileRead                                                 @ 0060fde4  body=40, callers=0
//   OpenFileStreamForRead                                        @ 0060f6fc  body=70, callers=0
//   OpenFileStreamForWrite                                       @ 0060f744  body=57, callers=0
//   OpenFileWrite                                                @ 0060fe0c  body=21, callers=0
//
// =============================================================== //

// ====================================================================== //
// addr:      0060fe24
// name:      CloseFile
// signature: DWS-native: procedure CloseFile(const fs: Integer)
// body_size: 49
// callers (0): (none)
// callees (1): FUN_00404574
// ====================================================================== //


/* DWS-native: procedure CloseFile(const fs: Integer) */

void __stdcall CloseFile(int fs)

{
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_1c;
  undefined1 *puStack_18;
  undefined1 *puStack_14;
  
  puStack_14 = &stack0xfffffffc;
  puStack_18 = &LAB_0060fe4e;
  uStack_1c = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_1c;
  if (fs != 0) {
    FUN_00404574();
  }
  *in_FS_OFFSET = uStack_1c;
  return;
}


// ====================================================================== //
// addr:      0060f780
// name:      CloseFileStream
// signature: DWS-native: procedure CloseFileStream
// body_size: 35
// callers (0): (none)
// callees (2): FUN_00404574, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure CloseFileStream */

void __stdcall CloseFileStream(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  if (*(int *)(iVar1 + 0x78) != 0) {
    iVar1 = GetDMScriptRoot();
    FUN_00404574(*(undefined4 *)(iVar1 + 0x78));
  }
  iVar1 = GetDMScriptRoot();
  *(undefined4 *)(iVar1 + 0x78) = 0;
  return;
}


// ====================================================================== //
// addr:      0060fb40
// name:      DeleteFileStream
// signature: DWS-native: procedure DeleteFileStream(const filename: String)
// body_size: 15
// callers (0): (none)
// callees (1): FUN_0040cfe0
// ====================================================================== //


/* DWS-native: procedure DeleteFileStream(const filename: String) */

void __stdcall DeleteFileStream(char *filename)

{
  FUN_0040cfe0(filename);
  return;
}


// ====================================================================== //
// addr:      0060ea88
// name:      FileAge
// signature: DWS-native: function FileAge(const filename: String): Integer
// body_size: 15
// callers (0): (none)
// callees (1): FUN_0040ce48
// ====================================================================== //


/* DWS-native: function FileAge(const filename: String): Integer */

int __stdcall FileAge(char *filename)

{
  int iVar1;
  
  iVar1 = FUN_0040ce48(filename);
  return iVar1;
}


// ====================================================================== //
// addr:      0060f7d0
// name:      FileStreamReadInteger
// signature: DWS-native: function FileStreamReadInteger: Integer
// body_size: 39
// callers (0): (none)
// callees (1): GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function FileStreamReadInteger: Integer */

int __stdcall FileStreamReadInteger(void)

{
  int iVar1;
  int local_8;
  
  iVar1 = GetDMScriptRoot();
  if (*(int *)(iVar1 + 0x78) != 0) {
    iVar1 = GetDMScriptRoot();
    (**(code **)(**(int **)(iVar1 + 0x78) + 0xc))(*(int **)(iVar1 + 0x78),&local_8,4);
  }
  return local_8;
}


// ====================================================================== //
// addr:      0060f7a4
// name:      FileStreamWriteInteger
// signature: DWS-native: procedure FileStreamWriteInteger(const avalue: Integer)
// body_size: 41
// callers (0): (none)
// callees (1): GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure FileStreamWriteInteger(const avalue: Integer) */

void __stdcall FileStreamWriteInteger(int avalue)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  if (*(int *)(iVar1 + 0x78) != 0) {
    iVar1 = GetDMScriptRoot();
    (**(code **)(**(int **)(iVar1 + 0x78) + 0x10))(*(int **)(iVar1 + 0x78),&avalue,4);
  }
  return;
}


// ====================================================================== //
// addr:      006c4ab0
// name:      GetFileListNameByIndex
// signature: DWS-native: function GetFileListNameByIndex(const index: Integer): String
// body_size: 64
// callers (0): (none)
// callees (2): FUN_00405400, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetFileListNameByIndex(const index: Integer): String */

char * __stdcall GetFileListNameByIndex(int index)

{
  int iVar1;
  char *pcVar2;
  int in_stack_00000008;
  
  if (-1 < in_stack_00000008) {
    iVar1 = GetDMScriptRoot();
    iVar1 = (**(code **)(**(int **)(iVar1 + 0x68) + 0x14))();
    if (in_stack_00000008 < iVar1) {
      iVar1 = GetDMScriptRoot();
      pcVar2 = (char *)(**(code **)(**(int **)(iVar1 + 0x68) + 0xc))
                                 (*(int **)(iVar1 + 0x68),in_stack_00000008,index);
      return pcVar2;
    }
  }
  pcVar2 = (char *)FUN_00405400(index);
  return pcVar2;
}


// ====================================================================== //
// addr:      0060ea78
// name:      IsFileExists
// signature: DWS-native: function IsFileExists(const afile: String): Boolean
// body_size: 15
// callers (0): (none)
// callees (1): FUN_004c3618
// ====================================================================== //


/* DWS-native: function IsFileExists(const afile: String): Boolean */

bool __stdcall IsFileExists(char *afile)

{
  undefined1 uVar1;
  
  uVar1 = FUN_004c3618(afile);
  return (bool)uVar1;
}


// ====================================================================== //
// addr:      0060fb50
// name:      MoveFileStream
// signature: DWS-native: procedure MoveFileStream(const srcfilename, dstfilename: String)
// body_size: 32
// callers (0): (none)
// callees (2): FUN_004058c0, MoveFileExA
// ====================================================================== //


/* DWS-native: procedure MoveFileStream(const srcfilename, dstfilename: String) */

void __stdcall MoveFileStream(char *srcfilename,char *dstfilename)

{
  LPCSTR lpNewFileName;
  LPCSTR lpExistingFileName;
  DWORD dwFlags;
  
  dwFlags = 3;
  lpNewFileName = (LPCSTR)FUN_004058c0(dstfilename);
  lpExistingFileName = (LPCSTR)FUN_004058c0(srcfilename);
  MoveFileExA(lpExistingFileName,lpNewFileName,dwFlags);
  return;
}


// ====================================================================== //
// addr:      0060fde4
// name:      OpenFileRead
// signature: DWS-native: function OpenFileRead(const filename: String): Integer
// body_size: 40
// callers (0): (none)
// callees (2): FUN_004c32fc, FUN_004c3618
// ====================================================================== //


/* DWS-native: function OpenFileRead(const filename: String): Integer */

int __stdcall OpenFileRead(char *filename)

{
  char cVar1;
  int iVar2;
  
  cVar1 = FUN_004c3618(filename);
  if (cVar1 == '\0') {
    iVar2 = 0;
  }
  else {
    iVar2 = FUN_004c32fc(filename,0x20,0);
  }
  return iVar2;
}


// ====================================================================== //
// addr:      0060f6fc
// name:      OpenFileStreamForRead
// signature: DWS-native: procedure OpenFileStreamForRead(const afilename: String)
// body_size: 70
// callers (0): (none)
// callees (4): FUN_00404574, FUN_004c32fc, FUN_004c3618, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure OpenFileStreamForRead(const afilename: String) */

void __stdcall OpenFileStreamForRead(char *afilename)

{
  char cVar1;
  int iVar2;
  undefined4 uVar3;
  
  iVar2 = GetDMScriptRoot();
  if (*(int *)(iVar2 + 0x78) != 0) {
    iVar2 = GetDMScriptRoot();
    FUN_00404574(*(undefined4 *)(iVar2 + 0x78));
  }
  cVar1 = FUN_004c3618(afilename);
  if (cVar1 != '\0') {
    uVar3 = FUN_004c32fc(afilename,0x20,0);
    iVar2 = GetDMScriptRoot();
    *(undefined4 *)(iVar2 + 0x78) = uVar3;
  }
  return;
}


// ====================================================================== //
// addr:      0060f744
// name:      OpenFileStreamForWrite
// signature: DWS-native: procedure OpenFileStreamForWrite(const afilename: String)
// body_size: 57
// callers (0): (none)
// callees (3): FUN_00404574, FUN_004c32fc, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure OpenFileStreamForWrite(const afilename: String) */

void __stdcall OpenFileStreamForWrite(char *afilename)

{
  int iVar1;
  undefined4 uVar2;
  
  iVar1 = GetDMScriptRoot();
  if (*(int *)(iVar1 + 0x78) != 0) {
    iVar1 = GetDMScriptRoot();
    FUN_00404574(*(undefined4 *)(iVar1 + 0x78));
  }
  uVar2 = FUN_004c32fc(afilename,0xffff,0);
  iVar1 = GetDMScriptRoot();
  *(undefined4 *)(iVar1 + 0x78) = uVar2;
  return;
}


// ====================================================================== //
// addr:      0060fe0c
// name:      OpenFileWrite
// signature: DWS-native: function OpenFileWrite(const filename: String): Integer
// body_size: 21
// callers (0): (none)
// callees (1): FUN_004c32fc
// ====================================================================== //


/* DWS-native: function OpenFileWrite(const filename: String): Integer */

int __stdcall OpenFileWrite(char *filename)

{
  int iVar1;
  
  iVar1 = FUN_004c32fc(filename,0xffff,0);
  return iVar1;
}


