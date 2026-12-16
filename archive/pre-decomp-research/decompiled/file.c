// =============================================================== //
// Bucket: file
// Functions: 13
// =============================================================== //
//
// Table of contents:
//   CloseFile                                                    @ 0060fe24  body=49, c=0/1
//   CloseFileStream                                              @ 0060f780  body=35, c=0/2
//   DeleteFileStream                                             @ 0060fb40  body=15, c=0/1
//   FileAge                                                      @ 0060ea88  body=15, c=0/1
//   FileStreamReadInteger                                        @ 0060f7d0  body=39, c=0/1
//   FileStreamWriteInteger                                       @ 0060f7a4  body=41, c=0/1
//   GetFileListNameByIndex                                       @ 006c4ab0  body=64, c=0/2
//   IsFileExists                                                 @ 0060ea78  body=15, c=0/1
//   MoveFileStream                                               @ 0060fb50  body=32, c=0/2
//   OpenFileRead                                                 @ 0060fde4  body=40, c=0/2
//   OpenFileStreamForRead                                        @ 0060f6fc  body=70, c=0/4
//   OpenFileStreamForWrite                                       @ 0060f744  body=57, c=0/3
//   OpenFileWrite                                                @ 0060fe0c  body=21, c=0/1
//
// =============================================================== //

// --- CloseFile  @0060fe24  body=49  c=0/1 ---
//   callees: _TObject_Free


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
    _TObject_Free((undefined *)fs);
  }
  *in_FS_OFFSET = uStack_1c;
  return;
}


// --- CloseFileStream  @0060f780  body=35  c=0/2 ---
//   callees: GetDMScriptRoot, _TObject_Free


/* DWS-native: procedure CloseFileStream */

void __stdcall CloseFileStream(void)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  if (*(int *)&pDVar1->field_0x78 != 0) {
    pDVar1 = GetDMScriptRoot();
    _TObject_Free(*(undefined **)&pDVar1->field_0x78);
  }
  pDVar1 = GetDMScriptRoot();
  *(undefined4 *)&pDVar1->field_0x78 = 0;
  return;
}


// --- DeleteFileStream  @0060fb40  body=15  c=0/1 ---
//   callees: FUN_0040cfe0


/* DWS-native: procedure DeleteFileStream(const filename: String) */

void __stdcall DeleteFileStream(char *filename)

{
  FUN_0040cfe0(filename);
  return;
}


// --- FileAge  @0060ea88  body=15  c=0/1 ---
//   callees: FUN_0040ce48


/* DWS-native: function FileAge(const filename: String): Integer */

int __stdcall FileAge(char *filename)

{
  int iVar1;
  
  iVar1 = FUN_0040ce48(filename);
  return iVar1;
}


// --- FileStreamReadInteger  @0060f7d0  body=39  c=0/1 ---
//   callees: GetDMScriptRoot


/* DWS-native: function FileStreamReadInteger: Integer */

int __stdcall FileStreamReadInteger(void)

{
  DMScriptRoot *pDVar1;
  int local_8;
  
  pDVar1 = GetDMScriptRoot();
  if (*(int *)&pDVar1->field_0x78 != 0) {
    pDVar1 = GetDMScriptRoot();
    (**(code **)(**(int **)&pDVar1->field_0x78 + 0xc))(*(int **)&pDVar1->field_0x78,&local_8,4);
  }
  return local_8;
}


// --- FileStreamWriteInteger  @0060f7a4  body=41  c=0/1 ---
//   callees: GetDMScriptRoot


/* DWS-native: procedure FileStreamWriteInteger(const avalue: Integer) */

void __stdcall FileStreamWriteInteger(int avalue)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  if (*(int *)&pDVar1->field_0x78 != 0) {
    pDVar1 = GetDMScriptRoot();
    (**(code **)(**(int **)&pDVar1->field_0x78 + 0x10))(*(int **)&pDVar1->field_0x78,&avalue,4);
  }
  return;
}


// --- GetFileListNameByIndex  @006c4ab0  body=64  c=0/2 ---
//   callees: GetDMScriptRoot, _System_LStrClr


/* DWS-native: function GetFileListNameByIndex(const index: Integer): String */

