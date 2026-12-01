unit GB00409854_W8A;
{@KEY 00409854} {@SYM FreeLargeBlock} {@NOTE Pascal: FastMM4 FreeLargeBlock (frees a large block, all its VirtualAlloc segments when segmented); the IDR index lists it as the first chunk of the FastFreeMem row 00409D48, whose tail jumps here}
interface
uses Windows;
type
  PLargeBlockHeader = ^TLargeBlockHeader;
  TLargeBlockHeader = packed record
    PreviousLargeBlockHeader: PLargeBlockHeader;
    NextLargeBlockHeader: PLargeBlockHeader;
    Reserved: Cardinal;
    BlockSizeAndFlags: Cardinal;
  end;
var
  {FastMM4 LargeBlocksLocked}
  dep_008FF870: Boolean;
function dep_00408444(lpAddress: Pointer; dwSize, dwFreeType: DWORD): BOOL; stdcall; {kernel32.VirtualFree}
function dep_0040845C(lpAddress: Pointer; var lpBuffer: TMemoryBasicInformation; dwLength: DWORD): DWORD; stdcall; {kernel32.VirtualQuery}
procedure dep_004097B0; {LockLargeBlocks}
function FreeLargeBlock(APointer: Pointer): Integer;
implementation
const
  DropMediumAndLargeFlagsMask = -16;
  LargeBlockIsSegmented = 8;
  LargeBlockHeaderSize = SizeOf(TLargeBlockHeader);
function dep_00408444(lpAddress: Pointer; dwSize, dwFreeType: DWORD): BOOL; begin Result := False; end;
function dep_0040845C(lpAddress: Pointer; var lpBuffer: TMemoryBasicInformation; dwLength: DWORD): DWORD; begin Result := 0; end;
procedure dep_004097B0; begin end;
{Frees a large block, returning 0 on success, -1 otherwise}
function FreeLargeBlock(APointer: Pointer): Integer;
var
  LPreviousLargeBlockHeader, LNextLargeBlockHeader: PLargeBlockHeader;
  LRemainingSize: Cardinal;
  LCurrentSegment: Pointer;
  LMemInfo: TMemoryBasicInformation;
begin
  {Point to the start of the large block}
  APointer := Pointer(Cardinal(APointer) - LargeBlockHeaderSize);
  {Get the previous and next large blocks}
  dep_004097B0;
  LPreviousLargeBlockHeader := PLargeBlockHeader(APointer).PreviousLargeBlockHeader;
  LNextLargeBlockHeader := PLargeBlockHeader(APointer).NextLargeBlockHeader;
  {Is this a large block segment that was allocated via multiple VirtualAlloc calls?}
  if (PLargeBlockHeader(APointer).BlockSizeAndFlags and LargeBlockIsSegmented) = 0 then
  begin
    {Single segment large block: Try to free it}
    if dep_00408444(APointer, 0, MEM_RELEASE) then
      Result := 0
    else
      Result := -1;
  end
  else
  begin
    {The large block is segmented - free all segments}
    LCurrentSegment := APointer;
    LRemainingSize := PLargeBlockHeader(APointer).BlockSizeAndFlags and DropMediumAndLargeFlagsMask;
    Result := 0;
    while True do
    begin
      {Get the size of the current segment}
      dep_0040845C(LCurrentSegment, LMemInfo, SizeOf(LMemInfo));
      {Free the segment}
      if not dep_00408444(LCurrentSegment, 0, MEM_RELEASE) then
      begin
        Result := -1;
        Break;
      end;
      {Done?}
      if Cardinal(LMemInfo.RegionSize) >= LRemainingSize then
        Break;
      {Decrement the remaining size}
      Dec(LRemainingSize, Cardinal(LMemInfo.RegionSize));
      Inc(Cardinal(LCurrentSegment), Cardinal(LMemInfo.RegionSize));
    end;
  end;
  {Success?}
  if Result = 0 then
  begin
    {Remove the large block from the linked list}
    LNextLargeBlockHeader.PreviousLargeBlockHeader := LPreviousLargeBlockHeader;
    LPreviousLargeBlockHeader.NextLargeBlockHeader := LNextLargeBlockHeader;
  end;
  {Unlock the large blocks}
  dep_008FF870 := False;
end;
end.
