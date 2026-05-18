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
//   callees: FUN_007060d8, FUN_007be0b4, GetDMScriptRoot


/* DWS-native: function GetGroupGameObjectExistsByHandle(grhandle: Integer; const basename: String):
   Boolean */

bool __stdcall GetGroupGameObjectExistsByHandle(int grhandle,char *basename)

{
  undefined1 uVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_007060d8(uVar2,grhandle);
  if (iVar3 == 0) {
    uVar1 = 0;
  }
  else {
    uVar1 = FUN_007be0b4(iVar3,basename);
  }
  return (bool)uVar1;
}


// --- GetGroupGameObjectHandleByGridColRow  @00661e5c  body=46  c=0/3 ---
//   callees: FUN_007060d8, FUN_007c126c, GetDMScriptRoot


/* DWS-native: function GetGroupGameObjectHandleByGridColRow(grhandle: Integer; col: Integer; row:
   Integer): Integer */

int __stdcall GetGroupGameObjectHandleByGridColRow(int grhandle,int col,int row)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhandle);
  if (iVar2 == 0) {
    iVar2 = 0;
  }
  else {
    iVar2 = FUN_007c126c(*(undefined4 *)(iVar2 + 0x14),row,col);
  }
  return iVar2;
}


// --- GetGroupGameObjectHandleByGridColRowNearest  @00661e8c  body=54  c=0/3 ---
//   callees: FUN_007060d8, FUN_007c1290, GetDMScriptRoot


/* DWS-native: function GetGroupGameObjectHandleByGridColRowNearest(grhandle: Integer; col: Integer;
   row: Integer; colnearest: Boolean; rownearest: Boolean): Integer */

int __stdcall
GetGroupGameObjectHandleByGridColRowNearest
          (int grhandle,int col,int row,bool colnearest,bool rownearest)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhandle);
  if (iVar2 == 0) {
    iVar2 = 0;
  }
  else {
    iVar2 = FUN_007c1290(*(undefined4 *)(iVar2 + 0x14),row,col,colnearest,rownearest);
  }
  return iVar2;
}


// --- GetGroupGameObjectsGridIsGameObjectInColByHandle  @00661e1c  body=64  c=0/4 ---
//   callees: FUN_007060d8, FUN_007c20f0, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: function GetGroupGameObjectsGridIsGameObjectInColByHandle(grhandle: Integer;
   gohandle: Integer; index: Integer): Boolean */

bool __stdcall GetGroupGameObjectsGridIsGameObjectInColByHandle(int grhandle,int gohandle,int index)

{
  undefined1 uVar1;
  undefined4 uVar2;
  int iVar3;
  int iVar4;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_007060d8(uVar2,grhandle);
  uVar2 = GetDMScriptRoot();
  iVar4 = ValidateGameObjectHandle(uVar2,gohandle);
  uVar1 = 0;
  if ((iVar3 != 0) && (iVar4 != 0)) {
    uVar1 = FUN_007c20f0(*(undefined4 *)(iVar3 + 0x14),iVar4,index);
  }
  return (bool)uVar1;
}


// --- GetGroupGameObjectsGridIsGameObjectInRowByHandle  @00661ddc  body=64  c=0/4 ---
//   callees: FUN_007060d8, FUN_007c2050, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: function GetGroupGameObjectsGridIsGameObjectInRowByHandle(grhandle: Integer;
   gohandle: Integer; index: Integer): Boolean */

bool __stdcall GetGroupGameObjectsGridIsGameObjectInRowByHandle(int grhandle,int gohandle,int index)

{
  undefined1 uVar1;
  undefined4 uVar2;
  int iVar3;
  int iVar4;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_007060d8(uVar2,grhandle);
  uVar2 = GetDMScriptRoot();
  iVar4 = ValidateGameObjectHandle(uVar2,gohandle);
  uVar1 = 0;
  if ((iVar3 != 0) && (iVar4 != 0)) {
    uVar1 = FUN_007c2050(*(undefined4 *)(iVar3 + 0x14),iVar4,index);
  }
  return (bool)uVar1;
}


// --- GroupGameObjectsGridDefragmantationByHandle  @006623dc  body=32  c=0/3 ---
//   callees: FUN_007060d8, FUN_007c1998, GetDMScriptRoot


/* DWS-native: procedure GroupGameObjectsGridDefragmantationByHandle(grhandle: Integer) */

void __stdcall GroupGameObjectsGridDefragmantationByHandle(int grhandle)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhandle);
  if (iVar2 != 0) {
    FUN_007c1998(*(undefined4 *)(iVar2 + 0x14));
  }
  return;
}


// --- GroupGameObjectsGridDefragmantationHByHandle  @00662420  body=32  c=0/3 ---
//   callees: FUN_007060d8, FUN_007c1bd8, GetDMScriptRoot


/* DWS-native: procedure GroupGameObjectsGridDefragmantationHByHandle(grhandle: Integer) */

void __stdcall GroupGameObjectsGridDefragmantationHByHandle(int grhandle)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhandle);
  if (iVar2 != 0) {
    FUN_007c1bd8(*(undefined4 *)(iVar2 + 0x14));
  }
  return;
}


// --- GroupGameObjectsGridGetColumnsByHandle  @0066155c  body=37  c=0/2 ---
//   callees: FUN_007060d8, GetDMScriptRoot


/* DWS-native: function GroupGameObjectsGridGetColumnsByHandle(grhandle: Integer): Integer */

