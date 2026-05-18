// =============================================================== //
// Bucket: _rtl/system
// Functions: 15
// =============================================================== //
//
// Table of contents:
//   _System_Add64                                                @ 004067b8  body=122, c=9/0
//   _System_BeginThread                                          @ 004053b4  body=66, c=1/2
//   _System_FinalizeRecord                                       @ 00404944  body=14, c=729/0
//   _System_FinallyHandler                                       @ 00404544  body=32, c=351/2
//   _System_IsClass                                              @ 0040470c  body=33, c=739/1
//   _System_LStrAddRef                                           @ 004058b0  body=15, c=370/0
//   _System_LStrArrayClr                                         @ 00405424  body=47, c=667/1
//   _System_LStrAsg                                              @ 00405454  body=67, c=1364/3
//   _System_LStrClr                                              @ 00405400  body=35, c=1708/1
//   _System_LStrEqu                                              @ 0040be30  body=35, c=343/1
//   _System_Mul64                                                @ 00406718  body=35, c=12/0
//   _System_PackInt64                                            @ 008484ac  body=34, c=8/0
//   _System_Random                                               @ 00403a28  body=39, c=34/0
//   _System_ThreadWrapper                                        @ 0040537c  body=54, c=0/2
//   _System_UnpackInt64                                          @ 008484d0  body=17, c=5/0
//
// =============================================================== //

// --- _System_Add64  @004067b8  body=122  c=9/0 ---
//   callers: FUN_00406874, FUN_0041eb9c, FUN_007281bc, FUN_0072d2b8, ... +5 more


/* anonymous-named: Delphi RTL 64-bit addition helper. Takes (a_low, a_high), returns 64-bit sum in
   EDX:EAX with carry propagation. */

uint _System_Add64(uint a_lo,uint a_hi)

{
  int iVar1;
  uint uVar2;
  uint uVar3;
  bool bVar4;
  bool bVar5;
  bool bVar6;
  uint in_stack_00000004;
  uint in_stack_00000008;
  
  if ((in_stack_00000008 == 0) && ((a_hi == 0 || (in_stack_00000004 == 0)))) {
    uVar2 = (uint)(CONCAT44(a_hi,a_lo) % (ulonglong)in_stack_00000004);
  }
  else {
    bVar6 = (int)a_hi < 0;
    if (bVar6) {
      bVar4 = a_lo != 0;
      a_lo = -a_lo;
      a_hi = -(uint)bVar4 - a_hi;
    }
    if ((int)in_stack_00000008 < 0) {
      bVar4 = in_stack_00000004 != 0;
      in_stack_00000004 = -in_stack_00000004;
      in_stack_00000008 = -(uint)bVar4 - in_stack_00000008;
    }
    iVar1 = 0x40;
    uVar3 = 0;
    uVar2 = 0;
    do {
      bVar4 = (int)a_lo < 0;
      a_lo = a_lo * 2;
      bVar5 = (int)a_hi < 0;
      a_hi = a_hi << 1 | (uint)bVar4;
      bVar4 = (int)uVar2 < 0;
      uVar2 = uVar2 << 1 | (uint)bVar5;
      uVar3 = uVar3 << 1 | (uint)bVar4;
      if ((in_stack_00000008 <= uVar3) &&
         ((uVar3 != in_stack_00000008 || (in_stack_00000004 <= uVar2)))) {
        bVar4 = uVar2 < in_stack_00000004;
        uVar2 = uVar2 - in_stack_00000004;
        uVar3 = (uVar3 - in_stack_00000008) - (uint)bVar4;
        a_lo = a_lo + 1;
      }
      iVar1 = iVar1 + -1;
    } while (iVar1 != 0);
    if (bVar6) {
      uVar2 = -uVar2;
    }
  }
  return uVar2;
}


// --- _System_BeginThread  @004053b4  body=66  c=1/2 ---
//   callees: CreateThread, FUN_00402e7c
//   callers: _TThread_Create


