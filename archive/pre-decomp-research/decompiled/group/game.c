// =============================================================== //
// Bucket: group/game
// Functions: 38
// =============================================================== //
//
// Table of contents:
//   GetGroupGameObjectExistsByHandle                             @ 006611e8  body=36, c=0/3
//   GetGroupGameObjectHandleByGridColRow                         @ 00661e5c  body=46, c=0/3
//   GetGroupGameObjectHandleByGridColRowNearest                  @ 00661e8c  body=54, c=0/3
//   GetGroupGameObjectsGridIsGameObjectInColByHandle             @ 00661e1c  body=64, c=0/4
//   GetGroupGameObjectsGridIsGameObjectInRowByHandle             @ 00661ddc  body=64, c=0/4
//   GroupGameObjectsGridDefragmantationByHandle                  @ 006623dc  body=32, c=0/3
//   GroupGameObjectsGridDefragmantationHByHandle                 @ 00662420  body=32, c=0/3
//   GroupGameObjectsGridGetColumnsByHandle                       @ 0066155c  body=37, c=0/2
//   GroupGameObjectsGridGetCountNullCellsHandle                  @ 0066229c  body=45, c=0/3
//   GroupGameObjectsGridGetGameObjectHandlePosition              @ 006622cc  body=116, c=0/3
//   GroupGameObjectsGridGetGridFormatByHandle                    @ 006615dc  body=42, c=0/3
//   GroupGameObjectsGridGetIsDefragmentationNeededByHandle       @ 00661ee4  body=36, c=0/3
//   GroupGameObjectsGridGetIsDefragmentationNeededHByHandle      @ 006623fc  body=36, c=0/3
//   GroupGameObjectsGridGetNeedDefragmantationByHandle           @ 00661c50  body=34, c=0/2
//   GroupGameObjectsGridGetRowsByHandle                          @ 00661584  body=37, c=0/2
//   GroupGameObjectsGridInitialize                               @ 00665c20  body=38, c=0/3
//   GroupGameObjectsGridRebuildByHandle                          @ 00661628  body=32, c=0/3
//   GroupGameObjectsGridRebuildExtByHandle                       @ 00661648  body=44, c=0/3
//   GroupGameObjectsGridRebuildExtDefaultByHandle                @ 00661674  body=40, c=0/3
//   GroupGameObjectsGridSetColumnsByHandle                       @ 00661538  body=35, c=0/3
//   GroupGameObjectsGridSetGameObjectHandlePosition              @ 00662340  body=153, c=0/3
//   GroupGameObjectsGridSetGridFormatByHandle                    @ 006615ac  body=46, c=0/4
//   GroupGameObjectsGridSetNeedDefragmantationByHandle           @ 00661c2c  body=33, c=0/2
//   SetGroupGameObjectsBoolValueByHandle                         @ 006634d0  body=80, c=0/6
//   SetGroupGameObjectsBoolValueIndByHandle                      @ 00663660  body=80, c=0/6
//   SetGroupGameObjectsCurrentPointByHandle                      @ 00662e48  body=78, c=0/5
//   SetGroupGameObjectsDelayExecuteStateByHandle                 @ 0066305c  body=759, c=0/13
//   SetGroupGameObjectsExecuteStateByCollideTagByHandle          @ 00662f74  body=216, c=0/10
//   SetGroupGameObjectsExecuteStateByHandle                      @ 00662e98  body=202, c=0/10
//   SetGroupGameObjectsExecuteStateResetTrackPointByHandle       @ 006636b0  body=114, c=0/7
//   SetGroupGameObjectsFloatValueByHandle                        @ 00663480  body=80, c=0/6
//   SetGroupGameObjectsFloatValueIndByHandle                     @ 006635c0  body=80, c=0/6
//   SetGroupGameObjectsIntValueByHandle                          @ 00663430  body=80, c=0/6
//   SetGroupGameObjectsIntValueIndByHandle                       @ 00663570  body=80, c=0/6
//   SetGroupGameObjectsSwitchToStateByHandle                     @ 006633b0  body=111, c=0/7
//   SetGroupGameObjectsTrackPointClearByHandle                   @ 00663368  body=71, c=0/5
//   SetGroupGameObjectsValueByHandle                             @ 00663520  body=80, c=0/6
//   SetGroupGameObjectsValueIndByHandle                          @ 00663610  body=80, c=0/6
//
// =============================================================== //

// --- GetGroupGameObjectExistsByHandle  @006611e8  body=36  c=0/3 ---
//   callees: FUN_007be0b4, GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: function GetGroupGameObjectExistsByHandle(grhandle: Integer; const basename: String):
   Boolean */

bool __stdcall GetGroupGameObjectExistsByHandle(int grhandle,char *basename)

{
  undefined1 uVar1;
  DMScriptRoot *root;
  undefined *puVar2;
  
  root = GetDMScriptRoot();
  puVar2 = ResolveTaggedHandle((undefined *)root,grhandle);
  if (puVar2 == (undefined *)0x0) {
    uVar1 = 0;
  }
  else {
    uVar1 = FUN_007be0b4(puVar2,basename);
  }
  return (bool)uVar1;
}


// --- GetGroupGameObjectHandleByGridColRow  @00661e5c  body=46  c=0/3 ---
//   callees: FUN_007c126c, GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: function GetGroupGameObjectHandleByGridColRow(grhandle: Integer; col: Integer; row:
   Integer): Integer */

int __stdcall GetGroupGameObjectHandleByGridColRow(int grhandle,int col,int row)

{
  DMScriptRoot *root;
  undefined *puVar1;
  int iVar2;
  
  root = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle((undefined *)root,grhandle);
  if (puVar1 == (undefined *)0x0) {
    iVar2 = 0;
  }
  else {
    iVar2 = FUN_007c126c(*(undefined4 *)(puVar1 + 0x14),row,col);
  }
  return iVar2;
}


// --- GetGroupGameObjectHandleByGridColRowNearest  @00661e8c  body=54  c=0/3 ---
//   callees: FUN_007c1290, GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: function GetGroupGameObjectHandleByGridColRowNearest(grhandle: Integer; col: Integer;
   row: Integer; colnearest: Boolean; rownearest: Boolean): Integer */

int __stdcall
GetGroupGameObjectHandleByGridColRowNearest
          (int grhandle,int col,int row,bool colnearest,bool rownearest)