int __stdcall GroupGameObjectsGridGetColumnsByHandle(int grhandle)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhandle);
  if (iVar2 == 0) {
    iVar2 = 1;
  }
  else {
    iVar2 = *(int *)(*(int *)(iVar2 + 0x14) + 0x10);
  }
  return iVar2;
}


// --- GroupGameObjectsGridGetCountNullCellsHandle  @0066229c  body=45  c=0/3 ---
//   callees: FUN_007060d8, FUN_007b1f4c, GetDMScriptRoot


/* DWS-native: function GroupGameObjectsGridGetCountNullCellsHandle(grhandle: Integer): Integer */

int __stdcall GroupGameObjectsGridGetCountNullCellsHandle(int grhandle)

{
  undefined4 uVar1;
  int iVar2;
  int iVar3;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhandle);
  if (iVar2 == 0) {
    iVar3 = 0;
  }
  else {
    iVar3 = FUN_007b1f4c(iVar2);
    iVar3 = iVar3 - *(int *)(*(int *)(iVar2 + 0x14) + 0xc);
  }
  return iVar3;
}


// --- GroupGameObjectsGridGetGameObjectHandlePosition  @006622cc  body=116  c=0/3 ---
//   callees: FUN_007c2190, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: function GroupGameObjectsGridGetGameObjectHandlePosition(gohandle: Integer; var col:
   Integer; var row: Integer): Boolean */

bool __stdcall GroupGameObjectsGridGetGameObjectHandlePosition(int gohandle,int *col,int *row)

{
  bool bVar1;
  undefined4 uVar2;
  int iVar3;
  undefined2 local_8;
  undefined2 uStack_6;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = ValidateGameObjectHandle(uVar2,gohandle);
  if ((iVar3 == 0) || (*(int *)(iVar3 + 0xac) == 0)) {
    *col = -1;
    *row = -1;
    bVar1 = false;
  }
  else {
    iVar3 = FUN_007c2190(*(undefined4 *)(*(int *)(iVar3 + 0xac) + 0x14),iVar3);
    local_8 = (short)iVar3;
    *col = (int)local_8;
    uStack_6 = (short)((uint)iVar3 >> 0x10);
    *row = (int)uStack_6;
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
//   callees: FUN_007060d8, FUN_00847144, GetDMScriptRoot


/* DWS-native: function GroupGameObjectsGridGetGridFormatByHandle(grhandle: Integer): String */

char * __stdcall GroupGameObjectsGridGetGridFormatByHandle(int grhandle)

{
  undefined4 uVar1;
  int iVar2;
  char *pcVar3;
  undefined4 in_stack_00000008;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,in_stack_00000008);
  pcVar3 = (char *)0x0;
  if (iVar2 != 0) {
    pcVar3 = (char *)FUN_00847144(CONCAT31((int3)((uint)*(int *)(iVar2 + 0x14) >> 8),
                                           *(undefined1 *)(*(int *)(iVar2 + 0x14) + 0x1c)),grhandle)
    ;
  }
  return pcVar3;
}


// --- GroupGameObjectsGridGetIsDefragmentationNeededByHandle  @00661ee4  body=36  c=0/3 ---
//   callees: FUN_007060d8, FUN_007c16dc, GetDMScriptRoot


/* DWS-native: function GroupGameObjectsGridGetIsDefragmentationNeededByHandle(grhandle: Integer):
   Boolean */

bool __stdcall GroupGameObjectsGridGetIsDefragmentationNeededByHandle(int grhandle)

{
  undefined1 uVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_007060d8(uVar2,grhandle);
  if (iVar3 == 0) {
    uVar1 = 0;
  }
  else {
    uVar1 = FUN_007c16dc(*(undefined4 *)(iVar3 + 0x14));
  }
  return (bool)uVar1;
}


// --- GroupGameObjectsGridGetIsDefragmentationNeededHByHandle  @006623fc  body=36  c=0/3 ---
//   callees: FUN_007060d8, FUN_007c17b4, GetDMScriptRoot


/* DWS-native: function GroupGameObjectsGridGetIsDefragmentationNeededHByHandle(grhandle: Integer):
   Boolean */

bool __stdcall GroupGameObjectsGridGetIsDefragmentationNeededHByHandle(int grhandle)

{
  undefined1 uVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_007060d8(uVar2,grhandle);
  if (iVar3 == 0) {
    uVar1 = 0;
  }
  else {
    uVar1 = FUN_007c17b4(*(undefined4 *)(iVar3 + 0x14));
  }
  return (bool)uVar1;
}


// --- GroupGameObjectsGridGetNeedDefragmantationByHandle  @00661c50  body=34  c=0/2 ---
//   callees: FUN_007060d8, GetDMScriptRoot


/* DWS-native: function GroupGameObjectsGridGetNeedDefragmantationByHandle(grhandle: Integer):
   Boolean */

bool __stdcall GroupGameObjectsGridGetNeedDefragmantationByHandle(int grhandle)

{
  undefined4 uVar1;
  int iVar2;
  undefined1 unaff_BL;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhandle);
  if (iVar2 != 0) {
    unaff_BL = *(undefined1 *)(*(int *)(iVar2 + 0x14) + 0x38);
  }
  return (bool)unaff_BL;
}


// --- GroupGameObjectsGridGetRowsByHandle  @00661584  body=37  c=0/2 ---
//   callees: FUN_007060d8, GetDMScriptRoot


