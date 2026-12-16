// =============================================================== //
// Bucket: _rtl/system
// Functions: 28
// =============================================================== //
//
// Table of contents:
//   _System_Add64                                                @ 004067b8  body=122, c=9/0
//   _System_AllocMem                                             @ 00402e7c  body=45, c=91/2
//   _System_AssertNotNull                                        @ 00404d54  body=39, c=185/1
//   _System_BeginThread                                          @ 004053b4  body=66, c=1/2
//   _System_FillMem                                              @ 004039ec  body=31, c=94/0
//   _System_FinalizeRecord                                       @ 00404944  body=14, c=729/0
//   _System_FinallyHandler                                       @ 00404544  body=32, c=351/2
//   _System_FreeMem                                              @ 00402eac  body=32, c=92/2
//   _System_IntfCopy                                             @ 00405498  body=41, c=173/1
//   _System_IsClass                                              @ 0040470c  body=33, c=739/1
//   _System_LStrAddRef                                           @ 004058b0  body=15, c=370/0
//   _System_LStrAlloc                                            @ 004054c4  body=43, c=7/1
//   _System_LStrArrayClr                                         @ 00405424  body=47, c=667/1
//   _System_LStrAsg                                              @ 00405454  body=67, c=1364/3
//   _System_LStrClr                                              @ 00405400  body=35, c=1708/1
//   _System_LStrCmpI                                             @ 0040bddc  body=83, c=10/0
//   _System_LStrConcat                                           @ 0040570c  body=48, c=121/2
//   _System_LStrEqu                                              @ 0040be30  body=35, c=343/1
//   _System_LStrLen                                              @ 004056c0  body=8, c=382/0
//   _System_LStrSubStr                                           @ 00405920  body=63, c=101/2
//   _System_MoveMem                                              @ 00403104  body=64, c=98/0
//   _System_Mul64                                                @ 00406718  body=35, c=12/0
//   _System_PackInt64                                            @ 008484ac  body=34, c=8/0
//   _System_Random                                               @ 00403a28  body=39, c=34/0
//   _System_RoundFloatToInt                                      @ 004a6a5c  body=16, c=159/0
//   _System_ThreadWrapper                                        @ 0040537c  body=54, c=0/2
//   _System_UnpackInt64                                          @ 008484d0  body=17, c=5/0
//   _System_WStrClr                                              @ 00405b48  body=21, c=130/1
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


// --- _System_AllocMem  @00402e7c  body=45  c=91/2 ---
//   callees: FUN_00402528, FUN_00403064
//   callers: FUN_0040450c, FUN_00406698, FUN_00406ba4, FUN_00406d7c, ... +87 more


/* anonymous-named: Delphi RTL System.GetMem allocator: calls PTR_FUN_008f2044 (FastMM allocator
   hook); raises OutOfMemory via FUN_00403064(1) on NULL. Confirmed: DWS GetMem wraps this. 91+
   callers. */

int _System_AllocMem(int param_1,undefined4 param_2,undefined4 param_3)

{
  int iVar1;
  
  if (param_1 < 1) {
    iVar1 = 0;
  }
  else {
    iVar1 = (*(code *)PTR_FUN_008f2044)(param_1,param_2,param_3,param_3);
    if (iVar1 == 0) {
      FUN_00403064(1);
    }
  }
  return iVar1;
}


// --- _System_AssertNotNull  @00404d54  body=39  c=185/1 ---
//   callees: FUN_00405350
//   callers: FUN_0040bc1c, FUN_0040bc34, FUN_00410db4, FUN_00411154, ... +181 more


/* anonymous-named: Delphi RTL: if param == 0, raises exception 0xd8 (object reference is nil); else
   dispatches via DAT_008fd014. 185+ callers. */

void _System_AssertNotNull(int param_1)

