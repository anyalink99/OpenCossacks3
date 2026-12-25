unit FastMM4;

{ Part of the memory manager: the routines that report its state. The others have the same code in the game; they stand
  here with empty bodies where these routines call them. }

{$WARNINGS OFF}{$HINTS OFF}

interface

const
  NumSmallBlockTypes = 56;

type
  TSmallBlockTypeState = packed record
    { The internal size of the block type }
    InternalBlockSize: Cardinal;
    { Useable block size: the number of non-reserved bytes inside the block }
    UseableBlockSize: Cardinal;
    AllocatedBlockCount: Cardinal;
    ReservedAddressSpace: Cardinal;
  end;
  TSmallBlockTypeStates = array[0..NumSmallBlockTypes - 1] of TSmallBlockTypeState;

  TMemoryManagerState = packed record
    SmallBlockTypeStates: TSmallBlockTypeStates;
    AllocatedMediumBlockCount: Cardinal;
    TotalAllocatedMediumBlockSize: Cardinal;
    ReservedMediumBlockAddressSpace: Cardinal;
    AllocatedLargeBlockCount: Cardinal;
    TotalAllocatedLargeBlockSize: Cardinal;
    ReservedLargeBlockAddressSpace: Cardinal;
  end;

procedure GetMemoryManagerState(var AMemoryManagerState: TMemoryManagerState);

implementation

uses
  Windows;

const
  BlockHeaderSize = 4;
  IsFreeBlockFlag = 1;
  IsSmallBlockPoolInUseFlag = 4;
  DropMediumAndLargeFlagsMask = -16;
  MediumBlockPoolSize = 20 * 65536 - 16;
  InitialSleepTime = 0;
  AdditionalSleepTime = 1;

type
  PSmallBlockPoolHeader = ^TSmallBlockPoolHeader;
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
    UpsizeMoveProcedure: Pointer;
  end;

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

  PMediumBlockPoolHeader = ^TMediumBlockPoolHeader;
  TMediumBlockPoolHeader = packed record
    PreviousMediumBlockPoolHeader: PMediumBlockPoolHeader;
    NextMediumBlockPoolHeader: PMediumBlockPoolHeader;
    Reserved: Cardinal;
    FirstMediumBlockSizeAndFlags: Cardinal;
  end;

  PLargeBlockHeader = ^TLargeBlockHeader;
  TLargeBlockHeader = packed record
    PreviousLargeBlockHeader: PLargeBlockHeader;
    NextLargeBlockHeader: PLargeBlockHeader;
    UserAllocatedSize: Cardinal;
    BlockSizeAndFlags: Cardinal;
  end;

var
  SmallBlockTypes: packed array[0..NumSmallBlockTypes - 1] of TSmallBlockType;
  MediumBlockPoolsCircularList: TMediumBlockPoolHeader;
  MediumBlocksLocked: Boolean;
  LastSequentiallyFedMediumBlock: Pointer;
  MediumSequentialFeedBytesLeft: Cardinal;
  LargeBlocksLocked: Boolean;
  LargeBlocksCircularList: TLargeBlockHeader;

function LockCmpExchange(CompareVal, NewVal: Byte; AAddress: PByte): Byte; {@00409320}
begin
end;

procedure LockAllSmallBlockTypes;
var
  LInd: Cardinal;
begin
  if IsMultiThread then
  begin
    for LInd := 0 to NumSmallBlockTypes - 1 do
    begin
      while LockCmpExchange(0, 1, @SmallBlockTypes[LInd].BlockTypeLocked) <> 0 do
      begin
        Sleep(InitialSleepTime);
        if LockCmpExchange(0, 1, @SmallBlockTypes[LInd].BlockTypeLocked) = 0 then
          Break;
        Sleep(AdditionalSleepTime);
      end;
    end;
  end;
end;

{ Advances to the next medium block. Returns nil if the end of the medium block pool has been reached }
function NextMediumBlock(APMediumBlock: Pointer): Pointer;
var
  LBlockSize: Cardinal;
begin
  LBlockSize := PCardinal(Cardinal(APMediumBlock) - BlockHeaderSize)^ and DropMediumAndLargeFlagsMask;
  Result := Pointer(Cardinal(APMediumBlock) + LBlockSize);
  LBlockSize := PCardinal(Cardinal(Result) - BlockHeaderSize)^ and DropMediumAndLargeFlagsMask;
  if LBlockSize = 0 then
    Result := nil;
end;

