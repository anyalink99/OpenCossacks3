unit GB00409D48_W8A;
{@KEY 00409D48} {@SYM FastFreeMem} {@NOTE BASM: FastMM4 FastFreeMem, hand-written (register-to-register 89 encodings, lock cmpxchg, explicit nop alignment, conditional tail jump into FreeLargeBlock, no frame)}
interface
type
  TMoveProc = procedure(const Source; var Dest; Count: Integer);
  PSmallBlockPoolHeader = ^TSmallBlockPoolHeader;
  {Small block type (32 bytes)}
  PSmallBlockType = ^TSmallBlockType;
  TSmallBlockType = packed record
    BlockTypeLocked: Boolean;
    AllowedGroupsForBlockPoolBitmap: Byte;
    BlockSize: Word;
    MinimumBlockPoolSize: Word;
    OptimalBlockPoolSize: Word;
    NextPartiallyFreePool: PSmallBlockPoolHeader;
    PreviousPartiallyFreePool: PSmallBlockPoolHeader;
    NextSequentialFeedBlockAddress: Pointer;
    MaxSequentialFeedBlockAddress: Pointer;
    CurrentSequentialFeedPool: PSmallBlockPoolHeader;
    UpsizeMoveProcedure: TMoveProc;
  end;
  {Small block pool header (the members FastFreeMem uses); the partially-free links lie at the same offsets as in
   TSmallBlockType}
  TSmallBlockPoolHeader = packed record
    BlockType: PSmallBlockType;
    Reserved1: Cardinal;
    NextPartiallyFreePool: PSmallBlockPoolHeader;
    PreviousPartiallyFreePool: PSmallBlockPoolHeader;
    FirstFreeBlock: Pointer;
    BlocksInUse: Cardinal;
  end;
  PMediumBlockPoolHeader = ^TMediumBlockPoolHeader;
  TMediumBlockPoolHeader = packed record
    PreviousMediumBlockPoolHeader: PMediumBlockPoolHeader;
    NextMediumBlockPoolHeader: PMediumBlockPoolHeader;
    Reserved1: Cardinal;
    FirstMediumBlockSizeAndFlags: Cardinal;
  end;
var
  {System.IsMultiThread}
  dep_008FD04D: Boolean;
  {FastMM4 MediumBlocksLocked: 1 while a thread owns the medium block pools}
  dep_008FD7E0: Boolean;
  {FastMM4 LastSequentiallyFedMediumBlock}
  dep_008FD7E4: Pointer;
  {FastMM4 MediumSequentialFeedBytesLeft}
  dep_008FD7E8: Cardinal;
procedure dep_0040842C(dwMilliseconds: Cardinal); stdcall; {kernel32.Sleep}
function dep_00408444(lpAddress: Pointer; dwSize, dwFreeType: Cardinal): LongBool; stdcall; {kernel32.VirtualFree}
procedure dep_004095F4; {LockMediumBlocks}
procedure dep_0040962C(APMediumFreeBlock: Pointer); {RemoveMediumFreeBlock}
procedure dep_0040966C(APMediumFreeBlock: Pointer; AMediumBlockSize: Cardinal); {InsertMediumBlockIntoBin}
procedure dep_004096CC; {BinMediumSequentialFeedRemainder}
function dep_00409854(APointer: Pointer): Integer; {FreeLargeBlock}
function FastFreeMem(APointer: Pointer): Integer;
implementation
const
  IsFreeBlockFlag = 1;
  IsMediumBlockFlag = 2;
  IsLargeBlockFlag = 4;
  PreviousMediumBlockIsFreeFlag = 8;
  DropMediumAndLargeFlagsMask = -16;
  BlockHeaderSize = 4;
  MediumBlockPoolSize = 20 * 64 * 1024 - 16;
  MediumBlockPoolHeaderSize = 16;
  MinimumMediumBlockSize = 11 * 256 + 48;
  InitialSleepTime = 0;
  AdditionalSleepTime = 1;
  MEM_RELEASE = $8000;
procedure dep_0040842C(dwMilliseconds: Cardinal); begin end;
function dep_00408444(lpAddress: Pointer; dwSize, dwFreeType: Cardinal): LongBool; begin Result := False; end;
procedure dep_004095F4; begin end;
procedure dep_0040962C(APMediumFreeBlock: Pointer); begin end;
procedure dep_0040966C(APMediumFreeBlock: Pointer; AMediumBlockSize: Cardinal); begin end;
procedure dep_004096CC; begin end;
function dep_00409854(APointer: Pointer): Integer; begin Result := 0; end;
function FastFreeMem(APointer: Pointer): Integer;
asm
  {Get the block header in edx}
  mov edx, [eax - 4]
  {Is it a small block in use?}
  test dl, IsFreeBlockFlag + IsMediumBlockFlag + IsLargeBlockFlag
  {Save the pointer in ecx}
  mov ecx, eax
  {Save ebx}
  push ebx
  {Get the IsMultiThread variable in bl}
  mov bl, dep_008FD04D
  {Is it a small block that is in use?}
  jnz @NotSmallBlockInUse
  {Do we need to lock the block type?}
  test bl, bl
  {Get the small block type in ebx}
  mov ebx, TSmallBlockPoolHeader[edx].BlockType
  {Do we need to lock the block type?}
  jnz @LockBlockTypeLoop