{
  DMScriptRoot *root;
  undefined *puVar1;
  int iVar2;
  
  root = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle((undefined *)root,grhandle);
  if (puVar1 == (undefined *)0x0) {
    iVar2 = 0;
  }
  else {
    iVar2 = FUN_007c1290(*(undefined4 *)(puVar1 + 0x14),row,col,colnearest,rownearest);
  }
  return iVar2;
}


// --- GetGroupGameObjectsGridIsGameObjectInColByHandle  @00661e1c  body=64  c=0/4 ---
//   callees: FUN_007c20f0, GetDMScriptRoot, ResolveTaggedHandle, ValidateGameObjectHandle


/* DWS-native: function GetGroupGameObjectsGridIsGameObjectInColByHandle(grhandle: Integer;
   gohandle: Integer; index: Integer): Boolean */

bool __stdcall GetGroupGameObjectsGridIsGameObjectInColByHandle(int grhandle,int gohandle,int index)

{
  undefined1 uVar1;
  DMScriptRoot *pDVar2;
  undefined *puVar3;
  TGameObject *pTVar4;
  
  pDVar2 = GetDMScriptRoot();
  puVar3 = ResolveTaggedHandle((undefined *)pDVar2,grhandle);
  pDVar2 = GetDMScriptRoot();
  pTVar4 = ValidateGameObjectHandle((undefined *)pDVar2,gohandle);
  uVar1 = 0;
  if ((puVar3 != (undefined *)0x0) && (pTVar4 != (TGameObject *)0x0)) {
    uVar1 = FUN_007c20f0(*(undefined4 *)(puVar3 + 0x14),pTVar4,index);
  }
  return (bool)uVar1;
}


// --- GetGroupGameObjectsGridIsGameObjectInRowByHandle  @00661ddc  body=64  c=0/4 ---
//   callees: FUN_007c2050, GetDMScriptRoot, ResolveTaggedHandle, ValidateGameObjectHandle


/* DWS-native: function GetGroupGameObjectsGridIsGameObjectInRowByHandle(grhandle: Integer;
   gohandle: Integer; index: Integer): Boolean */

bool __stdcall GetGroupGameObjectsGridIsGameObjectInRowByHandle(int grhandle,int gohandle,int index)

{
  undefined1 uVar1;
  DMScriptRoot *pDVar2;
  undefined *puVar3;
  TGameObject *pTVar4;
  
  pDVar2 = GetDMScriptRoot();
  puVar3 = ResolveTaggedHandle((undefined *)pDVar2,grhandle);
  pDVar2 = GetDMScriptRoot();
  pTVar4 = ValidateGameObjectHandle((undefined *)pDVar2,gohandle);
  uVar1 = 0;
  if ((puVar3 != (undefined *)0x0) && (pTVar4 != (TGameObject *)0x0)) {
    uVar1 = FUN_007c2050(*(undefined4 *)(puVar3 + 0x14),pTVar4,index);
  }
  return (bool)uVar1;
}


// --- GroupGameObjectsGridDefragmantationByHandle  @006623dc  body=32  c=0/3 ---
//   callees: FUN_007c1998, GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: procedure GroupGameObjectsGridDefragmantationByHandle(grhandle: Integer) */

void __stdcall GroupGameObjectsGridDefragmantationByHandle(int grhandle)

{
  DMScriptRoot *root;
  undefined *puVar1;
  
  root = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle((undefined *)root,grhandle);
  if (puVar1 != (undefined *)0x0) {
    FUN_007c1998(*(undefined4 *)(puVar1 + 0x14));
  }
  return;
}


// --- GroupGameObjectsGridDefragmantationHByHandle  @00662420  body=32  c=0/3 ---
//   callees: FUN_007c1bd8, GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: procedure GroupGameObjectsGridDefragmantationHByHandle(grhandle: Integer) */

void __stdcall GroupGameObjectsGridDefragmantationHByHandle(int grhandle)

{
  DMScriptRoot *root;
  undefined *puVar1;
  
  root = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle((undefined *)root,grhandle);
  if (puVar1 != (undefined *)0x0) {
    FUN_007c1bd8(*(undefined4 *)(puVar1 + 0x14));
  }
  return;
}


// --- GroupGameObjectsGridGetColumnsByHandle  @0066155c  body=37  c=0/2 ---
//   callees: GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: function GroupGameObjectsGridGetColumnsByHandle(grhandle: Integer): Integer */

int __stdcall GroupGameObjectsGridGetColumnsByHandle(int grhandle)

{
  DMScriptRoot *root;
  undefined *puVar1;
  int iVar2;
  
  root = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle((undefined *)root,grhandle);
  if (puVar1 == (undefined *)0x0) {
    iVar2 = 1;
  }
  else {
    iVar2 = *(int *)(*(int *)(puVar1 + 0x14) + 0x10);
  }
  return iVar2;
}


// --- GroupGameObjectsGridGetCountNullCellsHandle  @0066229c  body=45  c=0/3 ---
//   callees: GetDMScriptRoot, ResolveTaggedHandle, _Group_GetCount


/* DWS-native: function GroupGameObjectsGridGetCountNullCellsHandle(grhandle: Integer): Integer */

int __stdcall GroupGameObjectsGridGetCountNullCellsHandle(int grhandle)

{
  DMScriptRoot *root;
  undefined *puVar1;
  int iVar2;
  
  root = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle((undefined *)root,grhandle);
  if (puVar1 == (undefined *)0x0) {
    iVar2 = 0;
  }
  else {
    iVar2 = _Group_GetCount(puVar1);
    iVar2 = iVar2 - *(int *)(*(int *)(puVar1 + 0x14) + 0xc);
  }
  return iVar2;
}


// --- GroupGameObjectsGridGetGameObjectHandlePosition  @006622cc  body=116  c=0/3 ---
//   callees: FUN_007c2190, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: function GroupGameObjectsGridGetGameObjectHandlePosition(gohandle: Integer; var col:
   Integer; var row: Integer): Boolean */

bool __stdcall GroupGameObjectsGridGetGameObjectHandlePosition(int gohandle,int *col,int *row)

