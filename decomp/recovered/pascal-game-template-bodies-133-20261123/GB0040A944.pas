unit GB0040A944;
interface
type
TMoveProc = procedure(const Source; var Dest; Count: Integer);
PSmallBlockType = ^TSmallBlockType;
TSmallBlockType = packed record
  BlockTypeLocked: Boolean;
  AllowedGroupsForBlockPoolBitmap: Byte;
  BlockSize: Word;
  MinimumBlockPoolSize: Word;
  OptimalBlockPoolSize: Word;
  NextPartiallyFreePool: Pointer;
  PreviousPartiallyFreePool: Pointer;
  NextSequentialFeedBlockAddress: Pointer;
  MaxSequentialFeedBlockAddress: Pointer;
  CurrentSequentialFeedPool: Pointer;
  UpsizeMoveProcedure: TMoveProc;
end;
PMediumBlockPoolHeader = ^TMediumBlockPoolHeader;
TMediumBlockPoolHeader = packed record
  PreviousMediumBlockPoolHeader: PMediumBlockPoolHeader;
  NextMediumBlockPoolHeader: PMediumBlockPoolHeader;
  Reserved1: Cardinal;
  FirstMediumBlockSizeAndFlags: Cardinal;
end;
PMediumFreeBlock = ^TMediumFreeBlock;
TMediumFreeBlock = packed record
  PreviousFreeBlock: PMediumFreeBlock;
  NextFreeBlock: PMediumFreeBlock;
end;
PLargeBlockHeader = ^TLargeBlockHeader;
TLargeBlockHeader = packed record
  PreviousLargeBlockHeader: PLargeBlockHeader;
  NextLargeBlockHeader: PLargeBlockHeader;
  Reserved: Cardinal;
  BlockSizeAndFlags: Cardinal;
end;
const
  SmallBlockGranularity = 8;
  MediumBlockGranularity = 256;
  MediumBlockSizeOffset = 48;
  MediumBlockBinsPerGroup = 32;
  MediumBlockBinGroupCount = 32;
  MediumBlockBinCount = MediumBlockBinGroupCount * MediumBlockBinsPerGroup;
  MinimumMediumBlockSize = 11 * 256 + MediumBlockSizeOffset;
  SmallBlockPoolHeaderSize = 32;
  MinimumSmallBlocksPerPool = 12;
  TargetSmallBlocksPerPool = 48;
  OptimalSmallBlockPoolSizeLowerLimit = 29 * 1024 - MediumBlockGranularity + MediumBlockSizeOffset;
  OptimalSmallBlockPoolSizeUpperLimit = 64 * 1024 - MediumBlockGranularity + MediumBlockSizeOffset;
var
  dep_008F20D8: packed array[0..$1B] of Byte;
  dep_008F20F4: packed array[0..56 * 32 - $1C - 1] of Byte;
  SmallBlockTypes: packed array[0..55] of TSmallBlockType absolute dep_008F20D8;
  dep_008FD688: packed array[0..1023] of Byte;
  dep_008FD7D0: PMediumBlockPoolHeader;
  dep_008FD7D4: PMediumBlockPoolHeader;
  dep_008FD870: packed array[0..MediumBlockBinCount - 1] of TMediumFreeBlock;
  dep_008FF874: PLargeBlockHeader;
  dep_008FF878: PLargeBlockHeader;
procedure sub_0040A944;
implementation
{$R-}{$Q-}
procedure sub_0040A944;
var
  i, LSizeInd, LMinimumPoolSize, LOptimalPoolSize, LGroupNumber,
    LBlocksPerPool, LPreviousBlockSize: Cardinal;
  LPMediumFreeBlock: PMediumFreeBlock;
begin
  LPreviousBlockSize := 0;
  for i := 0 to High(SmallBlockTypes) do
  begin
    if not Assigned(SmallBlockTypes[i].UpsizeMoveProcedure) then
      SmallBlockTypes[i].UpsizeMoveProcedure := Move;
    SmallBlockTypes[i].PreviousPartiallyFreePool := @SmallBlockTypes[i];
    SmallBlockTypes[i].NextPartiallyFreePool := @SmallBlockTypes[i];
    for LSizeInd := (LPreviousBlockSize div SmallBlockGranularity) to ((SmallBlockTypes[i].BlockSize - 1) div SmallBlockGranularity) do
      dep_008FD688[LSizeInd] := i * 4;
    SmallBlockTypes[i].MaxSequentialFeedBlockAddress := pointer(0);
    SmallBlockTypes[i].NextSequentialFeedBlockAddress := pointer(1);
    LMinimumPoolSize :=
      ((SmallBlockTypes[i].BlockSize * MinimumSmallBlocksPerPool
        + SmallBlockPoolHeaderSize + MediumBlockGranularity - 1 - MediumBlockSizeOffset)
      and -MediumBlockGranularity) + MediumBlockSizeOffset;
    if LMinimumPoolSize < MinimumMediumBlockSize then
      LMinimumPoolSize := MinimumMediumBlockSize;
    LGroupNumber := (LMinimumPoolSize - MinimumMediumBlockSize + MediumBlockBinsPerGroup * MediumBlockGranularity div 2)
      div (MediumBlockBinsPerGroup * MediumBlockGranularity);
    if LGroupNumber > 7 then
      LGroupNumber := 7;
    SmallBlockTypes[i].AllowedGroupsForBlockPoolBitmap := Byte(-(1 shl LGroupNumber));
    SmallBlockTypes[i].MinimumBlockPoolSize := MinimumMediumBlockSize + LGroupNumber * (MediumBlockBinsPerGroup * MediumBlockGranularity);
    LOptimalPoolSize := ((SmallBlockTypes[i].BlockSize * TargetSmallBlocksPerPool
        + SmallBlockPoolHeaderSize + MediumBlockGranularity - 1 - MediumBlockSizeOffset)
      and -MediumBlockGranularity) + MediumBlockSizeOffset;
    if LOptimalPoolSize < OptimalSmallBlockPoolSizeLowerLimit then
      LOptimalPoolSize := OptimalSmallBlockPoolSizeLowerLimit;
    if LOptimalPoolSize > OptimalSmallBlockPoolSizeUpperLimit then
      LOptimalPoolSize := OptimalSmallBlockPoolSizeUpperLimit;
    LBlocksPerPool := (LOptimalPoolSize - SmallBlockPoolHeaderSize) div SmallBlockTypes[i].BlockSize;
    SmallBlockTypes[i].OptimalBlockPoolSize :=
      ((LBlocksPerPool * SmallBlockTypes[i].BlockSize + SmallBlockPoolHeaderSize + MediumBlockGranularity - 1 - MediumBlockSizeOffset)
      and -MediumBlockGranularity) + MediumBlockSizeOffset;
    LPreviousBlockSize := SmallBlockTypes[i].BlockSize;
  end;
  dep_008FD7D0 := @dep_008FD7D0;
  dep_008FD7D4 := @dep_008FD7D0;
  for i := 0 to MediumBlockBinCount - 1 do
  begin
    LPMediumFreeBlock := @dep_008FD870[i];
    LPMediumFreeBlock.PreviousFreeBlock := LPMediumFreeBlock;
    LPMediumFreeBlock.NextFreeBlock := LPMediumFreeBlock;
  end;
  dep_008FF874 := @dep_008FF874;
  dep_008FF878 := @dep_008FF874;
end;
initialization
  dep_008F20F4[0] := 0;
  dep_008FD7D4 := nil;
  dep_008FF878 := nil;
end.
