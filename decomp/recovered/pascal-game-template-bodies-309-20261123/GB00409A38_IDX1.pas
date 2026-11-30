unit GB00409A38_IDX1;
{@KEY 00409A38} {@SYM FastGetMem} {@NOTE BASM: FastMM4 FastGetMem (32-bit assembler version, not AssumeMultiThreaded, sleeps on thread contention), hand-written}
interface
type
  TMoveProc = procedure(const Source; var Dest; Count: Integer);
  PSmallBlockPoolHeader = ^TSmallBlockPoolHeader;
  {FastMM4 small block type (32 bytes)}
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
  {FastMM4 small block pool header (32 bytes for 32-bit): the partially free pool links sit at the same offsets as in
   TSmallBlockType}
  TSmallBlockPoolHeader = packed record
    BlockType: PSmallBlockType;
    Reserved1: Cardinal;
    NextPartiallyFreePool: PSmallBlockPoolHeader;
    PreviousPartiallyFreePool: PSmallBlockPoolHeader;
    FirstFreeBlock: Pointer;
    BlocksInUse: Cardinal;
    Reserved2: Cardinal;
    FirstBlockPoolPointerAndFlags: Cardinal;
  end;
  PMediumFreeBlock = ^TMediumFreeBlock;
  TMediumFreeBlock = packed record
    PreviousFreeBlock: PMediumFreeBlock;
    NextFreeBlock: PMediumFreeBlock;
  end;
const
  BlockHeaderSize = 4;
  SmallBlockPoolHeaderSize = SizeOf(TSmallBlockPoolHeader);
  IsFreeBlockFlag = 1;
  IsMediumBlockFlag = 2;
  IsSmallBlockPoolInUseFlag = 4;
  PreviousMediumBlockIsFreeFlag = 8;
  DropSmallFlagsMask = -8;
  DropMediumAndLargeFlagsMask = -16;
  NumSmallBlockTypes = 56;
  MaximumSmallBlockSize = 2608;
  SmallBlockGranularity = 8;
  MediumBlockGranularity = 256;
  MediumBlockSizeOffset = 48;
  MediumBlockBinsPerGroup = 32;
  MediumBlockBinGroupCount = 32;
  MediumBlockBinCount = MediumBlockBinGroupCount * MediumBlockBinsPerGroup;
  MinimumMediumBlockSize = 11 * 256 + MediumBlockSizeOffset;
  MaximumMediumBlockSize = MinimumMediumBlockSize + (MediumBlockBinCount - 1) * MediumBlockGranularity;
  OptimalSmallBlockPoolSizeUpperLimit = 64 * 1024 - MediumBlockGranularity + MediumBlockSizeOffset;
  MaximumSmallBlockPoolSize = OptimalSmallBlockPoolSizeUpperLimit + MinimumMediumBlockSize;
  InitialSleepTime = 0;
  AdditionalSleepTime = 1;
var
  {System.IsMultiThread}
  dep_008FD04D: Boolean;
  {SmallBlockTypes}
  dep_008F20D8: packed array[0..NumSmallBlockTypes - 1] of TSmallBlockType;
  {AllocSize2SmallBlockTypeIndX4: small block type index * 4 per 8-byte size step}
  dep_008FD688: packed array[0..(MaximumSmallBlockSize - 1) div SmallBlockGranularity] of Byte;
  {MediumBlocksLocked}
  dep_008FD7E0: Boolean;
  {LastSequentiallyFedMediumBlock}
  dep_008FD7E4: Pointer;
  {MediumSequentialFeedBytesLeft}
  dep_008FD7E8: Cardinal;
  {MediumBlockBinGroupBitmap}
  dep_008FD7EC: Cardinal;
  {MediumBlockBinBitmaps}
  dep_008FD7F0: packed array[0..MediumBlockBinGroupCount - 1] of Cardinal;
  {MediumBlockBins}
  dep_008FD870: packed array[0..MediumBlockBinCount - 1] of TMediumFreeBlock;