{
  bool bVar1;
  DMScriptRoot *root;
  TGameObject *pTVar2;
  int iVar3;
  short local_8;
  short sStack_6;
  
  root = GetDMScriptRoot();
  pTVar2 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if ((pTVar2 == (TGameObject *)0x0) || (pTVar2->group_struct == (undefined *)0x0)) {
    *col = -1;
    *row = -1;
    bVar1 = false;
  }
  else {
    iVar3 = FUN_007c2190(*(undefined4 *)(pTVar2->group_struct + 0x14),pTVar2);
    local_8 = (short)iVar3;
    *col = (int)local_8;
    sStack_6 = (short)((uint)iVar3 >> 0x10);
    *row = (int)sStack_6;
    if ((local_8 < 0) || (iVar3 < 0)) {
      bVar1 = false;
    }
    else {
      bVar1 = true;
    }
  }
  return bVar1;
}


// --- GroupGameObjectsGridGetGridFormatByHandle  @006615dc  body=42  c=0/3 ---
//   callees: FUN_00847144, GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: function GroupGameObjectsGridGetGridFormatByHandle(grhandle: Integer): String */

char * __stdcall GroupGameObjectsGridGetGridFormatByHandle(int grhandle)

{
  DMScriptRoot *root;
  undefined *puVar1;
  char *pcVar2;
  int in_stack_00000008;
  
  root = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle((undefined *)root,in_stack_00000008);
  pcVar2 = (char *)0x0;
  if (puVar1 != (undefined *)0x0) {
    pcVar2 = (char *)FUN_00847144(CONCAT31((int3)((uint)*(int *)(puVar1 + 0x14) >> 8),
                                           *(undefined1 *)(*(int *)(puVar1 + 0x14) + 0x1c)),grhandle
                                 );
  }
  return pcVar2;
}


// --- GroupGameObjectsGridGetIsDefragmentationNeededByHandle  @00661ee4  body=36  c=0/3 ---
//   callees: FUN_007c16dc, GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: function GroupGameObjectsGridGetIsDefragmentationNeededByHandle(grhandle: Integer):
   Boolean */

bool __stdcall GroupGameObjectsGridGetIsDefragmentationNeededByHandle(int grhandle)

{
  undefined1 uVar1;
  DMScriptRoot *root;
  undefined *puVar2;
  
  root = GetDMScriptRoot();
  puVar2 = ResolveTaggedHandle((undefined *)root,grhandle);
  if (puVar2 == (undefined *)0x0) {
    uVar1 = 0;
  }
  else {
    uVar1 = FUN_007c16dc(*(undefined4 *)(puVar2 + 0x14));
  }
  return (bool)uVar1;
}


// --- GroupGameObjectsGridGetIsDefragmentationNeededHByHandle  @006623fc  body=36  c=0/3 ---
//   callees: FUN_007c17b4, GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: function GroupGameObjectsGridGetIsDefragmentationNeededHByHandle(grhandle: Integer):
   Boolean */

bool __stdcall GroupGameObjectsGridGetIsDefragmentationNeededHByHandle(int grhandle)

{
  undefined1 uVar1;
  DMScriptRoot *root;
  undefined *puVar2;
  
  root = GetDMScriptRoot();
  puVar2 = ResolveTaggedHandle((undefined *)root,grhandle);
  if (puVar2 == (undefined *)0x0) {
    uVar1 = 0;
  }
  else {
    uVar1 = FUN_007c17b4(*(undefined4 *)(puVar2 + 0x14));
  }
  return (bool)uVar1;
}


// --- GroupGameObjectsGridGetNeedDefragmantationByHandle  @00661c50  body=34  c=0/2 ---
//   callees: GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: function GroupGameObjectsGridGetNeedDefragmantationByHandle(grhandle: Integer):
   Boolean */

bool __stdcall GroupGameObjectsGridGetNeedDefragmantationByHandle(int grhandle)

{
  DMScriptRoot *root;
  undefined *puVar1;
  undefined1 unaff_BL;
  
  root = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle((undefined *)root,grhandle);
  if (puVar1 != (undefined *)0x0) {
    unaff_BL = *(undefined1 *)(*(int *)(puVar1 + 0x14) + 0x38);
  }
  return (bool)unaff_BL;
}


// --- GroupGameObjectsGridGetRowsByHandle  @00661584  body=37  c=0/2 ---
//   callees: GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: function GroupGameObjectsGridGetRowsByHandle(grhandle: Integer): Integer */

int __stdcall GroupGameObjectsGridGetRowsByHandle(int grhandle)

{
  DMScriptRoot *root;
  undefined *puVar1;
  int iVar2;
  
  root = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle((undefined *)root,grhandle);
  if (puVar1 == (undefined *)0x0) {
    iVar2 = 1;
  }
  else {
    iVar2 = *(int *)(*(int *)(puVar1 + 0x14) + 0x18);
  }
  return iVar2;
}


// --- GroupGameObjectsGridInitialize  @00665c20  body=38  c=0/3 ---
//   callees: FUN_007c1578, GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: procedure GroupGameObjectsGridInitialize(grhandle: Integer; rows, cols: Integer) */

void __stdcall GroupGameObjectsGridInitialize(int grhandle,int rows,int cols)

{
  DMScriptRoot *root;
  undefined *puVar1;
  
  root = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle((undefined *)root,grhandle);
  if (puVar1 != (undefined *)0x0) {
    FUN_007c1578(*(undefined4 *)(puVar1 + 0x14),rows,cols);
  }
  return;
}


// --- GroupGameObjectsGridRebuildByHandle  @00661628  body=32  c=0/3 ---
//   callees: FUN_007c0540, GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: procedure GroupGameObjectsGridRebuildByHandle(grhandle: Integer) */

void __stdcall GroupGameObjectsGridRebuildByHandle(int grhandle)

{
  DMScriptRoot *root;
  undefined *puVar1;
  
  root = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle((undefined *)root,grhandle);
  if (puVar1 != (undefined *)0x0) {
    FUN_007c0540(*(undefined4 *)(puVar1 + 0x14));
  }
  return;
}


// --- GroupGameObjectsGridRebuildExtByHandle  @00661648  body=44  c=0/3 ---
//   callees: FUN_007c0ff8, GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: procedure GroupGameObjectsGridRebuildExtByHandle(grhandle: Integer; x, y, dirx, diry:
   Float) */

void __stdcall
GroupGameObjectsGridRebuildExtByHandle(int grhandle,float x,float y,float dirx,float diry)

{
  DMScriptRoot *root;
  undefined *puVar1;
  
  root = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle((undefined *)root,grhandle);
  if (puVar1 != (undefined *)0x0) {
    FUN_007c0ff8(*(undefined4 *)(puVar1 + 0x14));
  }
  return;
}