{
  if (param_1 == 0) {
    FUN_00405350(0xd8);
  }
                    /* WARNING: Could not recover jumptable at 0x00404d75. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  (*DAT_008fd014)();
  return;
}


// --- _System_BeginThread  @004053b4  body=66  c=1/2 ---
//   callees: CreateThread, _System_AllocMem
//   callers: _TThread_Create


/* anonymous-named: Delphi RTL System.BeginThread: malloc'ate {user_proc, user_param}, call
   CreateThread with universal _System_ThreadWrapper as entry. Sets DAT_008fd04d = 1 (Delphi
   IsMultiThread flag). Sole caller of the CreateThread WinAPI import in the binary. */

void _System_BeginThread(LPSECURITY_ATTRIBUTES param_1,SIZE_T param_2,undefined4 param_3,
                        LPDWORD param_4,DWORD param_5,undefined4 param_6)

{
  undefined4 *lpParameter;
  
  lpParameter = (undefined4 *)_System_AllocMem(8);
  *lpParameter = param_3;
  lpParameter[1] = param_6;
  DAT_008fd04d = 1;
  CreateThread(param_1,param_2,_System_ThreadWrapper,lpParameter,param_5,param_4);
  return;
}


// --- _System_FillMem  @004039ec  body=31  c=94/0 ---
//   callers: FUN_00403780, FUN_00405ab0, FUN_00406ba4, FUN_00406d7c, ... +90 more


/* anonymous-named: Delphi RTL System.FillChar: writes byte param_3 to param_2 bytes starting at
   param_1. Uses 4-byte dword writes then byte-tail. Confirmed: DWS FillMem wraps this. 94+ callers.
    */

void _System_FillMem(undefined4 *param_1,uint param_2,undefined1 param_3)

{
  int iVar1;
  
  iVar1 = (int)param_2 >> 2;
  if (-1 < iVar1) {
    for (; iVar1 != 0; iVar1 = iVar1 + -1) {
      *param_1 = CONCAT22(CONCAT11(param_3,param_3),CONCAT11(param_3,param_3));
      param_1 = param_1 + 1;
    }
    for (param_2 = param_2 & 3; param_2 != 0; param_2 = param_2 - 1) {
      *(undefined1 *)param_1 = param_3;
      param_1 = (undefined4 *)((int)param_1 + 1);
    }
  }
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
//   callees: _System_FinalizeRecord, _TObject_AfterConstructionFrame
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
    param_1 = (undefined *)_TObject_AfterConstructionFrame();
    cVar1 = extraout_DL;
  }
  if (cVar1 != '\0') {
    _System_FinalizeRecord(param_1);
    *in_FS_OFFSET = in_stack_00000000;
  }
  return;
}


// --- _System_FreeMem  @00402eac  body=32  c=92/2 ---
//   callees: FUN_004026d4, FUN_00403064
//   callers: FUN_00404528, FUN_004058cc, FUN_004066ac, FUN_00406e7c, ... +88 more


/* anonymous-named: Delphi RTL System.FreeMem: calls PTR_FUN_008f2048 (FastMM free hook); raises
   InvalidPointer via FUN_00403064(2) on non-zero result. Confirmed: DWS FreeMem wraps this. 92+
   callers. */

int _System_FreeMem(int param_1)

{
  int iVar1;
  
  if (param_1 == 0) {
    iVar1 = 0;
  }
  else {
    iVar1 = (*(code *)PTR_FUN_008f2048)();
    if (iVar1 != 0) {
      FUN_00403064(2);
    }
  }
  return iVar1;
}


// --- _System_IntfCopy  @00405498  body=41  c=173/1 ---
//   callees: _System_FreeMem
//   callers: CreateSnapShotExt, DeleteCameraInfo, FUN_0040f1c4, FUN_0040f330, ... +169 more


/* anonymous-named: Delphi RTL interface-assignment with refcount: LOCK-prefixed atomic refcount inc
   on src, atomic swap into dest, LOCK-dec + Free old dest if zero. 173+ callers â every
   interface field assignment. */

void _System_IntfCopy(int *param_1,int param_2)