procedure dep_0040842C(dwMilliseconds: Cardinal); stdcall;     {kernel32.Sleep}
procedure dep_004095F4;                                         {LockMediumBlocks}
procedure dep_0040966C(APMediumFreeBlock: PMediumFreeBlock; AMediumBlockSize: Cardinal);  {InsertMediumBlockIntoBin}
function dep_00409738(AFirstBlockSize: Cardinal): Pointer;      {AllocNewSequentialFeedMediumPool}
function dep_004097F0(ASize: Cardinal): Pointer;                {AllocateLargeBlock}
function FastGetMem(ASize: Integer): Pointer;
implementation
procedure dep_0040842C(dwMilliseconds: Cardinal); stdcall; begin end;
procedure dep_004095F4; begin end;
procedure dep_0040966C(APMediumFreeBlock: PMediumFreeBlock; AMediumBlockSize: Cardinal); begin end;
function dep_00409738(AFirstBlockSize: Cardinal): Pointer; begin Result := nil; end;
function dep_004097F0(ASize: Cardinal): Pointer; begin Result := nil; end;

function FastGetMem(ASize: Integer): Pointer;
asm
  {On entry: eax = ASize. Since most allocations are for small blocks, determine the small block type index so long}
  lea edx, [eax + 3]
  shr edx, 3
  {Is it a small block?}
  cmp eax, (MaximumSmallBlockSize - 4)
  {Save ebx}
  push ebx
  {Get the IsMultiThread variable so long}
  mov cl, dep_008FD04D
  {Is it a small block?}
  ja @NotASmallBlock
  {Do we need to lock the block type?}
  test cl, cl
  {Get the small block type in ebx}
  movzx eax, byte ptr [dep_008FD688 + edx]
  lea ebx, [dep_008F20D8 + eax * 8]
  {Do we need to lock the block type?}
  jnz @LockBlockTypeLoop
@GotLockOnSmallBlockType:
  {Find the next free block: get the first pool with free blocks in edx}
  mov edx, TSmallBlockType[ebx].NextPartiallyFreePool
  {Get the first free block (or the next sequential feed address if edx = ebx)}
  mov eax, TSmallBlockPoolHeader[edx].FirstFreeBlock
  {Get the drop flags mask in ecx so long}
  mov ecx, DropSmallFlagsMask
  {Is there a pool with free blocks?}
  cmp edx, ebx
  je @TrySmallSequentialFeed
  {Increment the number of used blocks}
  add TSmallBlockPoolHeader[edx].BlocksInUse, 1
  {Get the new first free block}
  and ecx, [eax - 4]
  {Set the new first free block}
  mov TSmallBlockPoolHeader[edx].FirstFreeBlock, ecx
  {Set the block header}
  mov [eax - 4], edx
  {Is the chunk now full?}
  jz @RemoveSmallPool
  {Unlock the block type}
  mov TSmallBlockType[ebx].BlockTypeLocked, False
  pop ebx
  ret
  {Align branch target}
  nop
  nop
  nop
@TrySmallSequentialFeed:
  {Try to feed a small block sequentially: get the sequential feed block pool}
  mov edx, TSmallBlockType[ebx].CurrentSequentialFeedPool
  {The new next sequential feed address is the current address + block size}
  movzx ecx, TSmallBlockType[ebx].BlockSize
  add ecx, eax
  {Can another block fit?}
  cmp eax, TSmallBlockType[ebx].MaxSequentialFeedBlockAddress
  ja @AllocateSmallBlockPool
  {Increment the number of used blocks in the sequential feed pool}
  add TSmallBlockPoolHeader[edx].BlocksInUse, 1
  {Store the next sequential feed block address}
  mov TSmallBlockType[ebx].NextSequentialFeedBlockAddress, ecx
  {Unlock the block type}
  mov TSmallBlockType[ebx].BlockTypeLocked, False
  {Set the block header}
  mov [eax - 4], edx
  pop ebx
  ret
  {Align branch target}
  nop
  nop
  nop
@RemoveSmallPool:
  {Pool is full - remove it from the partially free list}
  mov ecx, TSmallBlockPoolHeader[edx].NextPartiallyFreePool
  mov TSmallBlockPoolHeader[ecx].PreviousPartiallyFreePool, ebx
  mov TSmallBlockType[ebx].NextPartiallyFreePool, ecx
  {Unlock the block type}
  mov TSmallBlockType[ebx].BlockTypeLocked, False
  pop ebx
  ret
  {Align branch target}
  nop
  nop