@GotLockOnSmallBlockType:
  {Current state: edx = @SmallBlockPoolHeader, ecx = APointer, ebx = @SmallBlockType. Decrement the number of blocks in use}
  sub TSmallBlockPoolHeader[edx].BlocksInUse, 1
  {Get the old first free block}
  mov eax, TSmallBlockPoolHeader[edx].FirstFreeBlock
  {Is the pool now empty?}
  jz @PoolIsNowEmpty
  {Was the pool full?}
  test eax, eax
  {Store this as the new first free block}
  mov TSmallBlockPoolHeader[edx].FirstFreeBlock, ecx
  {Store the previous first free block as the block header}
  lea eax, [eax + IsFreeBlockFlag]
  mov [ecx - 4], eax
  {Insert the pool back into the linked list if it was full}
  jz @SmallPoolWasFull
  {All ok}
  xor eax, eax
  {Unlock the block type}
  mov TSmallBlockType[ebx].BlockTypeLocked, al
  {Restore registers}
  pop ebx
  {Done}
  ret
  {Align branch target}
  nop
@SmallPoolWasFull:
  {Insert this as the first partially free pool for the block size}
  mov ecx, TSmallBlockType[ebx].NextPartiallyFreePool
  mov TSmallBlockPoolHeader[edx].PreviousPartiallyFreePool, ebx
  mov TSmallBlockPoolHeader[edx].NextPartiallyFreePool, ecx
  mov TSmallBlockPoolHeader[ecx].PreviousPartiallyFreePool, edx
  mov TSmallBlockType[ebx].NextPartiallyFreePool, edx
  {Unlock the block type}
  mov TSmallBlockType[ebx].BlockTypeLocked, False
  {All ok}
  xor eax, eax
  {Restore registers}
  pop ebx
  {Done}
  ret
  {Align branch target}
  nop
  nop
@PoolIsNowEmpty:
  {Was this pool actually in the linked list of pools with space? If not, it can only be the sequential feed pool (it is the only pool that may contain only one block, i.e. other blocks have not been split off yet)}
  test eax, eax
  jz @IsSequentialFeedPool
  {Pool is now empty: Remove it from the linked list and free it}
  mov eax, TSmallBlockPoolHeader[edx].PreviousPartiallyFreePool
  mov ecx, TSmallBlockPoolHeader[edx].NextPartiallyFreePool
  {Remove this manager}
  mov TSmallBlockPoolHeader[eax].NextPartiallyFreePool, ecx
  mov TSmallBlockPoolHeader[ecx].PreviousPartiallyFreePool, eax
  {Zero out eax}
  xor eax, eax
  {Is this the sequential feed pool? If so, stop sequential feeding}
  cmp TSmallBlockType[ebx].CurrentSequentialFeedPool, edx
  jne @NotSequentialFeedPool
@IsSequentialFeedPool:
  mov TSmallBlockType[ebx].MaxSequentialFeedBlockAddress, eax
@NotSequentialFeedPool:
  {Unlock the block type}
  mov TSmallBlockType[ebx].BlockTypeLocked, al
  {Release this pool}
  mov eax, edx
  mov edx, [edx - 4]
  mov bl, dep_008FD04D
  jmp @FreeMediumBlock
  {Align branch target}
  nop
  nop
  nop