{
  int *piVar1;
  int iVar2;
  
  if ((param_2 != 0) && (-1 < *(int *)(param_2 + -8))) {
    LOCK();
    *(int *)(param_2 + -8) = *(int *)(param_2 + -8) + 1;
    UNLOCK();
  }
  LOCK();
  iVar2 = *param_1;
  *param_1 = param_2;
  UNLOCK();
  if ((iVar2 != 0) && (0 < *(int *)(iVar2 + -8))) {
    LOCK();
    piVar1 = (int *)(iVar2 + -8);
    *piVar1 = *piVar1 + -1;
    UNLOCK();
    if (*piVar1 == 0) {
      _System_FreeMem(iVar2 + -8);
    }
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


// --- _System_LStrAlloc  @004054c4  body=43  c=7/1 ---
//   callees: _System_AllocMem
//   callers: FUN_004054f0, FUN_0040572e, FUN_00405780, FUN_004058cc, FUN_00405a4c, FUN_00405ab0, _System_LStrAsg


/* anonymous-named: Delphi RTL internal AnsiString allocator: allocates header+data, sets
   refcount=1, length=param_1, writes terminating NUL, returns ptr past the 8-byte header (where the
   AnsiString user-visible data starts). */

undefined4 * _System_LStrAlloc(int param_1)

{
  undefined4 *puVar1;
  
  if (0 < param_1) {
    puVar1 = (undefined4 *)_System_AllocMem();
    *(undefined2 *)(((param_1 + 10U & 0xfffffffe) - 2) + (int)puVar1) = 0;
    puVar1[1] = param_1;
    *puVar1 = 1;
    return puVar1 + 2;
  }
  return (undefined4 *)0x0;
}


// --- _System_LStrArrayClr  @00405424  body=47  c=667/1 ---
//   callees: _System_FreeMem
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
          _System_FreeMem(pcVar2 + -8);
        }
      }
    }
    array_ptr = array_ptr + 1;
    count = count + -1;
  } while (count != 0);
  return;
}


// --- _System_LStrAsg  @00405454  body=67  c=1364/3 ---
//   callees: _System_FreeMem, _System_LStrAlloc, _System_MoveMem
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
      pcVar2 = (char *)_System_LStrAlloc(*(undefined4 *)(src + -4));
      _System_MoveMem(src,pcVar2,*(undefined4 *)(src + -4));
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
      _System_FreeMem(pcVar2 + -8);
    }
  }
  return;
}


// --- _System_LStrClr  @00405400  body=35  c=1708/1 ---
//   callees: _System_FreeMem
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
        _System_FreeMem(pcVar2 + -8);
      }
    }
  }
  return (char *)destPtr;
}


// --- _System_LStrCmpI  @0040bddc  body=83  c=10/0 ---
//   callers: FUN_00473838, FUN_004cbc90, FUN_00514d0c, FUN_005405f4, ... +6 more


/* anonymous-named: Case-INSENSITIVE AnsiString compare: iterates min(len1,len2) bytes case-folding
   ASCII a-z to A-Z (subtract 0x20). Returns 0 if equal, non-zero diff if not. Used internally by
   _System_LStrEqu and a few domain callers (e.g., resource name lookup). */

int _System_LStrCmpI(char *param_1,char *param_2)

{
  char *pcVar1;
  char *pcVar2;
  uint uVar3;
  uint uVar4;
  uint uVar5;
  byte bVar6;
  byte bVar7;
  bool bVar8;
  
  uVar3 = 0;
  if (param_1 != (char *)0x0) {
    uVar3 = *(uint *)(param_1 + -4);
  }
  uVar5 = 0;
  if (param_2 != (char *)0x0) {
    uVar5 = *(uint *)(param_2 + -4);
  }
  uVar4 = uVar3;
  if (uVar5 < uVar3) {
    uVar4 = uVar5;
  }
  bVar8 = true;
LAB_0040bdfb:
  do {
    if (uVar4 != 0) {
      uVar4 = uVar4 - 1;
      pcVar2 = param_2 + 1;
      pcVar1 = param_1 + 1;
      bVar8 = *param_1 == *param_2;
      param_1 = pcVar1;
      param_2 = pcVar2;
      if (bVar8) goto LAB_0040bdfb;
    }
    if (bVar8) goto LAB_0040be29;
    bVar6 = param_1[-1];
    if ((0x60 < bVar6) && (bVar6 < 0x7b)) {
      bVar6 = bVar6 - 0x20;
    }
    bVar7 = param_2[-1];
    if ((0x60 < bVar7) && (bVar7 < 0x7b)) {
      bVar7 = bVar7 - 0x20;
    }
    bVar8 = bVar6 == bVar7;
    if (!bVar8) {
      uVar3 = (uint)bVar6;
      uVar5 = (uint)bVar7;
LAB_0040be29:
      return uVar3 - uVar5;
    }
  } while( true );
}