@LockBlockTypeLoop:
  mov eax, $100
  {Attempt to grab the block type}
  lock cmpxchg TSmallBlockType([ebx]).BlockTypeLocked, ah
  je @GotLockOnSmallBlockType
  {Try the next size}
  add ebx, Type(TSmallBlockType)
  mov eax, $100
  lock cmpxchg TSmallBlockType([ebx]).BlockTypeLocked, ah
  je @GotLockOnSmallBlockType
  {Try the next size (up to two sizes larger)}
  add ebx, Type(TSmallBlockType)
  mov eax, $100
  lock cmpxchg TSmallBlockType([ebx]).BlockTypeLocked, ah
  je @GotLockOnSmallBlockType
  {Block type and two sizes larger are all locked - give up and sleep}
  sub ebx, 2 * Type(TSmallBlockType)
  {Could not grab the block type - sleep and try again}
  push InitialSleepTime
  call dep_0040842C
  {Try again}
  mov eax, $100
  lock cmpxchg TSmallBlockType([ebx]).BlockTypeLocked, ah
  je @GotLockOnSmallBlockType
  {Could not grab the block type - sleep and try again}
  push AdditionalSleepTime
  call dep_0040842C
  {Try again}
  jmp @LockBlockTypeLoop
  {Align branch target}
  nop
  nop
  nop
@AllocateSmallBlockPool:
  {Save additional registers}
  push esi
  push edi
  {Do we need to lock the medium blocks?}
  cmp dep_008FD04D, False
  je @MediumBlocksLockedForPool
  call dep_004095F4
@MediumBlocksLockedForPool:
  {Are there any available blocks of a suitable size?}
  movsx esi, TSmallBlockType[ebx].AllowedGroupsForBlockPoolBitmap
  and esi, dep_008FD7EC
  jz @NoSuitableMediumBlocks
  {Get the bin group number with free blocks in eax}
  bsf eax, esi
  {Get the bin number in ecx}
  lea esi, [eax * 8]
  mov ecx, dword ptr [dep_008FD7F0 + eax * 4]
  bsf ecx, ecx
  lea ecx, [ecx + esi * 4]
  {Get a pointer to the bin in edi}
  lea edi, [dep_008FD870 + ecx * 8]
  {Get the free block in esi}
  mov esi, TMediumFreeBlock[edi].NextFreeBlock
  {Remove the first block from the linked list (LIFO)}
  mov edx, TMediumFreeBlock[esi].NextFreeBlock
  mov TMediumFreeBlock[edi].NextFreeBlock, edx
  mov TMediumFreeBlock[edx].PreviousFreeBlock, edi
  {Is this bin now empty?}
  cmp edi, edx
  jne @MediumBinNotEmpty
  {eax = bin group number, ecx = bin number, edi = @bin, esi = free block, ebx = block type: flag this bin as empty}
  mov edx, -2
  rol edx, cl
  and dword ptr [dep_008FD7F0 + eax * 4], edx
  jnz @MediumBinNotEmpty
  {Flag the group as empty}
  btr dep_008FD7EC, eax
@MediumBinNotEmpty:
  {esi = free block, ebx = block type: get the size of the available medium block in edi}
  mov edi, DropMediumAndLargeFlagsMask
  and edi, [esi - 4]
  cmp edi, MaximumSmallBlockPoolSize
  jb @UseWholeBlock
  {Split the block: get the size of the second part, new block size is the optimal size}
  mov edx, edi
  movzx edi, TSmallBlockType[ebx].OptimalBlockPoolSize
  sub edx, edi
  {Split the block in two}
  lea eax, [esi + edi]
  lea ecx, [edx + IsMediumBlockFlag + IsFreeBlockFlag]
  mov [eax - 4], ecx
  {Store the size of the second split as the second last dword}
  mov [eax + edx - 8], edx
  {Put the remainder in a bin (it will be big enough)}
  call dep_0040966C
  jmp @GotMediumBlock