{ Gets the first medium block in the medium block pool }
function GetFirstMediumBlockInPool(APMediumBlockPoolHeader: PMediumBlockPoolHeader): Pointer;
begin
  if (MediumSequentialFeedBytesLeft = 0) or
    (Cardinal(LastSequentiallyFedMediumBlock) < Cardinal(APMediumBlockPoolHeader)) or
    (Cardinal(LastSequentiallyFedMediumBlock) > Cardinal(APMediumBlockPoolHeader) + MediumBlockPoolSize) then
    Result := Pointer(Cardinal(APMediumBlockPoolHeader) + SizeOf(TMediumBlockPoolHeader))
  else
  begin
    { Is the sequential feed pool empty? }
    if MediumSequentialFeedBytesLeft <> MediumBlockPoolSize - SizeOf(TMediumBlockPoolHeader) then
      Result := LastSequentiallyFedMediumBlock
    else
      Result := nil;
  end;
end;

procedure LockMediumBlocks; {@004096E8}
begin
end;

procedure LockLargeBlocks; {@004098A4}
begin
end;

procedure GetMemoryManagerState(var AMemoryManagerState: TMemoryManagerState);
var
  LPMediumBlockPoolHeader: PMediumBlockPoolHeader;
  LPMediumBlock: Pointer;
  LInd: Integer;
  LBlockTypeIndex, LMediumBlockSize, LMediumBlockHeader, LLargeBlockSize: Cardinal;
  LPLargeBlock: PLargeBlockHeader;
begin
  FillChar(AMemoryManagerState, SizeOf(AMemoryManagerState), 0);
  for LInd := 0 to NumSmallBlockTypes - 1 do
  begin
    AMemoryManagerState.SmallBlockTypeStates[LInd].InternalBlockSize := SmallBlockTypes[LInd].BlockSize;
    AMemoryManagerState.SmallBlockTypeStates[LInd].UseableBlockSize := SmallBlockTypes[LInd].BlockSize - BlockHeaderSize;
    if Integer(AMemoryManagerState.SmallBlockTypeStates[LInd].UseableBlockSize) < 0 then
      AMemoryManagerState.SmallBlockTypeStates[LInd].UseableBlockSize := 0;
  end;
  LockAllSmallBlockTypes;
  LockMediumBlocks;
  LPMediumBlockPoolHeader := MediumBlockPoolsCircularList.NextMediumBlockPoolHeader;
  while LPMediumBlockPoolHeader <> @MediumBlockPoolsCircularList do
  begin
    Inc(AMemoryManagerState.ReservedMediumBlockAddressSpace, MediumBlockPoolSize);
    LPMediumBlock := GetFirstMediumBlockInPool(LPMediumBlockPoolHeader);
    while LPMediumBlock <> nil do
    begin
      LMediumBlockHeader := PCardinal(Cardinal(LPMediumBlock) - BlockHeaderSize)^;
      if (LMediumBlockHeader and IsFreeBlockFlag) = 0 then
      begin
        LMediumBlockSize := LMediumBlockHeader and DropMediumAndLargeFlagsMask;
        if (LMediumBlockHeader and IsSmallBlockPoolInUseFlag) <> 0 then
        begin
          LBlockTypeIndex := (Cardinal(PSmallBlockPoolHeader(LPMediumBlock).BlockType) -
            Cardinal(@SmallBlockTypes[0])) div SizeOf(TSmallBlockType);
          { The block is a pool of small blocks, so it is not reserved for medium ones }
          Dec(AMemoryManagerState.ReservedMediumBlockAddressSpace, LMediumBlockSize);
          Inc(AMemoryManagerState.SmallBlockTypeStates[LBlockTypeIndex].ReservedAddressSpace, LMediumBlockSize);
          Inc(AMemoryManagerState.SmallBlockTypeStates[LBlockTypeIndex].AllocatedBlockCount,
            PSmallBlockPoolHeader(LPMediumBlock).BlocksInUse);
        end
        else
        begin
          Inc(AMemoryManagerState.AllocatedMediumBlockCount);
          Inc(AMemoryManagerState.TotalAllocatedMediumBlockSize, LMediumBlockSize - BlockHeaderSize);
        end;
      end;
      LPMediumBlock := NextMediumBlock(LPMediumBlock);
    end;
    LPMediumBlockPoolHeader := LPMediumBlockPoolHeader.NextMediumBlockPoolHeader;
  end;
  MediumBlocksLocked := False;
  for LInd := 0 to NumSmallBlockTypes - 1 do
    SmallBlockTypes[LInd].BlockTypeLocked := False;
  LockLargeBlocks;
  LPLargeBlock := LargeBlocksCircularList.NextLargeBlockHeader;
  while LPLargeBlock <> @LargeBlocksCircularList do
  begin
    LLargeBlockSize := LPLargeBlock.BlockSizeAndFlags and DropMediumAndLargeFlagsMask;
    Inc(AMemoryManagerState.AllocatedLargeBlockCount);
    Inc(AMemoryManagerState.ReservedLargeBlockAddressSpace, LLargeBlockSize);
    Inc(AMemoryManagerState.TotalAllocatedLargeBlockSize, LPLargeBlock.UserAllocatedSize);
    LPLargeBlock := LPLargeBlock.NextLargeBlockHeader;
  end;
  LargeBlocksLocked := False;
end;

end.