/* DWS-native: function GroupGameObjectsGridGetRowsByHandle(grhandle: Integer): Integer */

int __stdcall GroupGameObjectsGridGetRowsByHandle(int grhandle)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhandle);
  if (iVar2 == 0) {
    iVar2 = 1;
  }
  else {
    iVar2 = *(int *)(*(int *)(iVar2 + 0x14) + 0x18);
  }
  return iVar2;
}


// --- GroupGameObjectsGridInitialize  @00665c20  body=38  c=0/3 ---
//   callees: FUN_007060d8, FUN_007c1578, GetDMScriptRoot


/* DWS-native: procedure GroupGameObjectsGridInitialize(grhandle: Integer; rows, cols: Integer) */

void __stdcall GroupGameObjectsGridInitialize(int grhandle,int rows,int cols)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhandle);
  if (iVar2 != 0) {
    FUN_007c1578(*(undefined4 *)(iVar2 + 0x14),rows,cols);
  }
  return;
}


// --- GroupGameObjectsGridRebuildByHandle  @00661628  body=32  c=0/3 ---
//   callees: FUN_007060d8, FUN_007c0540, GetDMScriptRoot


/* DWS-native: procedure GroupGameObjectsGridRebuildByHandle(grhandle: Integer) */

void __stdcall GroupGameObjectsGridRebuildByHandle(int grhandle)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhandle);
  if (iVar2 != 0) {
    FUN_007c0540(*(undefined4 *)(iVar2 + 0x14));
  }
  return;
}


// --- GroupGameObjectsGridRebuildExtByHandle  @00661648  body=44  c=0/3 ---
//   callees: FUN_007060d8, FUN_007c0ff8, GetDMScriptRoot


/* DWS-native: procedure GroupGameObjectsGridRebuildExtByHandle(grhandle: Integer; x, y, dirx, diry:
   Float) */

void __stdcall
GroupGameObjectsGridRebuildExtByHandle(int grhandle,float x,float y,float dirx,float diry)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhandle);
  if (iVar2 != 0) {
    FUN_007c0ff8(*(undefined4 *)(iVar2 + 0x14));
  }
  return;
}


// --- GroupGameObjectsGridRebuildExtDefaultByHandle  @00661674  body=40  c=0/3 ---
//   callees: FUN_007060d8, FUN_007c0ff8, GetDMScriptRoot


/* DWS-native: procedure GroupGameObjectsGridRebuildExtDefaultByHandle(grhandle: Integer) */

void __stdcall GroupGameObjectsGridRebuildExtDefaultByHandle(int grhandle)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhandle);
  if (iVar2 != 0) {
    FUN_007c0ff8(*(undefined4 *)(iVar2 + 0x14));
  }
  return;
}


// --- GroupGameObjectsGridSetColumnsByHandle  @00661538  body=35  c=0/3 ---
//   callees: FUN_007060d8, FUN_007c2544, GetDMScriptRoot


/* DWS-native: procedure GroupGameObjectsGridSetColumnsByHandle(grhandle: Integer; columns: Integer)
    */

void __stdcall GroupGameObjectsGridSetColumnsByHandle(int grhandle,int columns)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhandle);
  if (iVar2 != 0) {
    FUN_007c2544(*(undefined4 *)(iVar2 + 0x14),columns);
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
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = ValidateGameObjectHandle(uVar2,gohandle);
  if ((iVar3 != 0) && (*(int *)(iVar3 + 0xac) != 0)) {
    cVar1 = FUN_004a6b30();
    if (cVar1 != '\0') {
      cVar1 = FUN_004a6b30();
      if (cVar1 != '\0') {
        *(int *)(*(int *)(*(int *)(*(int *)(*(int *)(iVar3 + 0xac) + 0x14) + 4) + row * 4) + col * 4
                ) = iVar3;
      }
    }
  }
  return;
}


// --- GroupGameObjectsGridSetGridFormatByHandle  @006615ac  body=46  c=0/4 ---
//   callees: FUN_007060d8, FUN_007c255c, FUN_0084710c, GetDMScriptRoot


/* DWS-native: procedure GroupGameObjectsGridSetGridFormatByHandle(grhandle: Integer; const
   gridformat: String) */

void __stdcall GroupGameObjectsGridSetGridFormatByHandle(int grhandle,char *gridformat)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhandle);
  if (iVar2 != 0) {
    uVar1 = FUN_0084710c(gridformat);
    FUN_007c255c(*(undefined4 *)(iVar2 + 0x14),uVar1);
  }
  return;
}


// --- GroupGameObjectsGridSetNeedDefragmantationByHandle  @00661c2c  body=33  c=0/2 ---
//   callees: FUN_007060d8, GetDMScriptRoot


/* DWS-native: procedure GroupGameObjectsGridSetNeedDefragmantationByHandle(grhandle: Integer;
   needdefragmentation: Boolean) */

void __stdcall
GroupGameObjectsGridSetNeedDefragmantationByHandle(int grhandle,bool needdefragmentation)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhandle);
  if (iVar2 != 0) {
    *(bool *)(*(int *)(iVar2 + 0x14) + 0x38) = needdefragmentation;
  }
  return;
}


// --- SetGroupGameObjectsBoolValueByHandle  @006634d0  body=80  c=0/6 ---
//   callees: FUN_007060d8, FUN_007b1d58, FUN_007b1f4c, FUN_007c32ec, FUN_008641d8, GetDMScriptRoot