@NoSuitableMediumBlocks:
  {Check the sequential feed medium block pool for space}
  movzx ecx, TSmallBlockType[ebx].MinimumBlockPoolSize
  mov edi, dep_008FD7E8
  cmp edi, ecx
  jb @AllocateNewSequentialFeed
  {Get the address of the last block that was fed}
  mov esi, dep_008FD7E4
  {Enough sequential feed space: will the remainder be usable?}
  movzx ecx, TSmallBlockType[ebx].OptimalBlockPoolSize
  lea edx, [ecx + MinimumMediumBlockSize]
  cmp edi, edx
  jb @NotMuchSpace
  mov edi, ecx
@NotMuchSpace:
  sub esi, edi
  {Update the sequential feed parameters}
  sub dep_008FD7E8, edi
  mov dep_008FD7E4, esi
  {Get the block pointer}
  jmp @GotMediumBlock
@AllocateNewSequentialFeed:
  {Need to allocate a new sequential feed medium block pool: use the optimal size for this small block pool}
  movzx eax, TSmallBlockType[ebx].OptimalBlockPoolSize
  mov edi, eax
  {Allocate the medium block pool}
  call dep_00409738
  mov esi, eax
  test eax, eax
  jnz @GotMediumBlock
  mov dep_008FD7E0, al
  mov TSmallBlockType[ebx].BlockTypeLocked, al
  pop edi
  pop esi
  pop ebx
  ret
@UseWholeBlock:
  {esi = free block, ebx = block type, edi = block size: mark this block as used in the block following it}
  and byte ptr [esi + edi - 4], not PreviousMediumBlockIsFreeFlag
@GotMediumBlock:
  {esi = free block, ebx = block type, edi = block size: set the size and flags for this block}
  lea ecx, [edi + IsMediumBlockFlag + IsSmallBlockPoolInUseFlag]
  mov [esi - 4], ecx
  {Unlock medium blocks}
  xor eax, eax
  mov dep_008FD7E0, al
  {Set up the block pool}
  mov TSmallBlockPoolHeader[esi].BlockType, ebx
  mov TSmallBlockPoolHeader[esi].FirstFreeBlock, eax
  mov TSmallBlockPoolHeader[esi].BlocksInUse, 1
  {Set it up for sequential block serving}
  mov TSmallBlockType[ebx].CurrentSequentialFeedPool, esi
  {Return the pointer to the first block}
  lea eax, [esi + SmallBlockPoolHeaderSize]
  movzx ecx, TSmallBlockType[ebx].BlockSize
  lea edx, [eax + ecx]
  mov TSmallBlockType[ebx].NextSequentialFeedBlockAddress, edx
  add edi, esi
  sub edi, ecx
  mov TSmallBlockType[ebx].MaxSequentialFeedBlockAddress, edi
  {Unlock the small block type}
  mov TSmallBlockType[ebx].BlockTypeLocked, False
  {Set the small block header}
  mov [eax - 4], esi
  pop edi
  pop esi
  pop ebx
  ret
  {-------------------Medium block allocation-------------------}
  {Align branch target}
  nop
@NotASmallBlock:
  cmp eax, (MaximumMediumBlockSize - BlockHeaderSize)
  ja @IsALargeBlockRequest
  {Get the bin size for this block size. Block sizes are rounded up to the next bin size.}
  lea ebx, [eax + MediumBlockGranularity - 1 + BlockHeaderSize - MediumBlockSizeOffset]
  and ebx, -MediumBlockGranularity
  add ebx, MediumBlockSizeOffset
  {Do we need to lock the medium blocks?}
  test cl, cl
  jz @MediumBlocksLocked
  call dep_004095F4
@MediumBlocksLocked:
  {Get the bin number in ecx and the group number in edx}
  lea edx, [ebx - MinimumMediumBlockSize]
  mov ecx, edx
  shr edx, 8 + 5
  shr ecx, 8
  {Is there a suitable block inside this group?}
  mov eax, -1
  shl eax, cl
  and eax, dword ptr [dep_008FD7F0 + edx * 4]
  jz @GroupIsEmpty
  {Get the actual bin number}
  and ecx, -32
  bsf eax, eax
  or ecx, eax
  jmp @GotBinAndGroup
  {Align branch target}
  nop