char * __stdcall GetFileListNameByIndex(int index)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  char *pcVar3;
  int in_stack_00000008;
  
  if (-1 < in_stack_00000008) {
    pDVar1 = GetDMScriptRoot();
    iVar2 = (**(code **)(**(int **)&pDVar1->field_0x68 + 0x14))();
    if (in_stack_00000008 < iVar2) {
      pDVar1 = GetDMScriptRoot();
      pcVar3 = (char *)(**(code **)(**(int **)&pDVar1->field_0x68 + 0xc))
                                 (*(int **)&pDVar1->field_0x68,in_stack_00000008,index);
      return pcVar3;
    }
  }
  pcVar3 = _System_LStrClr((char **)index);
  return pcVar3;
}


// --- IsFileExists  @0060ea78  body=15  c=0/1 ---
//   callees: FUN_004c3618


/* DWS-native: function IsFileExists(const afile: String): Boolean */

bool __stdcall IsFileExists(char *afile)

{
  undefined1 uVar1;
  
  uVar1 = FUN_004c3618(afile);
  return (bool)uVar1;
}


// --- MoveFileStream  @0060fb50  body=32  c=0/2 ---
//   callees: MoveFileExA, _PChar_NullToEmpty


/* DWS-native: procedure MoveFileStream(const srcfilename, dstfilename: String) */

void __stdcall MoveFileStream(char *srcfilename,char *dstfilename)

{
  LPCSTR lpNewFileName;
  LPCSTR lpExistingFileName;
  DWORD dwFlags;
  
  dwFlags = 3;
  lpNewFileName = (LPCSTR)_PChar_NullToEmpty(dstfilename);
  lpExistingFileName = (LPCSTR)_PChar_NullToEmpty(srcfilename);
  MoveFileExA(lpExistingFileName,lpNewFileName,dwFlags);
  return;
}


// --- OpenFileRead  @0060fde4  body=40  c=0/2 ---
//   callees: FUN_004c32fc, FUN_004c3618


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


// --- OpenFileStreamForRead  @0060f6fc  body=70  c=0/4 ---
//   callees: FUN_004c32fc, FUN_004c3618, GetDMScriptRoot, _TObject_Free


/* DWS-native: procedure OpenFileStreamForRead(const afilename: String) */

void __stdcall OpenFileStreamForRead(char *afilename)

{
  char cVar1;
  DMScriptRoot *pDVar2;
  undefined4 uVar3;
  
  pDVar2 = GetDMScriptRoot();
  if (*(int *)&pDVar2->field_0x78 != 0) {
    pDVar2 = GetDMScriptRoot();
    _TObject_Free(*(undefined **)&pDVar2->field_0x78);
  }
  cVar1 = FUN_004c3618(afilename);
  if (cVar1 != '\0') {
    uVar3 = FUN_004c32fc(afilename,0x20,0);
    pDVar2 = GetDMScriptRoot();
    *(undefined4 *)&pDVar2->field_0x78 = uVar3;
  }
  return;
}


// --- OpenFileStreamForWrite  @0060f744  body=57  c=0/3 ---
//   callees: FUN_004c32fc, GetDMScriptRoot, _TObject_Free


/* DWS-native: procedure OpenFileStreamForWrite(const afilename: String) */

void __stdcall OpenFileStreamForWrite(char *afilename)

{
  DMScriptRoot *pDVar1;
  undefined4 uVar2;
  
  pDVar1 = GetDMScriptRoot();
  if (*(int *)&pDVar1->field_0x78 != 0) {
    pDVar1 = GetDMScriptRoot();
    _TObject_Free(*(undefined **)&pDVar1->field_0x78);
  }
  uVar2 = FUN_004c32fc(afilename,0xffff,0);
  pDVar1 = GetDMScriptRoot();
  *(undefined4 *)&pDVar1->field_0x78 = uVar2;
  return;
}


// --- OpenFileWrite  @0060fe0c  body=21  c=0/1 ---
//   callees: FUN_004c32fc


/* DWS-native: function OpenFileWrite(const filename: String): Integer */

int __stdcall OpenFileWrite(char *filename)

{
  int iVar1;
  
  iVar1 = FUN_004c32fc(filename,0xffff,0);
  return iVar1;
}