// --- _System_LStrConcat  @0040570c  body=48  c=121/2 ---
//   callees: FUN_004056c8, _System_LStrAsg
//   callers: CreateSnapShot, CreateSnapShotExt, FUN_004201e8, FUN_0042ced0, ... +117 more


/* anonymous-named: Delphi RTL AnsiString concatenation with refcount management. Handles
   alias-aware merge of param_2 + param_3 into *param_1 (4 cases: src1=nil, src2=nil, src1==dst,
   src2==dst, all-distinct). 121+ callers. */

void _System_LStrConcat(char **param_1,char *param_2,char *param_3)

{
  int *piVar1;
  char *pcVar2;
  
  if (param_2 == (char *)0x0) {
    _System_LStrAsg(param_1,param_3);
    return;
  }
  if (param_3 == (char *)0x0) {
    if (param_2 != (char *)0x0) {
      if (*(uint *)(param_2 + -8) < 0x80000000) {
        LOCK();
        *(int *)(param_2 + -8) = *(int *)(param_2 + -8) + 1;
        UNLOCK();
      }
      else {
        pcVar2 = (char *)_System_LStrAlloc(*(undefined4 *)(param_2 + -4));
        _System_MoveMem(param_2,pcVar2,*(undefined4 *)(param_2 + -4));
        param_2 = pcVar2;
      }
    }
    LOCK();
    pcVar2 = *param_1;
    *param_1 = param_2;
    UNLOCK();
    if ((pcVar2 != (char *)0x0) && (0 < *(int *)(pcVar2 + -8))) {
      LOCK();
      piVar1 = (int *)(pcVar2 + -8);
      *piVar1 = *piVar1 + -1;
      UNLOCK();
      if (*piVar1 == 0) {
        _System_FreeMem(pcVar2 + -8);
      }
    }
    return;
  }
  if (param_2 == *param_1) {
    FUN_004056c8(param_1,param_3);
    return;
  }
  if (param_3 != *param_1) {
    _System_LStrAsg(param_1,param_2);
    FUN_004056c8(param_1,param_3);
    return;
  }
  pcVar2 = (char *)_System_LStrAlloc(*(int *)(param_2 + -4) + *(int *)(param_3 + -4));
  _System_MoveMem(param_2,pcVar2,*(undefined4 *)(param_2 + -4));
  _System_MoveMem(param_3,pcVar2 + *(int *)(param_2 + -4),*(undefined4 *)(param_3 + -4));
  if (pcVar2 != (char *)0x0) {
    *(int *)(pcVar2 + -8) = *(int *)(pcVar2 + -8) + -1;
  }
  _System_LStrAsg(param_1,pcVar2);
  return;
}


// --- _System_LStrEqu  @0040be30  body=35  c=343/1 ---
//   callees: _System_LStrCmpI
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
    iVar1 = _System_LStrCmpI();
    if (iVar1 != 0) {
      return false;
    }
  }
  return true;
}


// --- _System_LStrLen  @004056c0  body=8  c=382/0 ---
//   callers: ExtractFileName, FUN_00403780, FUN_004066ec, FUN_00407940, ... +378 more


/* anonymous-named: Delphi RTL System.Length(AnsiString): returns *(s-4), 0 if nil. 382+ callers. */

undefined4 _System_LStrLen(int param_1)

{
  undefined4 uVar1;
  
  uVar1 = 0;
  if (param_1 != 0) {
    uVar1 = *(undefined4 *)(param_1 + -4);
  }
  return uVar1;
}


// --- _System_LStrSubStr  @00405920  body=63  c=101/2 ---
//   callees: FUN_004054f0, _System_LStrClr
//   callers: FUN_0040c138, FUN_0040c1d8, FUN_0040c20c, FUN_0040d0a4, ... +97 more


/* anonymous-named: Delphi RTL AnsiString System.Copy(s, start, len). Boundary-checked substring
   copy with refcount. 101+ callers (DWS SubStr delegates here). */

