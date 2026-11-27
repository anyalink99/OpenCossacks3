unit GB004098EC;
interface
type
TMBI = record
  BaseAddress: Pointer;
  AllocationBase: Pointer;
  AllocationProtect: Cardinal;
  RegionSize: Cardinal;
  State: Cardinal;
  Protect: Cardinal;
  Type_9: Cardinal;
end;
PLargeBlockHeader = ^TLargeBlockHeader;
TLargeBlockHeader = packed record
  PreviousLargeBlockHeader: PLargeBlockHeader;
  NextLargeBlockHeader: PLargeBlockHeader;
  UserAllocatedSize: Cardinal;
  BlockSizeAndFlags: Cardinal;
end;
function sub_004098EC(APointer: Pointer; ANewSize: Cardinal): Pointer;
function dep_0040845C(lpAddress: Pointer; var lpBuffer: TMBI; dwLength: Cardinal): Cardinal; stdcall;
function dep_0040843C(lpvAddress: Pointer; dwSize, flAllocationType, flProtect: Cardinal): Pointer; stdcall;
function dep_00409A38(ASize: Cardinal): Pointer;
function dep_00409D48(APointer: Pointer): Integer;
implementation
const
  BlockHeaderSize = 4;
  LargeBlockHeaderSize = 16;
  DropMediumAndLargeFlagsMask = -16;
  LargeBlockGranularity = 65536;
  MaximumMediumBlockSize = $40A30;
  LargeBlockIsSegmented = 8;
function dep_0040845C(lpAddress: Pointer; var lpBuffer: TMBI; dwLength: Cardinal): Cardinal; stdcall; begin Result := 0; end;
function dep_0040843C(lpvAddress: Pointer; dwSize, flAllocationType, flProtect: Cardinal): Pointer; stdcall; begin Result := nil; end;
function dep_00409A38(ASize: Cardinal): Pointer; begin Result := nil; end;
function dep_00409D48(APointer: Pointer): Integer; begin Result := 0; end;
function sub_004098EC(APointer: Pointer; ANewSize: Cardinal): Pointer;
var
  LOldAvailableSize, LBlockHeader, LOldUserSize, LMinimumUpsize,
    LNewAllocSize, LNewSegmentSize: Cardinal;
  LNextSegmentPointer: Pointer;
  LMemInfo: TMBI;
begin
  LBlockHeader := PCardinal(Cardinal(APointer) - BlockHeaderSize)^;
  LOldAvailableSize := (LBlockHeader and DropMediumAndLargeFlagsMask) - (LargeBlockHeaderSize + BlockHeaderSize);
  if ANewSize > LOldAvailableSize then
  begin
    LMinimumUpsize := LOldAvailableSize + (LOldAvailableSize shr 2);
    if ANewSize < LMinimumUpsize then
      LNewAllocSize := LMinimumUpsize
    else
      LNewAllocSize := ANewSize;
    LNextSegmentPointer := Pointer(Cardinal(APointer) - LargeBlockHeaderSize + (LBlockHeader and DropMediumAndLargeFlagsMask));
    dep_0040845C(LNextSegmentPointer, LMemInfo, SizeOf(LMemInfo));
    if (LMemInfo.State = $10000) then
    begin
      LMemInfo.RegionSize := LMemInfo.RegionSize and -LargeBlockGranularity;
      if (LMemInfo.RegionSize > (ANewSize - LOldAvailableSize)) then
      begin
        LNewSegmentSize := (LNewAllocSize - LOldAvailableSize + LargeBlockGranularity - 1)
          and -LargeBlockGranularity;
        if LNewSegmentSize > LMemInfo.RegionSize then
          LNewSegmentSize := LMemInfo.RegionSize;
        if (dep_0040843C(LNextSegmentPointer, LNewSegmentSize, $2000, 4) <> nil)
          and (dep_0040843C(LNextSegmentPointer, LNewSegmentSize, $1000, 4) <> nil) then
        begin
          PLargeBlockHeader(Cardinal(APointer) - LargeBlockHeaderSize).UserAllocatedSize := ANewSize;
          PLargeBlockHeader(Cardinal(APointer) - LargeBlockHeaderSize).BlockSizeAndFlags :=
            (PLargeBlockHeader(Cardinal(APointer) - LargeBlockHeaderSize).BlockSizeAndFlags + LNewSegmentSize)
            or LargeBlockIsSegmented;
          Result := APointer;
          exit;
        end;
      end;
    end;
    Result := dep_00409A38(LNewAllocSize);
    if Result <> nil then
    begin
      if LNewAllocSize > (MaximumMediumBlockSize - BlockHeaderSize) then
        PLargeBlockHeader(Cardinal(Result) - LargeBlockHeaderSize).UserAllocatedSize := ANewSize;
      LOldUserSize := PLargeBlockHeader(Cardinal(APointer) - LargeBlockHeaderSize).UserAllocatedSize;
      Move(APointer^, Result^, LOldUserSize);
      dep_00409D48(APointer);
    end;
  end
  else
  begin
    if ANewSize >= (LOldAvailableSize shr 1) then
    begin
      Result := APointer;
      PLargeBlockHeader(Cardinal(APointer) - LargeBlockHeaderSize).UserAllocatedSize := ANewSize;
    end
    else
    begin
      Result := dep_00409A38(ANewSize);
      if Result <> nil then
      begin
        if ANewSize > (MaximumMediumBlockSize - BlockHeaderSize) then
          PLargeBlockHeader(Cardinal(APointer) - LargeBlockHeaderSize).UserAllocatedSize := ANewSize;
        Move(APointer^, Result^, ANewSize);
        dep_00409D48(APointer);
      end;
    end;
  end;
end;
end.