// --- GroupGameObjectsGridRebuildExtDefaultByHandle  @00661674  body=40  c=0/3 ---
//   callees: FUN_007c0ff8, GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: procedure GroupGameObjectsGridRebuildExtDefaultByHandle(grhandle: Integer) */

void __stdcall GroupGameObjectsGridRebuildExtDefaultByHandle(int grhandle)

{
  DMScriptRoot *root;
  undefined *puVar1;
  
  root = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle((undefined *)root,grhandle);
  if (puVar1 != (undefined *)0x0) {
    FUN_007c0ff8(*(undefined4 *)(puVar1 + 0x14));
  }
  return;
}


// --- GroupGameObjectsGridSetColumnsByHandle  @00661538  body=35  c=0/3 ---
//   callees: FUN_007c2544, GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: procedure GroupGameObjectsGridSetColumnsByHandle(grhandle: Integer; columns: Integer)
    */

void __stdcall GroupGameObjectsGridSetColumnsByHandle(int grhandle,int columns)

{
  DMScriptRoot *root;
  undefined *puVar1;
  
  root = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle((undefined *)root,grhandle);
  if (puVar1 != (undefined *)0x0) {
    FUN_007c2544(*(undefined4 *)(puVar1 + 0x14),columns);
  }
  return;
}


// --- GroupGameObjectsGridSetGameObjectHandlePosition  @00662340  body=153  c=0/3 ---
//   callees: FUN_004a6b30, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: procedure GroupGameObjectsGridSetGameObjectHandlePosition(gohandle: Integer; const
   col: Integer; const row: Integer) */

void __stdcall GroupGameObjectsGridSetGameObjectHandlePosition(int gohandle,int col,int row)

{
  char cVar1;
  DMScriptRoot *root;
  TGameObject *pTVar2;
  
  root = GetDMScriptRoot();
  pTVar2 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if ((pTVar2 != (TGameObject *)0x0) && (pTVar2->group_struct != (undefined *)0x0)) {
    cVar1 = FUN_004a6b30();
    if (cVar1 != '\0') {
      cVar1 = FUN_004a6b30();
      if (cVar1 != '\0') {
        *(TGameObject **)
         (*(int *)(*(int *)(*(int *)(pTVar2->group_struct + 0x14) + 4) + row * 4) + col * 4) =
             pTVar2;
      }
    }
  }
  return;
}


// --- GroupGameObjectsGridSetGridFormatByHandle  @006615ac  body=46  c=0/4 ---
//   callees: FUN_007c255c, FUN_0084710c, GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: procedure GroupGameObjectsGridSetGridFormatByHandle(grhandle: Integer; const
   gridformat: String) */

void __stdcall GroupGameObjectsGridSetGridFormatByHandle(int grhandle,char *gridformat)

{
  DMScriptRoot *root;
  undefined *puVar1;
  undefined4 uVar2;
  
  root = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle((undefined *)root,grhandle);
  if (puVar1 != (undefined *)0x0) {
    uVar2 = FUN_0084710c(gridformat);
    FUN_007c255c(*(undefined4 *)(puVar1 + 0x14),uVar2);
  }
  return;
}


// --- GroupGameObjectsGridSetNeedDefragmantationByHandle  @00661c2c  body=33  c=0/2 ---
//   callees: GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: procedure GroupGameObjectsGridSetNeedDefragmantationByHandle(grhandle: Integer;
   needdefragmentation: Boolean) */

void __stdcall
GroupGameObjectsGridSetNeedDefragmantationByHandle(int grhandle,bool needdefragmentation)

{
  DMScriptRoot *root;
  undefined *puVar1;
  
  root = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle((undefined *)root,grhandle);
  if (puVar1 != (undefined *)0x0) {
    *(bool *)(*(int *)(puVar1 + 0x14) + 0x38) = needdefragmentation;
  }
  return;
}


// --- SetGroupGameObjectsBoolValueByHandle  @006634d0  body=80  c=0/6 ---
//   callees: FUN_007b1d58, FUN_008641d8, GetDMScriptRoot, ResolveTaggedHandle, _Group_GetCount, _TGameObject_GetSyncContext


/* DWS-native: procedure SetGroupGameObjectsBoolValueByHandle(grhandle: Integer; const key: String;
   value: Boolean) */

void __stdcall SetGroupGameObjectsBoolValueByHandle(int grhandle,char *key,bool value)

{
  DMScriptRoot *root;
  undefined *puVar1;
  int iVar2;
  undefined4 uVar3;
  
  root = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle((undefined *)root,grhandle);
  if (puVar1 != (undefined *)0x0) {
    iVar2 = _Group_GetCount(puVar1);
    iVar2 = iVar2 + -1;
    if (-1 < iVar2) {
      do {
        FUN_007b1d58(puVar1,iVar2);
        uVar3 = _TGameObject_GetSyncContext();
        FUN_008641d8(uVar3,key,value);
        iVar2 = iVar2 + -1;
      } while (iVar2 != -1);
    }
  }
  return;
}


// --- SetGroupGameObjectsBoolValueIndByHandle  @00663660  body=80  c=0/6 ---
//   callees: FUN_007b1d58, FUN_0086444c, GetDMScriptRoot, ResolveTaggedHandle, _Group_GetCount, _TGameObject_GetSyncContext


/* DWS-native: procedure SetGroupGameObjectsBoolValueIndByHandle(grhandle: Integer; index: Integer;
   value: Boolean) */

void __stdcall SetGroupGameObjectsBoolValueIndByHandle(int grhandle,int index,bool value)

{
  DMScriptRoot *root;
  undefined *puVar1;
  int iVar2;
  undefined4 uVar3;
  
  root = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle((undefined *)root,grhandle);
  if (puVar1 != (undefined *)0x0) {
    iVar2 = _Group_GetCount(puVar1);
    iVar2 = iVar2 + -1;
    if (-1 < iVar2) {
      do {
        FUN_007b1d58(puVar1,iVar2);
        uVar3 = _TGameObject_GetSyncContext();
        FUN_0086444c(uVar3,index,value);
        iVar2 = iVar2 + -1;
      } while (iVar2 != -1);
    }
  }
  return;
}


// --- SetGroupGameObjectsCurrentPointByHandle  @00662e48  body=78  c=0/5 ---
//   callees: FUN_007b1d58, FUN_007d1d34, GetDMScriptRoot, ResolveTaggedHandle, _Group_GetCount