/* DWS-native: procedure SetGroupGameObjectsBoolValueByHandle(grhandle: Integer; const key: String;
   value: Boolean) */

void __stdcall SetGroupGameObjectsBoolValueByHandle(int grhandle,char *key,bool value)

{
  undefined4 uVar1;
  int iVar2;
  int iVar3;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhandle);
  if (iVar2 != 0) {
    iVar3 = FUN_007b1f4c(iVar2);
    iVar3 = iVar3 + -1;
    if (-1 < iVar3) {
      do {
        FUN_007b1d58(iVar2,iVar3);
        uVar1 = FUN_007c32ec();
        FUN_008641d8(uVar1,key,value);
        iVar3 = iVar3 + -1;
      } while (iVar3 != -1);
    }
  }
  return;
}


// --- SetGroupGameObjectsBoolValueIndByHandle  @00663660  body=80  c=0/6 ---
//   callees: FUN_007060d8, FUN_007b1d58, FUN_007b1f4c, FUN_007c32ec, FUN_0086444c, GetDMScriptRoot


/* DWS-native: procedure SetGroupGameObjectsBoolValueIndByHandle(grhandle: Integer; index: Integer;
   value: Boolean) */

void __stdcall SetGroupGameObjectsBoolValueIndByHandle(int grhandle,int index,bool value)

{
  undefined4 uVar1;
  int iVar2;
  int iVar3;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhandle);
  if (iVar2 != 0) {
    iVar3 = FUN_007b1f4c(iVar2);
    iVar3 = iVar3 + -1;
    if (-1 < iVar3) {
      do {
        FUN_007b1d58(iVar2,iVar3);
        uVar1 = FUN_007c32ec();
        FUN_0086444c(uVar1,index,value);
        iVar3 = iVar3 + -1;
      } while (iVar3 != -1);
    }
  }
  return;
}


// --- SetGroupGameObjectsCurrentPointByHandle  @00662e48  body=78  c=0/5 ---
//   callees: FUN_007060d8, FUN_007b1d58, FUN_007b1f4c, FUN_007d1d34, GetDMScriptRoot


/* DWS-native: procedure SetGroupGameObjectsCurrentPointByHandle(grhandle: Integer; index: Integer)
    */

void __stdcall SetGroupGameObjectsCurrentPointByHandle(int grhandle,int index)

{
  undefined4 uVar1;
  int iVar2;
  int iVar3;
  int iVar4;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhandle);
  if (iVar2 != 0) {
    iVar3 = FUN_007b1f4c(iVar2);
    iVar3 = iVar3 + -1;
    if (-1 < iVar3) {
      do {
        iVar4 = FUN_007b1d58(iVar2,iVar3);
        FUN_007d1d34(*(undefined4 *)(iVar4 + 0xcc),index);
        iVar3 = iVar3 + -1;
      } while (iVar3 != -1);
    }
  }
  return;
}


// --- SetGroupGameObjectsDelayExecuteStateByHandle  @0066305c  body=759  c=0/13 ---
//   callees: FUN_00405424, FUN_0040be30, FUN_007060d8, FUN_0078e2bc, FUN_0078ee24, FUN_007b049c, FUN_007b1d58, FUN_007b1f4c, ... +5 more


/* DWS-native: procedure SetGroupGameObjectsDelayExecuteStateByHandle(grhandle: Integer; const
   statename: String; aoffset, anoise, ainc: Float) */

void __stdcall
SetGroupGameObjectsDelayExecuteStateByHandle
          (int grhandle,char *statename,float aoffset,float anoise,float ainc)