void _System_LStrSubStr(int param_1,int param_2,int param_3,char **param_4)

{
  int iVar1;
  int iVar2;
  
  if ((param_1 != 0) && (iVar1 = *(int *)(param_1 + -4), iVar1 != 0)) {
    iVar2 = param_2 + -1;
    if (param_2 < 1) {
      iVar2 = 0;
    }
    else if (iVar1 <= iVar2) goto LAB_00405952;
    if (-1 < param_3) {
      if (iVar1 - iVar2 < param_3) {
        param_3 = iVar1 - iVar2;
      }
      FUN_004054f0(param_4,iVar2 + param_1,param_3);
      return;
    }
  }
LAB_00405952:
  _System_LStrClr(param_4);
  return;
}


// --- _System_MoveMem  @00403104  body=64  c=98/0 ---
//   callers: FUN_00402ab0, FUN_00403780, FUN_004038d0, FUN_004038dc, ... +94 more


/* anonymous-named: Delphi RTL System.Move (memcpy with direction detection): copies param_3 bytes
   from param_1 to param_2. Handles overlapping src/dst by iterating backward when needed.
   Confirmed: DWS MoveMem wraps this. */

void _System_MoveMem(undefined4 *param_1,undefined4 *param_2,uint param_3)

{
  int iVar1;
  undefined1 *puVar2;
  undefined1 *puVar3;
  
  iVar1 = (int)param_3 >> 2;
  if (param_1 < param_2) {
    param_1 = (undefined4 *)((param_3 - 4) + (int)param_1);
    param_2 = (undefined4 *)((param_3 - 4) + (int)param_2);
    if (-1 < iVar1) {
      for (; iVar1 != 0; iVar1 = iVar1 + -1) {
        *param_2 = *param_1;
        param_1 = param_1 + -1;
        param_2 = param_2 + -1;
      }
      puVar2 = (undefined1 *)((int)param_1 + 3);
      puVar3 = (undefined1 *)((int)param_2 + 3);
      for (param_3 = param_3 & 3; param_3 != 0; param_3 = param_3 - 1) {
        *puVar3 = *puVar2;
        puVar2 = puVar2 + -1;
        puVar3 = puVar3 + -1;
      }
    }
  }
  else if ((param_2 != param_1) && (-1 < iVar1)) {
    for (; iVar1 != 0; iVar1 = iVar1 + -1) {
      *param_2 = *param_1;
      param_1 = param_1 + 1;
      param_2 = param_2 + 1;
    }
    for (param_3 = param_3 & 3; param_3 != 0; param_3 = param_3 - 1) {
      *(undefined1 *)param_2 = *(undefined1 *)param_1;
      param_1 = (undefined4 *)((int)param_1 + 1);
      param_2 = (undefined4 *)((int)param_2 + 1);
    }
    return;
  }
  return;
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


// --- _System_RoundFloatToInt  @004a6a5c  body=16  c=159/0 ---
//   callers: EditorMousePress, FUN_004a6410, FUN_004a6ad4, FUN_004a862c, ... +155 more


/* anonymous-named: Returns (int)ROUND(float) â Delphi RTL ROUND intrinsic (banker's). 159+
   callers. */

int _System_RoundFloatToInt(void)

{
  float in_stack_00000004;
  
  return (int)ROUND(in_stack_00000004);
}


// --- _System_ThreadWrapper  @0040537c  body=54  c=0/2 ---
//   callees: FUN_004044a4, _System_FreeMem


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
  _System_FreeMem();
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


// --- _System_WStrClr  @00405b48  body=21  c=130/1 ---
//   callees: SysFreeString
//   callers: FUN_00405bb0, FUN_00406270, FUN_004079ec, FUN_00407a90, ... +126 more


/* anonymous-named: Delphi RTL WideString clear: if *param != NULL, SysFreeString it and set *param
   = NULL. WideString refcount management via COM BSTR. 130+ callers. */

undefined4 * _System_WStrClr(undefined4 *param_1)

{
  BSTR bstrString;
  
  bstrString = (BSTR)*param_1;
  if (bstrString != (BSTR)0x0) {
    *param_1 = 0;
    SysFreeString(bstrString);
  }
  return param_1;
}