/* DWS-native: procedure SetGroupGameObjectsCurrentPointByHandle(grhandle: Integer; index: Integer)
    */

void __stdcall SetGroupGameObjectsCurrentPointByHandle(int grhandle,int index)

{
  DMScriptRoot *root;
  undefined *puVar1;
  int iVar2;
  int iVar3;
  
  root = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle((undefined *)root,grhandle);
  if (puVar1 != (undefined *)0x0) {
    iVar2 = _Group_GetCount(puVar1);
    iVar2 = iVar2 + -1;
    if (-1 < iVar2) {
      do {
        iVar3 = FUN_007b1d58(puVar1,iVar2);
        FUN_007d1d34(*(undefined4 *)(iVar3 + 0xcc),index);
        iVar2 = iVar2 + -1;
      } while (iVar2 != -1);
    }
  }
  return;
}


// --- SetGroupGameObjectsDelayExecuteStateByHandle  @0066305c  body=759  c=0/13 ---
//   callees: FUN_0078e2bc, FUN_0078ee24, FUN_007b049c, FUN_007b1d58, FUN_007c126c, FUN_007ca388, FUN_00863e74, GetDMScriptRoot, ... +5 more


/* DWS-native: procedure SetGroupGameObjectsDelayExecuteStateByHandle(grhandle: Integer; const
   statename: String; aoffset, anoise, ainc: Float) */

void __stdcall
SetGroupGameObjectsDelayExecuteStateByHandle
          (int grhandle,char *statename,float aoffset,float anoise,float ainc)

{
  float10 fVar1;
  float10 fVar2;
  bool bVar3;
  DMScriptRoot *root;
  int iVar4;
  int iVar5;
  int iVar6;
  undefined4 *in_FS_OFFSET;
  float10 in_ST1;
  float10 in_ST3;
  float10 in_ST5;
  float10 fVar7;
  float10 in_ST6;
  float10 fVar8;
  undefined4 uStack_48;
  undefined1 *puStack_44;
  undefined1 *puStack_40;
  char *local_30;
  char *local_2c;
  char *local_28;
  int local_24;
  int local_20;
  int local_1c;
  float local_18;
  float local_14;
  int local_10;
  undefined4 local_c;
  undefined *local_8;
  
  puStack_40 = &stack0xfffffffc;
  local_30 = (char *)0x0;
  local_2c = (char *)0x0;
  local_28 = (char *)0x0;
  puStack_44 = &LAB_00663353;
  uStack_48 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_48;
  root = GetDMScriptRoot();
  local_8 = ResolveTaggedHandle((undefined *)root,grhandle);
  if (local_8 != (undefined *)0x0) {
    iVar6 = -1;
    local_24 = *(int *)(*(int *)(local_8 + 0x14) + 0x18) + -1;
    local_14 = (float)local_24 * ainc + aoffset;
    fVar7 = in_ST6;
    local_c = FUN_007b049c(local_8);
    if (local_8[0xa4] == '\0') {
      if (local_8[0xa6] == '\0') {
        iVar4 = *(int *)(*(int *)(local_8 + 0x14) + 0x18) + -1;
        if (-1 < iVar4) {
          do {
            local_10 = iVar4;
            iVar4 = *(int *)(*(int *)(local_8 + 0x14) + 0x10) + -1;
            if (-1 < iVar4) {
              do {
                iVar5 = FUN_007c126c(*(undefined4 *)(local_8 + 0x14),local_10,iVar4);
                if (iVar5 != 0) {
                  FUN_0078ee24(local_c);
                  FUN_0078e2bc(local_c);
                  local_18 = (float)((in_ST1 * (float10)anoise - (float10)anoise / (float10)2.0) +
                                    (float10)local_14);
                  in_ST6 = fVar7;
                  fVar8 = fVar7;
                  FUN_00863e74(*(undefined4 *)(*(int *)(*(int *)(iVar5 + 200) + 0x28) + 0x10),iVar6,
                               &local_30);
                  bVar3 = _System_LStrEqu(local_30,statename);
                  in_ST1 = in_ST3;
                  fVar1 = in_ST5;
                  fVar2 = fVar7;
                  if (!bVar3) {
                    iVar6 = _StateMachine_GetStateByName
                                      (*(undefined4 *)
                                        (*(int *)(*(int *)(iVar5 + 200) + 0x28) + 0x10),statename);
                    in_ST1 = in_ST3;
                    fVar1 = in_ST5;
                    fVar2 = fVar7;
                  }
                  fVar7 = fVar8;
                  in_ST5 = fVar2;
                  in_ST3 = fVar1;
                  if (iVar6 != *(int *)(iVar5 + 0x17c) + -1) {
                    FUN_007ca388(iVar5,iVar6);
                  }
                }
                iVar4 = iVar4 + -1;
              } while (iVar4 != -1);
            }
            local_14 = local_14 - ainc;
            local_10 = local_10 + -1;
            fVar7 = in_ST6;
            iVar4 = local_10;
          } while (local_10 != -1);
        }
      }
      else if (-1 < *(int *)(*(int *)(local_8 + 0x14) + 0x18) + -1) {
        local_10 = 0;
        local_1c = *(int *)(*(int *)(local_8 + 0x14) + 0x18);
        do {
          if (-1 < *(int *)(*(int *)(local_8 + 0x14) + 0x10) + -1) {
            iVar4 = 0;
            local_20 = *(int *)(*(int *)(local_8 + 0x14) + 0x10);
            do {
              iVar5 = FUN_007c126c(*(undefined4 *)(local_8 + 0x14),local_10,iVar4);
              if (iVar5 != 0) {
                FUN_0078ee24(local_c);
                FUN_0078e2bc(local_c);
                local_18 = (float)((in_ST1 * (float10)anoise - (float10)anoise / (float10)2.0) +
                                  (float10)local_14);
                in_ST6 = fVar7;
                fVar8 = fVar7;
                FUN_00863e74(*(undefined4 *)(*(int *)(*(int *)(iVar5 + 200) + 0x28) + 0x10),iVar6,
                             &local_2c);
                bVar3 = _System_LStrEqu(local_2c,statename);
                in_ST1 = in_ST3;
                fVar1 = in_ST5;
                fVar2 = fVar7;
                if (!bVar3) {
                  iVar6 = _StateMachine_GetStateByName
                                    (*(undefined4 *)(*(int *)(*(int *)(iVar5 + 200) + 0x28) + 0x10),
                                     statename);
                  in_ST1 = in_ST3;
                  fVar1 = in_ST5;
                  fVar2 = fVar7;
                }
                fVar7 = fVar8;
                in_ST5 = fVar2;
                in_ST3 = fVar1;
                if (iVar6 != *(int *)(iVar5 + 0x17c) + -1) {
                  FUN_007ca388(iVar5,iVar6);
                }
              }
              iVar4 = iVar4 + 1;
              local_20 = local_20 + -1;
            } while (local_20 != 0);
          }
          local_14 = local_14 - ainc;
          local_10 = local_10 + 1;
          local_1c = local_1c + -1;
          fVar7 = in_ST6;
        } while (local_1c != 0);
        local_1c = 0;
      }
    }
    else {
      iVar4 = _Group_GetCount(local_8);
      iVar4 = iVar4 + -1;
      if (-1 < iVar4) {
        do {
          FUN_0078ee24(local_c);
          fVar8 = fVar7;
          FUN_0078e2bc(local_c);
          local_18 = (float)(in_ST1 * (float10)anoise);
          iVar5 = FUN_007b1d58(local_8,iVar4);
          FUN_00863e74(*(undefined4 *)(*(int *)(*(int *)(iVar5 + 200) + 0x28) + 0x10),iVar6,
                       &local_28);
          bVar3 = _System_LStrEqu(local_28,statename);
          in_ST1 = in_ST3;
          fVar1 = in_ST5;
          fVar2 = fVar7;
          if (!bVar3) {
            iVar6 = _StateMachine_GetStateByName
                              (*(undefined4 *)(*(int *)(*(int *)(iVar5 + 200) + 0x28) + 0x10),
                               statename);
            in_ST1 = in_ST3;
            fVar1 = in_ST5;
            fVar2 = fVar7;
          }
          fVar7 = fVar8;
          in_ST5 = fVar2;
          in_ST3 = fVar1;
          if (iVar6 != *(int *)(iVar5 + 0x17c) + -1) {
            FUN_007ca388(iVar5,iVar6);
          }
          iVar4 = iVar4 + -1;
        } while (iVar4 != -1);
      }
    }
  }
  *in_FS_OFFSET = uStack_48;
  puStack_40 = &LAB_0066335a;
  puStack_44 = (undefined1 *)0x663352;
  _System_LStrArrayClr(&local_30,3);
  return;
}