{
  undefined1 *puVar1;
  float10 fVar2;
  float10 fVar3;
  char cVar4;
  undefined4 uVar5;
  int iVar6;
  int iVar7;
  int iVar8;
  undefined4 *in_FS_OFFSET;
  float10 in_ST1;
  float10 in_ST3;
  float10 in_ST5;
  float10 fVar9;
  float10 in_ST6;
  float10 fVar10;
  undefined4 uStack_48;
  undefined1 *puStack_44;
  undefined1 *puStack_40;
  undefined4 local_30;
  undefined4 local_2c;
  undefined4 local_28;
  int local_24;
  int local_20;
  int local_1c;
  float local_18;
  float local_14;
  int local_10;
  undefined4 local_c;
  int local_8;
  
  puStack_40 = &stack0xfffffffc;
  local_30 = 0;
  local_2c = 0;
  local_28 = 0;
  puStack_44 = &LAB_00663353;
  uStack_48 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_48;
  uVar5 = GetDMScriptRoot();
  local_8 = FUN_007060d8(uVar5,grhandle);
  if (local_8 != 0) {
    iVar8 = -1;
    local_24 = *(int *)(*(int *)(local_8 + 0x14) + 0x18) + -1;
    local_14 = (float)local_24 * ainc + aoffset;
    fVar9 = in_ST6;
    local_c = FUN_007b049c(local_8);
    if (*(char *)(local_8 + 0xa4) == '\0') {
      if (*(char *)(local_8 + 0xa6) == '\0') {
        iVar6 = *(int *)(*(int *)(local_8 + 0x14) + 0x18) + -1;
        if (-1 < iVar6) {
          do {
            local_10 = iVar6;
            iVar6 = *(int *)(*(int *)(local_8 + 0x14) + 0x10) + -1;
            if (-1 < iVar6) {
              do {
                iVar7 = FUN_007c126c(*(undefined4 *)(local_8 + 0x14),local_10,iVar6);
                if (iVar7 != 0) {
                  FUN_0078ee24(local_c);
                  FUN_0078e2bc(local_c);
                  local_18 = (float)((in_ST1 * (float10)anoise - (float10)anoise / (float10)2.0) +
                                    (float10)local_14);
                  in_ST6 = fVar9;
                  fVar10 = fVar9;
                  FUN_00863e74(*(undefined4 *)(*(int *)(*(int *)(iVar7 + 200) + 0x28) + 0x10),iVar8,
                               &local_30);
                  cVar4 = FUN_0040be30(local_30,statename);
                  in_ST1 = in_ST3;
                  fVar2 = in_ST5;
                  fVar3 = fVar9;
                  if (cVar4 == '\0') {
                    iVar8 = FUN_00863c3c(*(undefined4 *)
                                          (*(int *)(*(int *)(iVar7 + 200) + 0x28) + 0x10),statename)
                    ;
                    in_ST1 = in_ST3;
                    fVar2 = in_ST5;
                    fVar3 = fVar9;
                  }
                  fVar9 = fVar10;
                  in_ST5 = fVar3;
                  in_ST3 = fVar2;
                  if (iVar8 != *(int *)(iVar7 + 0x17c) + -1) {
                    FUN_007ca388(iVar7,iVar8);
                  }
                }
                iVar6 = iVar6 + -1;
              } while (iVar6 != -1);
            }
            local_14 = local_14 - ainc;
            local_10 = local_10 + -1;
            fVar9 = in_ST6;
            iVar6 = local_10;
          } while (local_10 != -1);
        }
      }
      else {
        iVar6 = *(int *)(*(int *)(local_8 + 0x14) + 0x18);
        if (-1 < iVar6 + -1) {
          local_10 = 0;
          local_1c = iVar6;
          do {
            iVar6 = *(int *)(*(int *)(local_8 + 0x14) + 0x10);
            if (-1 < iVar6 + -1) {
              iVar7 = 0;
              local_20 = iVar6;
              do {
                iVar6 = FUN_007c126c(*(undefined4 *)(local_8 + 0x14),local_10,iVar7);
                if (iVar6 != 0) {
                  FUN_0078ee24(local_c);
                  FUN_0078e2bc(local_c);
                  local_18 = (float)((in_ST1 * (float10)anoise - (float10)anoise / (float10)2.0) +
                                    (float10)local_14);
                  in_ST6 = fVar9;
                  fVar10 = fVar9;
                  FUN_00863e74(*(undefined4 *)(*(int *)(*(int *)(iVar6 + 200) + 0x28) + 0x10),iVar8,
                               &local_2c);
                  cVar4 = FUN_0040be30(local_2c,statename);
                  in_ST1 = in_ST3;
                  fVar2 = in_ST5;
                  fVar3 = fVar9;
                  if (cVar4 == '\0') {
                    iVar8 = FUN_00863c3c(*(undefined4 *)
                                          (*(int *)(*(int *)(iVar6 + 200) + 0x28) + 0x10),statename)
                    ;
                    in_ST1 = in_ST3;
                    fVar2 = in_ST5;
                    fVar3 = fVar9;
                  }
                  fVar9 = fVar10;
                  in_ST5 = fVar3;
                  in_ST3 = fVar2;
                  if (iVar8 != *(int *)(iVar6 + 0x17c) + -1) {
                    FUN_007ca388(iVar6,iVar8);
                  }
                }
                iVar7 = iVar7 + 1;
                local_20 = local_20 + -1;
              } while (local_20 != 0);
            }
            local_14 = local_14 - ainc;
            local_10 = local_10 + 1;
            local_1c = local_1c + -1;
            fVar9 = in_ST6;
          } while (local_1c != 0);
          local_1c = 0;
        }
      }
    }
    else {
      iVar6 = FUN_007b1f4c(local_8);
      iVar6 = iVar6 + -1;
      if (-1 < iVar6) {
        do {
          FUN_0078ee24(local_c);
          fVar10 = fVar9;
          FUN_0078e2bc(local_c);
          local_18 = (float)(in_ST1 * (float10)anoise);
          iVar7 = FUN_007b1d58(local_8,iVar6);
          FUN_00863e74(*(undefined4 *)(*(int *)(*(int *)(iVar7 + 200) + 0x28) + 0x10),iVar8,
                       &local_28);
          cVar4 = FUN_0040be30(local_28,statename);
          in_ST1 = in_ST3;
          fVar2 = in_ST5;
          fVar3 = fVar9;
          if (cVar4 == '\0') {
            iVar8 = FUN_00863c3c(*(undefined4 *)(*(int *)(*(int *)(iVar7 + 200) + 0x28) + 0x10),
                                 statename);
            in_ST1 = in_ST3;
            fVar2 = in_ST5;
            fVar3 = fVar9;
          }
          fVar9 = fVar10;
          in_ST5 = fVar3;
          in_ST3 = fVar2;
          if (iVar8 != *(int *)(iVar7 + 0x17c) + -1) {
            FUN_007ca388(iVar7,iVar8);
          }
          iVar6 = iVar6 + -1;
        } while (iVar6 != -1);
      }
    }
  }
  puVar1 = puStack_40;
  *in_FS_OFFSET = uStack_48;
  puStack_40 = &LAB_0066335a;
  puStack_44 = (undefined1 *)0x663352;
  FUN_00405424(&local_30,3,puVar1);
  return;
}


