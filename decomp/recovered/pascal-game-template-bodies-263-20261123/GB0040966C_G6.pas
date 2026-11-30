unit GB0040966C_G6;
{@KEY 0040966C} {@SYM InsertMediumBlockIntoBin} {@NOTE BASM: FastMM4 InsertMediumBlockIntoBin, hand-written (sbb mask bin clamp, 89 register encodings, explicit nop alignment, no frame)}
interface
type
  PMediumFreeBlock = ^TMediumFreeBlock;
  TMediumFreeBlock = record
    PreviousFreeBlock: PMediumFreeBlock;
    NextFreeBlock: PMediumFreeBlock;
  end;
var
  {FastMM4 MediumBlockBinGroupBitmap: one bit per group of 32 bins that is not empty}
  dep_008FD7EC: Cardinal;
  {FastMM4 MediumBlockBinBitmaps: one bit per bin that is not empty}
  dep_008FD7F0: array[0..31] of Cardinal;
  {FastMM4 MediumBlockBins: the 1024 circular free lists}
  dep_008FD870: array[0..1023] of TMediumFreeBlock;
procedure InsertMediumBlockIntoBin(APMediumFreeBlock: PMediumFreeBlock; AMediumBlockSize: Cardinal);
implementation
const
  MinimumMediumBlockSize = 11 * 256 + 48;
  MediumBlockBinCount = 1024;
procedure InsertMediumBlockIntoBin(APMediumFreeBlock: PMediumFreeBlock; AMediumBlockSize: Cardinal);
asm
  {On entry: eax = APMediumFreeBlock, edx = AMediumBlockSize. Get the bin number for this block size}
  sub edx, MinimumMediumBlockSize
  shr edx, 8
  {Validate the bin number}
  sub edx, MediumBlockBinCount - 1
  sbb ecx, ecx
  and edx, ecx
  add edx, MediumBlockBinCount - 1
  {Get the bin in ecx}
  lea ecx, [dep_008FD870 + edx * 8]
  {Get the first free block in the bin in edx}
  mov edx, TMediumFreeBlock[ecx].NextFreeBlock
  {Was this bin empty?}
  cmp edx, ecx
  {Insert the block into the bin (LIFO)}
  mov TMediumFreeBlock[eax].PreviousFreeBlock, ecx
  mov TMediumFreeBlock[eax].NextFreeBlock, edx
  mov TMediumFreeBlock[edx].PreviousFreeBlock, eax
  mov TMediumFreeBlock[ecx].NextFreeBlock, eax
  je @BinWasEmpty
  ret
  {Align branch target}
  nop
  nop
@BinWasEmpty:
  {Get the bin number in ecx}
  sub ecx, offset dep_008FD870
  mov edx, ecx
  shr ecx, 3
  {Get the group number in edx}
  movzx edx, dh
  {Flag this bin as not empty}
  mov eax, 1
  shl eax, cl
  or dword ptr [dep_008FD7F0 + edx * 4], eax
  {Flag the group as not empty}
  mov eax, 1
  mov ecx, edx
  shl eax, cl
  or dep_008FD7EC, eax
end;
end.