// --- SetGroupGameObjectsExecuteStateByCollideTagByHandle  @00662f74  body=216  c=0/10 ---
//   callees: FUN_007b1d58, FUN_007ca4f8, FUN_00863e74, GetDMScriptRoot, ResolveTaggedHandle, _Group_GetCount, _StateMachine_GetStateByName, _System_IntfCopy, ... +2 more


/* DWS-native: procedure SetGroupGameObjectsExecuteStateByCollideTagByHandle(grhandle: Integer;
   atag: Integer; const statename: String) */

void __stdcall
SetGroupGameObjectsExecuteStateByCollideTagByHandle(int grhandle,int atag,char *statename)

{
  bool bVar1;
  DMScriptRoot *root;
  undefined *puVar2;
  int iVar3;
  int iVar4;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_28;
  undefined1 *puStack_24;
  undefined1 *puStack_20;
  char *local_10;
  char *local_c;
  undefined4 local_8;
  
  puStack_20 = &stack0xfffffffc;
  local_8 = 0;
  local_c = (char *)0x0;
  local_10 = (char *)0x0;
  puStack_24 = &LAB_0066304c;
  uStack_28 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_28;
  _System_IntfCopy(&local_c,statename);
  local_8 = 0xffffffff;
  root = GetDMScriptRoot();
  puVar2 = ResolveTaggedHandle((undefined *)root,grhandle);
  if (puVar2 != (undefined *)0x0) {
    iVar3 = _Group_GetCount(puVar2);
    iVar3 = iVar3 + -1;
    if (-1 < iVar3) {
      do {
        iVar4 = FUN_007b1d58(puVar2,iVar3);
        if (*(int *)(iVar4 + 0x170) == atag) {
          FUN_00863e74(*(undefined4 *)(*(int *)(*(int *)(iVar4 + 200) + 0x28) + 0x10),local_8,
                       &local_10);
          bVar1 = _System_LStrEqu(local_10,local_c);
          if (bVar1) {
            FUN_007ca4f8(iVar4,local_8);
          }
          else {
            local_8 = _StateMachine_GetStateByName
                                (*(undefined4 *)(*(int *)(*(int *)(iVar4 + 200) + 0x28) + 0x10),
                                 local_c);
            FUN_007ca4f8(iVar4,local_8);
          }
        }
        iVar3 = iVar3 + -1;
      } while (iVar3 != -1);
    }
  }
  *in_FS_OFFSET = uStack_28;
  puStack_20 = &LAB_00663053;
  puStack_24 = (undefined1 *)0x66304b;
  _System_LStrArrayClr(&local_10,2);
  return;
}


// --- SetGroupGameObjectsExecuteStateByHandle  @00662e98  body=202  c=0/10 ---
//   callees: FUN_007b1d58, FUN_007ca4f8, FUN_00863e74, GetDMScriptRoot, ResolveTaggedHandle, _Group_GetCount, _StateMachine_GetStateByName, _System_IntfCopy, ... +2 more


/* DWS-native: procedure SetGroupGameObjectsExecuteStateByHandle(grhandle: Integer; const statename:
   String) */

void __stdcall SetGroupGameObjectsExecuteStateByHandle(int grhandle,char *statename)

