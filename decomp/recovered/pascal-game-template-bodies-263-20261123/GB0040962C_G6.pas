unit GB0040962C_G6;
{@KEY 0040962C} {@SYM RemoveMediumFreeBlock} {@NOTE BASM: FastMM4 RemoveMediumFreeBlock, hand-written (register-to-register 89 encodings, explicit nop alignment, no frame)}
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
procedure RemoveMediumFreeBlock(APMediumFreeBlock: PMediumFreeBlock);
implementation
procedure RemoveMediumFreeBlock(APMediumFreeBlock: PMediumFreeBlock);
asm
  {On entry: eax = APMediumFreeBlock. Get the current previous and next blocks}
  mov ecx, TMediumFreeBlock[eax].NextFreeBlock
  mov edx, TMediumFreeBlock[eax].PreviousFreeBlock
  {Is this bin now empty? If the previous and next free block pointers are equal, they must point to the bin}
  cmp ecx, edx
  {Remove this block from the linked list}
  mov TMediumFreeBlock[ecx].PreviousFreeBlock, edx
  mov TMediumFreeBlock[edx].NextFreeBlock, ecx
  je @BinIsNowEmpty
@Done:
  ret
  {Align branch target}
  nop
@BinIsNowEmpty:
  {Get the bin number for this block size in ecx}
  sub ecx, offset dep_008FD870
  mov edx, ecx
  shr ecx, 3
  {Get the group number in edx}
  movzx edx, dh
  {Flag this bin as empty}
  mov eax, -2
  rol eax, cl
  and dword ptr [dep_008FD7F0 + edx * 4], eax
  jnz @Done
  {Flag this group as empty}
  mov eax, -2
  mov ecx, edx
  rol eax, cl
  and dep_008FD7EC, eax
end;
end.
