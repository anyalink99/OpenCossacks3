unit GB004096CC_G6;
{@KEY 004096CC} {@SYM BinMediumSequentialFeedRemainder} {@NOTE BASM: FastMM4 BinMediumSequentialFeedRemainder, hand-written (tail jump into InsertMediumBlockIntoBin, explicit nop alignment, no frame)}
interface
var
  {FastMM4 LastSequentiallyFedMediumBlock}
  dep_008FD7E4: Pointer;
  {FastMM4 MediumSequentialFeedBytesLeft}
  dep_008FD7E8: Cardinal;
procedure dep_0040962C(APMediumFreeBlock: Pointer); {RemoveMediumFreeBlock}
procedure dep_0040966C(APMediumFreeBlock: Pointer; AMediumBlockSize: Cardinal); {InsertMediumBlockIntoBin}
procedure BinMediumSequentialFeedRemainder;
implementation
const
  IsFreeBlockFlag = 1;
  IsMediumBlockFlag = 2;
  PreviousMediumBlockIsFreeFlag = 8;
  DropMediumAndLargeFlagsMask = -16;
  MinimumMediumBlockSize = 11 * 256 + 48;
procedure dep_0040962C(APMediumFreeBlock: Pointer); begin end;
procedure dep_0040966C(APMediumFreeBlock: Pointer; AMediumBlockSize: Cardinal); begin end;
procedure BinMediumSequentialFeedRemainder;
asm
  cmp dep_008FD7E8, 0
  jne @MustBinMedium
  {Nothing to bin}
  ret
  {Align branch target}
  nop
  nop
@MustBinMedium:
  {Get a pointer to the last sequentially allocated medium block}
  mov eax, dep_008FD7E4
  {Is the block that was last fed sequentially free?}
  test byte ptr [eax - 4], IsFreeBlockFlag
  jnz @LastBlockFedIsFree
  {Set the "previous block is free" flag in the last block fed}
  or dword ptr [eax - 4], PreviousMediumBlockIsFreeFlag
  {Get the remainder in edx}
  mov edx, dep_008FD7E8
  {Point eax to the start of the remainder}
  sub eax, edx
@BinTheRemainder:
  {Status: eax = start of remainder, edx = size of remainder. Store the size of the block as well as the flags}
  lea ecx, [edx + IsMediumBlockFlag + IsFreeBlockFlag]
  mov [eax - 4], ecx
  {Store the trailing size marker}
  mov [eax + edx - 8], edx
  {Bin this medium block}
  cmp edx, MinimumMediumBlockSize
  jnb dep_0040966C
  ret
  {Align branch target}
  nop
  nop
@LastBlockFedIsFree:
  {Drop the flags}
  mov edx, DropMediumAndLargeFlagsMask
  and edx, [eax - 4]
  {Free block too small to put in a bin?}
  cmp edx, MinimumMediumBlockSize
  jb @DontRemoveLastFed
  {Remove the last fed block from the bin}
  call dep_0040962C
  {Re-read eax and edx}
  mov eax, dep_008FD7E4
  mov edx, DropMediumAndLargeFlagsMask
  and edx, [eax - 4]
@DontRemoveLastFed:
  {Get the number of bytes left in ecx}
  mov ecx, dep_008FD7E8
  {Point eax to the start of the remainder}
  sub eax, ecx
  {edx = total size of the remainder}
  add edx, ecx
  jmp @BinTheRemainder
end;
end.