{
  bool bVar1;
  DMScriptRoot *root;
  int iVar2;
  int iVar3;
  undefined4 uVar4;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_28;
  undefined1 *puStack_24;
  undefined1 *puStack_20;
  char *local_10;
  char *local_c;
  undefined *local_8;
  
  puStack_20 = &stack0xfffffffc;
  local_8 = (undefined *)0x0;
  local_c = (char *)0x0;
  local_10 = (char *)0x0;
  puStack_24 = &LAB_00662f62;
  uStack_28 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_28;
  _System_IntfCopy(&local_c,statename);
  uVar4 = 0xffffffff;
  root = GetDMScriptRoot();
  local_8 = ResolveTaggedHandle((undefined *)root,grhandle);
  if (local_8 != (undefined *)0x0) {
    iVar2 = _Group_GetCount(local_8);
    iVar2 = iVar2 + -1;
    if (-1 < iVar2) {
      do {
        iVar3 = FUN_007b1d58(local_8,iVar2);
        FUN_00863e74(*(undefined4 *)(*(int *)(*(int *)(iVar3 + 200) + 0x28) + 0x10),uVar4,&local_10)
        ;
        bVar1 = _System_LStrEqu(local_10,local_c);
        if (bVar1) {
          FUN_007ca4f8(iVar3,uVar4);
        }
        else {
          uVar4 = _StateMachine_GetStateByName
                            (*(undefined4 *)(*(int *)(*(int *)(iVar3 + 200) + 0x28) + 0x10),local_c)
          ;
          FUN_007ca4f8(iVar3,uVar4);
        }
        iVar2 = iVar2 + -1;
      } while (iVar2 != -1);
    }
  }
  *in_FS_OFFSET = uStack_28;
  puStack_20 = &LAB_00662f69;
  puStack_24 = (undefined1 *)0x662f61;
  _System_LStrArrayClr(&local_10,2);
  return;
}


// --- SetGroupGameObjectsExecuteStateResetTrackPointByHandle  @006636b0  body=114  c=0/7 ---
//   callees: FUN_007b1d58, FUN_007ca310, FUN_007d1d34, FUN_007d5ac0, GetDMScriptRoot, ResolveTaggedHandle, _Group_GetCount


/* DWS-native: procedure SetGroupGameObjectsExecuteStateResetTrackPointByHandle(grhandle: Integer;
   const statename: String) */

void __stdcall SetGroupGameObjectsExecuteStateResetTrackPointByHandle(int grhandle,char *statename)

{
  DMScriptRoot *root;
  undefined *puVar1;
  int iVar2;
  int iVar3;
  undefined4 uVar4;
  
  root = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle((undefined *)root,grhandle);
  if (puVar1 != (undefined *)0x0) {
    iVar2 = _Group_GetCount(puVar1);
    iVar2 = iVar2 + -1;
    if (-1 < iVar2) {
      do {
        iVar3 = FUN_007b1d58(puVar1,iVar2);
        FUN_007d1d34(*(undefined4 *)(iVar3 + 0xcc),0);
        uVar4 = FUN_007b1d58(puVar1,iVar2);
        FUN_007ca310(uVar4,statename);
        iVar3 = FUN_007b1d58(puVar1,iVar2);
        FUN_007d5ac0(*(undefined4 *)(iVar3 + 0xcc));
        iVar2 = iVar2 + -1;
      } while (iVar2 != -1);
    }
  }
  return;
}


// --- SetGroupGameObjectsFloatValueByHandle  @00663480  body=80  c=0/6 ---
//   callees: FUN_007b1d58, FUN_00864040, GetDMScriptRoot, ResolveTaggedHandle, _Group_GetCount, _TGameObject_GetSyncContext


/* DWS-native: procedure SetGroupGameObjectsFloatValueByHandle(grhandle: Integer; const key: String;
   value: Float) */

void __stdcall SetGroupGameObjectsFloatValueByHandle(int grhandle,char *key,float value)

{
  DMScriptRoot *root;
  undefined *puVar1;
  int iVar2;
  undefined4 uVar3;
  undefined4 extraout_ECX;
  undefined4 extraout_ECX_00;
  undefined4 uVar4;
  
  root = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle((undefined *)root,grhandle);
  if (puVar1 != (undefined *)0x0) {
    uVar4 = 0x6634a3;
    iVar2 = _Group_GetCount(puVar1);
    iVar2 = iVar2 + -1;
    uVar3 = extraout_ECX;
    if (-1 < iVar2) {
      do {
        FUN_007b1d58(puVar1,iVar2,uVar3,uVar4,value);
        uVar3 = _TGameObject_GetSyncContext();
        FUN_00864040(uVar3,key);
        iVar2 = iVar2 + -1;
        uVar3 = extraout_ECX_00;
      } while (iVar2 != -1);
    }
  }
  return;
}


// --- SetGroupGameObjectsFloatValueIndByHandle  @006635c0  body=80  c=0/6 ---
//   callees: FUN_007b1d58, FUN_0086429c, GetDMScriptRoot, ResolveTaggedHandle, _Group_GetCount, _TGameObject_GetSyncContext


/* DWS-native: procedure SetGroupGameObjectsFloatValueIndByHandle(grhandle: Integer; index: Integer;
   value: Float) */

void __stdcall SetGroupGameObjectsFloatValueIndByHandle(int grhandle,int index,float value)

{
  DMScriptRoot *root;
  undefined *puVar1;
  int iVar2;
  undefined4 uVar3;
  undefined4 extraout_ECX;
  undefined4 extraout_ECX_00;
  undefined4 uVar4;
  
  root = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle((undefined *)root,grhandle);
  if (puVar1 != (undefined *)0x0) {
    uVar4 = 0x6635e3;
    iVar2 = _Group_GetCount(puVar1);
    iVar2 = iVar2 + -1;
    uVar3 = extraout_ECX;
    if (-1 < iVar2) {
      do {
        FUN_007b1d58(puVar1,iVar2,uVar3,uVar4,value);
        uVar3 = _TGameObject_GetSyncContext();
        FUN_0086429c(uVar3,index);
        iVar2 = iVar2 + -1;
        uVar3 = extraout_ECX_00;
      } while (iVar2 != -1);
    }
  }
  return;
}


// --- SetGroupGameObjectsIntValueByHandle  @00663430  body=80  c=0/6 ---
//   callees: FUN_007b1d58, FUN_008640f4, GetDMScriptRoot, ResolveTaggedHandle, _Group_GetCount, _TGameObject_GetSyncContext


/* DWS-native: procedure SetGroupGameObjectsIntValueByHandle(grhandle: Integer; const key: String;
   value: Integer) */

void __stdcall SetGroupGameObjectsIntValueByHandle(int grhandle,char *key,int value)

{
  DMScriptRoot *root;
  undefined *puVar1;
  int iVar2;
  undefined4 uVar3;
  
  root = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle((undefined *)root,grhandle);
  if (puVar1 != (undefined *)0x0) {
    iVar2 = _Group_GetCount(puVar1);
    iVar2 = iVar2 + -1;
    if (-1 < iVar2) {
      do {
        FUN_007b1d58(puVar1,iVar2);
        uVar3 = _TGameObject_GetSyncContext();
        FUN_008640f4(uVar3,key,value);
        iVar2 = iVar2 + -1;
      } while (iVar2 != -1);
    }
  }
  return;
}