/* anonymous-named: Delphi RTL System.BeginThread: malloc'ate {user_proc, user_param}, call
   CreateThread with universal _System_ThreadWrapper as entry. Sets DAT_008fd04d = 1 (Delphi
   IsMultiThread flag). Sole caller of the CreateThread WinAPI import in the binary. */

void _System_BeginThread(LPSECURITY_ATTRIBUTES param_1,SIZE_T param_2,undefined4 param_3,
                        LPDWORD param_4,DWORD param_5,undefined4 param_6)

{
  undefined4 *lpParameter;
  
  lpParameter = (undefined4 *)FUN_00402e7c(8);
  *lpParameter = param_3;
  lpParameter[1] = param_6;
  DAT_008fd04d = 1;
  CreateThread(param_1,param_2,_System_ThreadWrapper,lpParameter,param_5,param_4);
  return;
}


// --- _System_FinalizeRecord  @00404944  body=14  c=729/0 ---
//   callers: FUN_00410dd4, FUN_00410e90, FUN_00410f60, FUN_00412844, ... +725 more


/* anonymous-named: Delphi RTL record-finalize helper: calls vtable[-0x1c] = vmtFinalize on the
   object. Used in countless cleanup paths. 700+ callers. */

void _System_FinalizeRecord(undefined *rec)

{
  (**(code **)(*(int *)rec + -0x1c))();
  return;
}


// --- _System_FinallyHandler  @00404544  body=32  c=351/2 ---
//   callees: FUN_004048ec, _System_FinalizeRecord
//   callers: DebugDrawLine, FUN_00412844, FUN_004238b4, FUN_00423be4, ... +347 more


/* anonymous-named: SEH 'finally' wrapper for Delphi try-finally. Calls _System_InitializeRecord and
   FUN_004048ec for unwind. ~330 callers. */

void _System_FinallyHandler(undefined *param_1,char param_2)

{
  char extraout_DL;
  char cVar1;
  undefined4 *in_FS_OFFSET;
  undefined4 in_stack_00000000;
  
  cVar1 = '\0';
  if (param_2 != '\0') {
    param_1 = (undefined *)FUN_004048ec();
    cVar1 = extraout_DL;
  }
  if (cVar1 != '\0') {
    _System_FinalizeRecord(param_1);
    *in_FS_OFFSET = in_stack_00000000;
  }
  return;
}


// --- _System_IsClass  @0040470c  body=33  c=739/1 ---
//   callees: thunk_FUN_004047b0
//   callers: AddGUIListBoxTabProperty, AddNewElementLayer, BaseObjectBehaviourCreate, BaseObjectBehaviourCreateWithKey, ... +735 more


/* anonymous-named: Delphi RTL System.@IsClass: 'Obj is TClass' check. Returns non-zero if Obj's
   vtable matches TClass (or its descendant). Used everywhere â handle validation, dynamic
   dispatch, type guards. ~700 callers. */

bool _System_IsClass(undefined *obj,undefined *classref)

{
  char cVar1;
  
  if (obj != (undefined *)0x0) {
    cVar1 = thunk_FUN_004047b0(*(undefined4 *)obj,classref);
    if (cVar1 != '\0') {
      return true;
    }
  }
  return false;
}


// --- _System_LStrAddRef  @004058b0  body=15  c=370/0 ---
//   callers: ConsoleWrite, ConsoleWriteToFile, ConsoleWriteln, DScriptSetgDbgString0, ... +366 more


/* anonymous-named: Atomic refcount increment for AnsiString (only if refcount >= 0, i.e.
   heap-allocated, not const). ~260 callers. */

void _System_LStrAddRef(int param_1)

{
  if ((param_1 != 0) && (-1 < *(int *)(param_1 + -8))) {
    LOCK();
    *(int *)(param_1 + -8) = *(int *)(param_1 + -8) + 1;
    UNLOCK();
  }
  return;
}


// --- _System_LStrArrayClr  @00405424  body=47  c=667/1 ---
//   callees: FUN_00402eac
//   callers: CopyFileStream, DebugTextWriteByIndex, DecalManagerGetDecalHandleByNameExt, DlcLibraryGetData, ... +663 more