// --- SetGroupGameObjectsExecuteStateByCollideTagByHandle  @00662f74  body=216  c=0/10 ---
//   callees: FUN_00405424, FUN_00405498, FUN_0040be30, FUN_007060d8, FUN_007b1d58, FUN_007b1f4c, FUN_007ca4f8, FUN_00863c3c, ... +2 more


/* DWS-native: procedure SetGroupGameObjectsExecuteStateByCollideTagByHandle(grhandle: Integer;
   atag: Integer; const statename: String) */

void __stdcall
SetGroupGameObjectsExecuteStateByCollideTagByHandle(int grhandle,int atag,char *statename)

{
  undefined1 *puVar1;
  char cVar2;
  undefined4 uVar3;
  int iVar4;
  int iVar5;
  int iVar6;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_28;
  undefined1 *puStack_24;
  undefined1 *puStack_20;
  undefined4 local_10;
  undefined4 local_c;
  undefined4 local_8;
  
  puStack_20 = &stack0xfffffffc;
  local_8 = 0;
  local_c = 0;
  local_10 = 0;
  puStack_24 = &LAB_0066304c;
  uStack_28 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_28;
  FUN_00405498(&local_c,statename);
  local_8 = 0xffffffff;
  uVar3 = GetDMScriptRoot();
  iVar4 = FUN_007060d8(uVar3,grhandle);
  if (iVar4 != 0) {
    iVar5 = FUN_007b1f4c(iVar4);
    iVar5 = iVar5 + -1;
    if (-1 < iVar5) {
      do {
        iVar6 = FUN_007b1d58(iVar4,iVar5);
        if (*(int *)(iVar6 + 0x170) == atag) {
          FUN_00863e74(*(undefined4 *)(*(int *)(*(int *)(iVar6 + 200) + 0x28) + 0x10),local_8,
                       &local_10);
          cVar2 = FUN_0040be30(local_10,local_c);
          if (cVar2 == '\0') {
            local_8 = FUN_00863c3c(*(undefined4 *)(*(int *)(*(int *)(iVar6 + 200) + 0x28) + 0x10),
                                   local_c);
            FUN_007ca4f8(iVar6,local_8);
          }
          else {
            FUN_007ca4f8(iVar6,local_8);
          }
        }
        iVar5 = iVar5 + -1;
      } while (iVar5 != -1);
    }
  }
  puVar1 = puStack_20;
  *in_FS_OFFSET = uStack_28;
  puStack_20 = &LAB_00663053;
  puStack_24 = (undefined1 *)0x66304b;
  FUN_00405424(&local_10,2,puVar1);
  return;
}


// --- SetGroupGameObjectsExecuteStateByHandle  @00662e98  body=202  c=0/10 ---
//   callees: FUN_00405424, FUN_00405498, FUN_0040be30, FUN_007060d8, FUN_007b1d58, FUN_007b1f4c, FUN_007ca4f8, FUN_00863c3c, ... +2 more


/* DWS-native: procedure SetGroupGameObjectsExecuteStateByHandle(grhandle: Integer; const statename:
   String) */

void __stdcall SetGroupGameObjectsExecuteStateByHandle(int grhandle,char *statename)

{
  undefined1 *puVar1;
  char cVar2;
  undefined4 uVar3;
  int iVar4;
  int iVar5;
  undefined4 uVar6;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_28;
  undefined1 *puStack_24;
  undefined1 *puStack_20;
  undefined4 local_10;
  undefined4 local_c;
  int local_8;
  
  puStack_20 = &stack0xfffffffc;
  local_8 = 0;
  local_c = 0;
  local_10 = 0;
  puStack_24 = &LAB_00662f62;
  uStack_28 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_28;
  FUN_00405498(&local_c,statename);
  uVar6 = 0xffffffff;
  uVar3 = GetDMScriptRoot();
  local_8 = FUN_007060d8(uVar3,grhandle);
  if (local_8 != 0) {
    iVar4 = FUN_007b1f4c(local_8);
    iVar4 = iVar4 + -1;
    if (-1 < iVar4) {
      do {
        iVar5 = FUN_007b1d58(local_8,iVar4);
        FUN_00863e74(*(undefined4 *)(*(int *)(*(int *)(iVar5 + 200) + 0x28) + 0x10),uVar6,&local_10)
        ;
        cVar2 = FUN_0040be30(local_10,local_c);
        if (cVar2 == '\0') {
          uVar6 = FUN_00863c3c(*(undefined4 *)(*(int *)(*(int *)(iVar5 + 200) + 0x28) + 0x10),
                               local_c);
          FUN_007ca4f8(iVar5,uVar6);
        }
        else {
          FUN_007ca4f8(iVar5,uVar6);
        }
        iVar4 = iVar4 + -1;
      } while (iVar4 != -1);
    }
  }
  puVar1 = puStack_20;
  *in_FS_OFFSET = uStack_28;
  puStack_20 = &LAB_00662f69;
  puStack_24 = (undefined1 *)0x662f61;
  FUN_00405424(&local_10,2,puVar1);
  return;
}