@GroupIsEmpty:
  {Try all groups greater than this group}
  mov eax, -2
  mov ecx, edx
  shl eax, cl
  and eax, dep_008FD7EC
  jz @TrySequentialFeedMedium
  {There is a suitable group with space: get the bin number}
  bsf edx, eax
  {Get the bin in the group with free blocks}
  mov eax, dword ptr [dep_008FD7F0 + edx * 4]
  bsf ecx, eax
  mov eax, edx
  shl eax, 5
  or ecx, eax
  jmp @GotBinAndGroup
  {Align branch target}
  nop
@TrySequentialFeedMedium:
  mov ecx, dep_008FD7E8
  {Block can be fed sequentially?}
  sub ecx, ebx
  jc @AllocateNewSequentialFeedForMedium
  {Get the block address}
  mov eax, dep_008FD7E4
  sub eax, ebx
  mov dep_008FD7E4, eax
  {Store the remaining bytes}
  mov dep_008FD7E8, ecx
  {Set the flags for the block}
  or ebx, IsMediumBlockFlag
  mov [eax - 4], ebx
  jmp @MediumBlockGetDone
@AllocateNewSequentialFeedForMedium:
  mov eax, ebx
  call dep_00409738
@MediumBlockGetDone:
  mov dep_008FD7E0, False
  pop ebx
  ret
@GotBinAndGroup:
  {ebx = block size, ecx = bin number, edx = group number}
  push esi
  push edi
  {Get a pointer to the bin in edi}
  lea edi, [dep_008FD870 + ecx * 8]
  {Get the free block in esi}
  mov esi, TMediumFreeBlock[edi].NextFreeBlock
  {Remove the first block from the linked list (LIFO)}
  mov eax, TMediumFreeBlock[esi].NextFreeBlock
  mov TMediumFreeBlock[edi].NextFreeBlock, eax
  mov TMediumFreeBlock[eax].PreviousFreeBlock, edi
  {Is this bin now empty?}
  cmp edi, eax
  jne @MediumBinNotEmptyForMedium
  {eax = bin group number, ecx = bin number, edi = @bin, esi = free block, ebx = block size: flag this bin as empty}
  mov eax, -2
  rol eax, cl
  and dword ptr [dep_008FD7F0 + edx * 4], eax
  jnz @MediumBinNotEmptyForMedium
  {Flag the group as empty}
  btr dep_008FD7EC, edx
@MediumBinNotEmptyForMedium:
  {esi = free block, ebx = block size: get the size of the available medium block in edi}
  mov edi, DropMediumAndLargeFlagsMask
  and edi, [esi - 4]
  {Get the size of the second split in edx}
  mov edx, edi
  sub edx, ebx
  jz @UseWholeBlockForMedium
  {Split the block in two}
  lea eax, [esi + ebx]
  lea ecx, [edx + IsMediumBlockFlag + IsFreeBlockFlag]
  mov [eax - 4], ecx
  {Store the size of the second split as the second last dword}
  mov [eax + edx - 8], edx
  {Put the remainder in a bin}
  cmp edx, MinimumMediumBlockSize
  jb @GotMediumBlockForMedium
  call dep_0040966C
  jmp @GotMediumBlockForMedium
  {Align branch target}
  nop
  nop
  nop
@UseWholeBlockForMedium:
  {Mark this block as used in the block following it}
  and byte ptr [esi + edi - 4], not PreviousMediumBlockIsFreeFlag
@GotMediumBlockForMedium:
  {Set the size and flags for this block}
  lea ecx, [ebx + IsMediumBlockFlag]
  mov [esi - 4], ecx
  {Unlock medium blocks}
  mov dep_008FD7E0, False
  mov eax, esi
  pop edi
  pop esi
  pop ebx
  ret
  {-------------------Large block allocation-------------------}
@IsALargeBlockRequest:
  pop ebx
  test eax, eax
  jns dep_004097F0
  xor eax, eax
end;
end.