@LockBlockTypeLoop:
  mov eax, $100
  {Attempt to grab the block type}
  lock cmpxchg TSmallBlockType([ebx]).BlockTypeLocked, ah
  je @GotLockOnSmallBlockType
  {Couldn't grab the block type - sleep and try again}
  push ecx
  push edx
  push InitialSleepTime
  call dep_0040842C
  pop edx
  pop ecx
  {Try again}
  mov eax, $100
  {Attempt to grab the block type}
  lock cmpxchg TSmallBlockType([ebx]).BlockTypeLocked, ah
  je @GotLockOnSmallBlockType
  {Couldn't grab the block type - sleep and try again}
  push ecx
  push edx
  push AdditionalSleepTime
  call dep_0040842C
  pop edx
  pop ecx
  {Try again}
  jmp @LockBlockTypeLoop
  {Align branch target}
  nop
  nop
@NotSmallBlockInUse:
  {Not a small block in use: is it a medium or large block?}
  test dl, IsFreeBlockFlag + IsLargeBlockFlag
  jnz @NotASmallOrMediumBlock
@FreeMediumBlock:
  {Drop the flags}
  and edx, DropMediumAndLargeFlagsMask
  {Free the medium block pointed to by eax, header in edx, bl = IsMultiThread. Do we need to lock the medium blocks?}
  test bl, bl
  {Block size in ebx}
  mov ebx, edx
  {Save registers}
  push esi
  {Pointer in esi}
  mov esi, eax
  {Do we need to lock the medium blocks?}
  jz @MediumBlocksLocked
  call dep_004095F4
@MediumBlocksLocked:
  {Can we combine this block with the next free block?}
  test dword ptr [esi + ebx - 4], IsFreeBlockFlag
  {Get the next block size and flags in ecx}
  mov ecx, [esi + ebx - 4]
  jnz @NextBlockIsFree
  {Set the "PreviousIsFree" flag in the next block}
  or ecx, PreviousMediumBlockIsFreeFlag
  mov [esi + ebx - 4], ecx
@NextBlockChecked:
  {Can we combine this block with the previous free block? We need to re-read the flags since it could have changed before we could lock the medium blocks.}
  test byte ptr [esi - 4], PreviousMediumBlockIsFreeFlag
  jnz @PreviousBlockIsFree
@PreviousBlockChecked:
  {Is the entire medium block pool free, and there are other free blocks that can fit the largest possible medium block? -> free it}
  cmp ebx, (MediumBlockPoolSize - MediumBlockPoolHeaderSize)
  je @EntireMediumPoolFree
@BinFreeMediumBlock:
  {Store the size of the block as well as the flags}
  lea eax, [ebx + IsMediumBlockFlag + IsFreeBlockFlag]
  mov [esi - 4], eax
  {Store the trailing size marker}
  mov [esi + ebx - 8], ebx
  {Insert this block back into the bins: Size check not required here, since medium blocks that are in use are not allowed to be shrunk smaller than MinimumMediumBlockSize}
  mov eax, esi
  mov edx, ebx
  {Insert into bin}
  call dep_0040966C
  {Unlock medium blocks}
  mov dep_008FD7E0, False
  {All OK}
  xor eax, eax
  {Restore registers}
  pop esi
  pop ebx
  {Return}
  ret
@NextBlockIsFree:
  {Get the next block address in eax}
  lea eax, [esi + ebx]
  {Quickly get the next block size}
  and ecx, DropMediumAndLargeFlagsMask
  {Add it to the size of this block}
  add ebx, ecx
  {Is the next block a bin? If so, remove it from the bin}
  cmp ecx, MinimumMediumBlockSize
  jb @NextBlockChecked
  call dep_0040962C
  jmp @NextBlockChecked
  {Align branch target}
  nop
@PreviousBlockIsFree:
  {Get the size of the free block just before this one}
  mov ecx, [esi - 8]
  {Include the previous block}
  sub esi, ecx
  {Set the new block size}
  add ebx, ecx
  {Remove the previous block from the linked list}
  cmp ecx, MinimumMediumBlockSize
  jb @PreviousBlockChecked
  mov eax, esi
  call dep_0040962C
  jmp @PreviousBlockChecked
@EntireMediumPoolFree:
  {Should we make this the new sequential feed medium block pool? If the current sequential feed pool is not entirely free, we make this the new sequential feed pool.}
  cmp dep_008FD7E8, MediumBlockPoolSize - MediumBlockPoolHeaderSize
  jne @MakeEmptyMediumPoolSequentialFeed
  {Point esi to the medium block pool header}
  sub esi, MediumBlockPoolHeaderSize
  {Remove this medium block pool from the linked list}
  mov eax, TMediumBlockPoolHeader[esi].PreviousMediumBlockPoolHeader
  mov edx, TMediumBlockPoolHeader[esi].NextMediumBlockPoolHeader
  mov TMediumBlockPoolHeader[eax].NextMediumBlockPoolHeader, edx
  mov TMediumBlockPoolHeader[edx].PreviousMediumBlockPoolHeader, eax
  {Unlock medium blocks}
  mov dep_008FD7E0, False
  {Free the medium block pool}
  push MEM_RELEASE
  push 0
  push esi
  call dep_00408444
  {VirtualFree returns >0 if all is ok}
  cmp eax, 1
  {Return 0 on all ok}
  sbb eax, eax
  {Restore registers}
  pop esi
  pop ebx
  ret
  {Align branch target}
  nop
  nop
  nop
@MakeEmptyMediumPoolSequentialFeed:
  {Get a pointer to the end-marker block}
  lea ebx, [esi + MediumBlockPoolSize - MediumBlockPoolHeaderSize]
  {Bin the current sequential feed pool}
  call dep_004096CC
  {Set this medium pool up as the new sequential feed pool: Store the sequential feed pool trailer}
  mov dword ptr [ebx - BlockHeaderSize], IsMediumBlockFlag
  {Store the number of bytes available in the sequential feed chunk}
  mov dep_008FD7E8, MediumBlockPoolSize - MediumBlockPoolHeaderSize
  {Set the last sequentially fed block}
  mov dep_008FD7E4, ebx
  {Unlock medium blocks}
  mov dep_008FD7E0, False
  {Success}
  xor eax, eax
  {Restore registers}
  pop esi
  pop ebx
  ret
  {Align branch target}
  nop
  nop
@NotASmallOrMediumBlock:
  {Restore ebx}
  pop ebx
  {Is it in fact a large block?}
  test dl, IsFreeBlockFlag + IsMediumBlockFlag
  jz dep_00409854
  {Attempt to free an already free block}
  mov eax, -1
end;
end.