// --- SetGroupGameObjectsExecuteStateResetTrackPointByHandle  @006636b0  body=114  c=0/7 ---
//   callees: FUN_007060d8, FUN_007b1d58, FUN_007b1f4c, FUN_007ca310, FUN_007d1d34, FUN_007d5ac0, GetDMScriptRoot


/* DWS-native: procedure SetGroupGameObjectsExecuteStateResetTrackPointByHandle(grhandle: Integer;
   const statename: String) */

void __stdcall SetGroupGameObjectsExecuteStateResetTrackPointByHandle(int grhandle,char *statename)

{
  undefined4 uVar1;
  int iVar2;
  int iVar3;
  int iVar4;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhandle);
  if (iVar2 != 0) {
    iVar3 = FUN_007b1f4c(iVar2);
    iVar3 = iVar3 + -1;
    if (-1 < iVar3) {
      do {
        iVar4 = FUN_007b1d58(iVar2,iVar3);
        FUN_007d1d34(*(undefined4 *)(iVar4 + 0xcc),0);
        uVar1 = FUN_007b1d58(iVar2,iVar3);
        FUN_007ca310(uVar1,statename);
        iVar4 = FUN_007b1d58(iVar2,iVar3);
        FUN_007d5ac0(*(undefined4 *)(iVar4 + 0xcc));
        iVar3 = iVar3 + -1;
      } while (iVar3 != -1);
    }
  }
  return;
}


// --- SetGroupGameObjectsFloatValueByHandle  @00663480  body=80  c=0/6 ---
//   callees: FUN_007060d8, FUN_007b1d58, FUN_007b1f4c, FUN_007c32ec, FUN_00864040, GetDMScriptRoot


/* DWS-native: procedure SetGroupGameObjectsFloatValueByHandle(grhandle: Integer; const key: String;
   value: Float) */

void __stdcall SetGroupGameObjectsFloatValueByHandle(int grhandle,char *key,float value)

{
  undefined4 uVar1;
  int iVar2;
  int iVar3;
  undefined4 extraout_ECX;
  undefined4 extraout_ECX_00;
  undefined4 uVar4;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhandle);
  if (iVar2 != 0) {
    uVar4 = 0x6634a3;
    iVar3 = FUN_007b1f4c(iVar2);
    iVar3 = iVar3 + -1;
    uVar1 = extraout_ECX;
    if (-1 < iVar3) {
      do {
        FUN_007b1d58(iVar2,iVar3,uVar1,uVar4,value);
        uVar1 = FUN_007c32ec();
        FUN_00864040(uVar1,key);
        iVar3 = iVar3 + -1;
        uVar1 = extraout_ECX_00;
      } while (iVar3 != -1);
    }
  }
  return;
}


// --- SetGroupGameObjectsFloatValueIndByHandle  @006635c0  body=80  c=0/6 ---
//   callees: FUN_007060d8, FUN_007b1d58, FUN_007b1f4c, FUN_007c32ec, FUN_0086429c, GetDMScriptRoot


/* DWS-native: procedure SetGroupGameObjectsFloatValueIndByHandle(grhandle: Integer; index: Integer;
   value: Float) */

void __stdcall SetGroupGameObjectsFloatValueIndByHandle(int grhandle,int index,float value)

{
  undefined4 uVar1;
  int iVar2;
  int iVar3;
  undefined4 extraout_ECX;
  undefined4 extraout_ECX_00;
  undefined4 uVar4;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhandle);
  if (iVar2 != 0) {
    uVar4 = 0x6635e3;
    iVar3 = FUN_007b1f4c(iVar2);
    iVar3 = iVar3 + -1;
    uVar1 = extraout_ECX;
    if (-1 < iVar3) {
      do {
        FUN_007b1d58(iVar2,iVar3,uVar1,uVar4,value);
        uVar1 = FUN_007c32ec();
        FUN_0086429c(uVar1,index);
        iVar3 = iVar3 + -1;
        uVar1 = extraout_ECX_00;
      } while (iVar3 != -1);
    }
  }
  return;
}


// --- SetGroupGameObjectsIntValueByHandle  @00663430  body=80  c=0/6 ---
//   callees: FUN_007060d8, FUN_007b1d58, FUN_007b1f4c, FUN_007c32ec, FUN_008640f4, GetDMScriptRoot


/* DWS-native: procedure SetGroupGameObjectsIntValueByHandle(grhandle: Integer; const key: String;
   value: Integer) */

void __stdcall SetGroupGameObjectsIntValueByHandle(int grhandle,char *key,int value)

{
  undefined4 uVar1;
  int iVar2;
  int iVar3;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhandle);
  if (iVar2 != 0) {
    iVar3 = FUN_007b1f4c(iVar2);
    iVar3 = iVar3 + -1;
    if (-1 < iVar3) {
      do {
        FUN_007b1d58(iVar2,iVar3);
        uVar1 = FUN_007c32ec();
        FUN_008640f4(uVar1,key,value);
        iVar3 = iVar3 + -1;
      } while (iVar3 != -1);
    }
  }
  return;
}


// --- SetGroupGameObjectsIntValueIndByHandle  @00663570  body=80  c=0/6 ---
//   callees: FUN_007060d8, FUN_007b1d58, FUN_007b1f4c, FUN_007c32ec, FUN_00864350, GetDMScriptRoot


/* DWS-native: procedure SetGroupGameObjectsIntValueIndByHandle(grhandle: Integer; index: Integer;
   value: Integer) */