/* anonymous-named: Loop variant of _System_LStrClr â clears an array of AnsiStrings with
   refcount decrement. Takes (array_ptr, count). 600+ callers. */

void _System_LStrArrayClr(char **array_ptr,int count)

{
  int *piVar1;
  char *pcVar2;
  
  do {
    pcVar2 = *array_ptr;
    if (pcVar2 != (char *)0x0) {
      *array_ptr = (char *)0x0;
      if (0 < *(int *)(pcVar2 + -8)) {
        LOCK();
        piVar1 = (int *)(pcVar2 + -8);
        *piVar1 = *piVar1 + -1;
        UNLOCK();
        if (*piVar1 == 0) {
          FUN_00402eac(pcVar2 + -8);
        }
      }
    }
    array_ptr = array_ptr + 1;
    count = count + -1;
  } while (count != 0);
  return;
}


// --- _System_LStrAsg  @00405454  body=67  c=1364/3 ---
//   callees: FUN_00402eac, FUN_00403104, FUN_004054c4
//   callers: AddNewDecalByLibName, AddNewElementContainer, AutoScanAIRegionEvadePortal, CreateAIRegion, ... +1360 more


/* anonymous-named: Delphi RTL System._LStrAsg: assign AnsiString src to *dest with refcount
   management. If src refcount is positive, increment; if negative (const-string), do copy-on-write
   via FUN_004054c4 + FUN_00403104. Decrement old *dest refcount, free if zero. 1364 callers. */

void _System_LStrAsg(char **dest,char *src)

{
  int *piVar1;
  char *pcVar2;
  
  if (src != (char *)0x0) {
    if (*(uint *)(src + -8) < 0x80000000) {
      LOCK();
      *(int *)(src + -8) = *(int *)(src + -8) + 1;
      UNLOCK();
    }
    else {
      pcVar2 = (char *)FUN_004054c4(*(undefined4 *)(src + -4));
      FUN_00403104(src,pcVar2,*(undefined4 *)(src + -4));
      src = pcVar2;
    }
  }
  LOCK();
  pcVar2 = *dest;
  *dest = src;
  UNLOCK();
  if ((pcVar2 != (char *)0x0) && (0 < *(int *)(pcVar2 + -8))) {
    LOCK();
    piVar1 = (int *)(pcVar2 + -8);
    *piVar1 = *piVar1 + -1;
    UNLOCK();
    if (*piVar1 == 0) {
      FUN_00402eac(pcVar2 + -8);
    }
  }
  return;
}


// --- _System_LStrClr  @00405400  body=35  c=1708/1 ---
//   callees: FUN_00402eac
//   callers: BehaviourClassByName, BreakWallByGOHandle, ConsoleClear, ConsoleWrite, ... +1704 more


/* anonymous-named: Delphi RTL System._LStrClr: clear AnsiString pointed to by param_1, decrement
   refcount at (str - 8), free if hit zero. THE MOST CALLED function in the binary (1708 callers).
   Body 35 bytes. Returns param_1 for chaining. */

char * _System_LStrClr(char **destPtr)

{
  int *piVar1;
  char *pcVar2;
  
  pcVar2 = *destPtr;
  if (pcVar2 != (char *)0x0) {
    *destPtr = (char *)0x0;
    if (0 < *(int *)(pcVar2 + -8)) {
      LOCK();
      piVar1 = (int *)(pcVar2 + -8);
      *piVar1 = *piVar1 + -1;
      UNLOCK();
      if (*piVar1 == 0) {
        FUN_00402eac(pcVar2 + -8);
      }
    }
  }
  return (char *)destPtr;
}


// --- _System_LStrEqu  @0040be30  body=35  c=343/1 ---
//   callees: FUN_0040bddc
//   callers: BehaviourClassByName, DebugDrawClean, DebugTextClean, DebugTextIndexByID, ... +339 more


/* anonymous-named: AnsiString equality check. Returns 1 if equal, 0 otherwise. Compares
   length-prefix at (-4) first, then byte-compare via FUN_0040bddc. ~280 callers. */