// --- SetGroupGameObjectsIntValueIndByHandle  @00663570  body=80  c=0/6 ---
//   callees: FUN_007b1d58, FUN_00864350, GetDMScriptRoot, ResolveTaggedHandle, _Group_GetCount, _TGameObject_GetSyncContext


/* DWS-native: procedure SetGroupGameObjectsIntValueIndByHandle(grhandle: Integer; index: Integer;
   value: Integer) */

void __stdcall SetGroupGameObjectsIntValueIndByHandle(int grhandle,int index,int value)

{
  DMScriptRoot *root;
  undefined *puVar1;
  int iVar2;
  undefined4 uVar3;
  
  root = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle((undefined *)root,grhandle);
  if (puVar1 != (undefined *)0x0) {
    iVar2 = _Group_GetCount(puVar1);
    iVar2 = iVar2 + -1;
    if (-1 < iVar2) {
      do {
        FUN_007b1d58(puVar1,iVar2);
        uVar3 = _TGameObject_GetSyncContext();
        FUN_00864350(uVar3,index,value);
        iVar2 = iVar2 + -1;
      } while (iVar2 != -1);
    }
  }
  return;
}


// --- SetGroupGameObjectsSwitchToStateByHandle  @006633b0  body=111  c=0/7 ---
//   callees: FUN_007b1d58, FUN_007ca2fc, GetDMScriptRoot, ResolveTaggedHandle, _Group_GetCount, _System_IntfCopy, _System_LStrClr


/* DWS-native: procedure SetGroupGameObjectsSwitchToStateByHandle(grhandle: Integer; const
   statename: String) */

void __stdcall SetGroupGameObjectsSwitchToStateByHandle(int grhandle,char *statename)

{
  DMScriptRoot *root;
  undefined *puVar1;
  int iVar2;
  undefined4 uVar3;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_1c;
  undefined1 *puStack_18;
  undefined1 *puStack_14;
  char *local_8;
  
  puStack_14 = &stack0xfffffffc;
  local_8 = (char *)0x0;
  puStack_18 = &LAB_0066341f;
  uStack_1c = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_1c;
  _System_IntfCopy(&local_8,statename);
  root = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle((undefined *)root,grhandle);
  if (puVar1 != (undefined *)0x0) {
    iVar2 = _Group_GetCount(puVar1);
    iVar2 = iVar2 + -1;
    if (-1 < iVar2) {
      do {
        uVar3 = FUN_007b1d58(puVar1,iVar2);
        FUN_007ca2fc(uVar3,local_8);
        iVar2 = iVar2 + -1;
      } while (iVar2 != -1);
    }
  }
  *in_FS_OFFSET = uStack_1c;
  puStack_14 = &LAB_00663426;
  puStack_18 = (undefined1 *)0x66341e;
  _System_LStrClr(&local_8);
  return;
}


// --- SetGroupGameObjectsTrackPointClearByHandle  @00663368  body=71  c=0/5 ---
//   callees: FUN_007b1d58, FUN_007d5ac0, GetDMScriptRoot, ResolveTaggedHandle, _Group_GetCount


/* DWS-native: procedure SetGroupGameObjectsTrackPointClearByHandle(grhandle: Integer) */

void __stdcall SetGroupGameObjectsTrackPointClearByHandle(int grhandle)

{
  DMScriptRoot *root;
  undefined *puVar1;
  int iVar2;
  int iVar3;
  
  root = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle((undefined *)root,grhandle);
  if (puVar1 != (undefined *)0x0) {
    iVar2 = _Group_GetCount(puVar1);
    iVar2 = iVar2 + -1;
    if (-1 < iVar2) {
      do {
        iVar3 = FUN_007b1d58(puVar1,iVar2);
        FUN_007d5ac0(*(undefined4 *)(iVar3 + 0xcc));
        iVar2 = iVar2 + -1;
      } while (iVar2 != -1);
    }
  }
  return;
}


// --- SetGroupGameObjectsValueByHandle  @00663520  body=80  c=0/6 ---
//   callees: FUN_007b1d58, FUN_00863fd0, GetDMScriptRoot, ResolveTaggedHandle, _Group_GetCount, _TGameObject_GetSyncContext


/* DWS-native: procedure SetGroupGameObjectsValueByHandle(grhandle: Integer; const key: String;
   const value: String) */

void __stdcall SetGroupGameObjectsValueByHandle(int grhandle,char *key,char *value)

{
  DMScriptRoot *root;
  undefined *puVar1;
  int iVar2;
  undefined4 uVar3;
  
  root = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle((undefined *)root,grhandle);
  if (puVar1 != (undefined *)0x0) {
    iVar2 = _Group_GetCount(puVar1);
    iVar2 = iVar2 + -1;
    if (-1 < iVar2) {
      do {
        FUN_007b1d58(puVar1,iVar2);
        uVar3 = _TGameObject_GetSyncContext();
        FUN_00863fd0(uVar3,key,value);
        iVar2 = iVar2 + -1;
      } while (iVar2 != -1);
    }
  }
  return;
}


// --- SetGroupGameObjectsValueIndByHandle  @00663610  body=80  c=0/6 ---
//   callees: FUN_007b1d58, FUN_0086422c, GetDMScriptRoot, ResolveTaggedHandle, _Group_GetCount, _TGameObject_GetSyncContext


/* DWS-native: procedure SetGroupGameObjectsValueIndByHandle(grhandle: Integer; index: Integer;
   const value: String) */

void __stdcall SetGroupGameObjectsValueIndByHandle(int grhandle,int index,char *value)

{
  DMScriptRoot *root;
  undefined *puVar1;
  int iVar2;
  undefined4 uVar3;
  
  root = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle((undefined *)root,grhandle);
  if (puVar1 != (undefined *)0x0) {
    iVar2 = _Group_GetCount(puVar1);
    iVar2 = iVar2 + -1;
    if (-1 < iVar2) {
      do {
        FUN_007b1d58(puVar1,iVar2);
        uVar3 = _TGameObject_GetSyncContext();
        FUN_0086422c(uVar3,index,value);
        iVar2 = iVar2 + -1;
      } while (iVar2 != -1);
    }
  }
  return;
}