void __stdcall SetGroupGameObjectsIntValueIndByHandle(int grhandle,int index,int value)

{
  undefined4 uVar1;
  int iVar2;
  int iVar3;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhandle);
  if (iVar2 != 0) {
    iVar3 = FUN_007b1f4c(iVar2);
    iVar3 = iVar3 + -1;
    if (-1 < iVar3) {
      do {
        FUN_007b1d58(iVar2,iVar3);
        uVar1 = FUN_007c32ec();
        FUN_00864350(uVar1,index,value);
        iVar3 = iVar3 + -1;
      } while (iVar3 != -1);
    }
  }
  return;
}


// --- SetGroupGameObjectsSwitchToStateByHandle  @006633b0  body=111  c=0/7 ---
//   callees: FUN_00405498, FUN_007060d8, FUN_007b1d58, FUN_007b1f4c, FUN_007ca2fc, GetDMScriptRoot, _System_LStrClr


/* DWS-native: procedure SetGroupGameObjectsSwitchToStateByHandle(grhandle: Integer; const
   statename: String) */

void __stdcall SetGroupGameObjectsSwitchToStateByHandle(int grhandle,char *statename)

{
  undefined1 *puVar1;
  undefined4 uVar2;
  int iVar3;
  int iVar4;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_1c;
  undefined1 *puStack_18;
  undefined1 *puStack_14;
  undefined4 local_8;
  
  puStack_14 = &stack0xfffffffc;
  local_8 = 0;
  puStack_18 = &LAB_0066341f;
  uStack_1c = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_1c;
  FUN_00405498(&local_8,statename);
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_007060d8(uVar2,grhandle);
  if (iVar3 != 0) {
    iVar4 = FUN_007b1f4c(iVar3);
    iVar4 = iVar4 + -1;
    if (-1 < iVar4) {
      do {
        uVar2 = FUN_007b1d58(iVar3,iVar4);
        FUN_007ca2fc(uVar2,local_8);
        iVar4 = iVar4 + -1;
      } while (iVar4 != -1);
    }
  }
  puVar1 = puStack_14;
  *in_FS_OFFSET = uStack_1c;
  puStack_14 = &LAB_00663426;
  puStack_18 = (undefined1 *)0x66341e;
  _System_LStrClr(&local_8,uStack_1c,puVar1);
  return;
}


// --- SetGroupGameObjectsTrackPointClearByHandle  @00663368  body=71  c=0/5 ---
//   callees: FUN_007060d8, FUN_007b1d58, FUN_007b1f4c, FUN_007d5ac0, GetDMScriptRoot


/* DWS-native: procedure SetGroupGameObjectsTrackPointClearByHandle(grhandle: Integer) */

void __stdcall SetGroupGameObjectsTrackPointClearByHandle(int grhandle)

{
  undefined4 uVar1;
  int iVar2;
  int iVar3;
  int iVar4;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhandle);
  if (iVar2 != 0) {
    iVar3 = FUN_007b1f4c(iVar2);
    iVar3 = iVar3 + -1;
    if (-1 < iVar3) {
      do {
        iVar4 = FUN_007b1d58(iVar2,iVar3);
        FUN_007d5ac0(*(undefined4 *)(iVar4 + 0xcc));
        iVar3 = iVar3 + -1;
      } while (iVar3 != -1);
    }
  }
  return;
}


// --- SetGroupGameObjectsValueByHandle  @00663520  body=80  c=0/6 ---
//   callees: FUN_007060d8, FUN_007b1d58, FUN_007b1f4c, FUN_007c32ec, FUN_00863fd0, GetDMScriptRoot


/* DWS-native: procedure SetGroupGameObjectsValueByHandle(grhandle: Integer; const key: String;
   const value: String) */

void __stdcall SetGroupGameObjectsValueByHandle(int grhandle,char *key,char *value)

{
  undefined4 uVar1;
  int iVar2;
  int iVar3;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhandle);
  if (iVar2 != 0) {
    iVar3 = FUN_007b1f4c(iVar2);
    iVar3 = iVar3 + -1;
    if (-1 < iVar3) {
      do {
        FUN_007b1d58(iVar2,iVar3);
        uVar1 = FUN_007c32ec();
        FUN_00863fd0(uVar1,key,value);
        iVar3 = iVar3 + -1;
      } while (iVar3 != -1);
    }
  }
  return;
}


// --- SetGroupGameObjectsValueIndByHandle  @00663610  body=80  c=0/6 ---
//   callees: FUN_007060d8, FUN_007b1d58, FUN_007b1f4c, FUN_007c32ec, FUN_0086422c, GetDMScriptRoot


/* DWS-native: procedure SetGroupGameObjectsValueIndByHandle(grhandle: Integer; index: Integer;
   const value: String) */

void __stdcall SetGroupGameObjectsValueIndByHandle(int grhandle,int index,char *value)

{
  undefined4 uVar1;
  int iVar2;
  int iVar3;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhandle);
  if (iVar2 != 0) {
    iVar3 = FUN_007b1f4c(iVar2);
    iVar3 = iVar3 + -1;
    if (-1 < iVar3) {
      do {
        FUN_007b1d58(iVar2,iVar3);
        uVar1 = FUN_007c32ec();
        FUN_0086422c(uVar1,index,value);
        iVar3 = iVar3 + -1;
      } while (iVar3 != -1);
    }
  }
  return;
}