bool _System_LStrEqu(char *a,char *b)

{
  int iVar1;
  
  if (a != b) {
    if (a == (char *)0x0) {
      return false;
    }
    if ((b == (char *)0x0) || (*(int *)(a + -4) != *(int *)(b + -4))) {
      return false;
    }
    iVar1 = FUN_0040bddc();
    if (iVar1 != 0) {
      return false;
    }
  }
  return true;
}


// --- _System_Mul64  @00406718  body=35  c=12/0 ---
//   callers: FUN_00406950, FUN_0041eb9c, FUN_004d1898, FUN_004d224c, ... +8 more


/* anonymous-named: Delphi RTL 64-bit multiplication helper (System unit). Takes (mul_low, mul_high,
   ?, a_low, a_high), returns 64-bit product in EDX:EAX. */

int _System_Mul64(int mul_lo,int mul_hi,int _unused_ecx,int a_lo,int a_hi)

{
  return mul_lo * a_lo;
}


// --- _System_PackInt64  @008484ac  body=34  c=8/0 ---
//   callers: DecalSetManagerBuildConnections64, GenerateMapNeeded, GenerateMapNeededExt, GenerateMapNeededExtBorder, SetGlobalMapGeneratorRandomKey, SetMapGeneratorRandomKey, SetMapNeeded, SetRandomExtKey64


/* anonymous-named: Delphi RTL helper for packing two 32-bit halves into an Int64 in EDX:EAX (low +
   high -> Int64). */

int _System_PackInt64(int lo,int hi)

{
  return hi;
}


// --- _System_Random  @00403a28  body=39  c=34/0 ---
//   callers: FUN_0050b918, FUN_00580c40, FUN_00581080, FUN_00582914, ... +30 more


/* anonymous-named: Delphi RTL System._Random â the 32-bit LCG that mutates the global RandSeed
   (DAT_009048d4/d8) and returns a Float in [0, 1). Wrapped by DWS-native `Random`. */

undefined4 _System_Random(void)

{
  undefined4 in_EAX;
  
  DAT_008f2008 = DAT_008f2008 * 0x8088405 + 1;
  return in_EAX;
}


// --- _System_ThreadWrapper  @0040537c  body=54  c=0/2 ---
//   callees: FUN_00402eac, FUN_004044a4


/* anonymous-named: Delphi RTL universal CreateThread entry point. Reads {user_proc, user_param}
   from the heap struct allocated by _System_BeginThread, invokes user_proc(user_param). For TThread
   descendants, user_proc is _TThread_ThreadProc and user_param is the TThread instance. */

void _System_ThreadWrapper(void)

{
  undefined4 uVar1;
  code *pcVar2;
  undefined4 *in_FS_OFFSET;
  undefined4 *in_stack_00000004;
  undefined4 uStack_10;
  undefined1 *puStack_c;
  undefined1 *puStack_8;
  
  puStack_8 = (undefined1 *)0x405384;
  FUN_004044a4();
  puStack_c = &LAB_00404eb8;
  uStack_10 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_10;
  uVar1 = in_stack_00000004[1];
  pcVar2 = (code *)*in_stack_00000004;
  puStack_8 = &stack0xfffffffc;
  FUN_00402eac();
  (*pcVar2)(uVar1);
  *in_FS_OFFSET = uStack_10;
  return;
}


// --- _System_UnpackInt64  @008484d0  body=17  c=5/0 ---
//   callers: GenerateMapRandKey, GetGlobalMapGeneratorRandomKey, GetMapGeneratorRandomKey, GetMapNeeded, GetRandomExtKey64


/* anonymous-named: Delphi RTL helper for unpacking an Int64 in EDX:EAX into two 32-bit halves
   stored via var-pointer arguments. */

void _System_UnpackInt64(int *out_lo,int *out_hi,int _unused_ecx,int in_lo,int in_hi)

{
  *out_lo = in_hi;
  *out_hi = in_lo;
  return;
}


