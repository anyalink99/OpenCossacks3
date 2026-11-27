unit GB0040A340;
interface
type
  TChunkStatus = (csUnallocated, csAllocated, csReserved, csSysAllocated, csSysReserved);
  TMemoryMap = array[0..65535] of TChunkStatus;
  PMediumBlockPoolHeader = ^TMediumBlockPoolHeader;
  TMediumBlockPoolHeader = packed record
    PreviousMediumBlockPoolHeader: PMediumBlockPoolHeader;
    NextMediumBlockPoolHeader: PMediumBlockPoolHeader;
    Reserved1: Cardinal;
    FirstMediumBlockSizeAndFlags: Cardinal;
  end;
  PLargeBlockHeader = ^TLargeBlockHeader;
  TLargeBlockHeader = packed record
    PreviousLargeBlockHeader: PLargeBlockHeader;
    NextLargeBlockHeader: PLargeBlockHeader;
    UserAllocatedSize: Cardinal;
    BlockSizeAndFlags: Cardinal;
  end;
  TMemoryBasicInformation = record
    BaseAddress: Pointer;
    AllocationBase: Pointer;
    AllocationProtect: Cardinal;
    RegionSize: Cardinal;
    State: Cardinal;
    Protect: Cardinal;
    Type_9: Cardinal;
  end;
const
  MediumBlockPoolSize = 20 * 64 * 1024 - 16;
  DropMediumAndLargeFlagsMask = -16;
  MEM_COMMIT = $1000;
  MEM_RESERVE = $2000;
var
  dep_008FD7D0: TMediumBlockPoolHeader;
  dep_008FD7D4: PMediumBlockPoolHeader;
  dep_008FD7E0: Boolean;
  dep_008FF870: Boolean;
  dep_008FF874: TLargeBlockHeader;
  dep_008FF878: PLargeBlockHeader;
procedure dep_004095F4;
procedure dep_004097B0;
function dep_0040845C(lpAddress: Pointer; var lpBuffer: TMemoryBasicInformation; dwLength: Cardinal): Cardinal; stdcall;
procedure sub_0040A340(var AMemoryMap: TMemoryMap);
implementation
procedure dep_004095F4; begin end;
procedure dep_004097B0; begin end;
function dep_0040845C(lpAddress: Pointer; var lpBuffer: TMemoryBasicInformation; dwLength: Cardinal): Cardinal; stdcall; begin Result := 0; end;
procedure sub_0040A340(var AMemoryMap: TMemoryMap);
var
  LPMediumBlockPoolHeader: PMediumBlockPoolHeader;
  LPLargeBlock: PLargeBlockHeader;
  LInd, LChunkIndex, LNextChunk, LLargeBlockSize: Cardinal;
  LMBI: TMemoryBasicInformation;
begin
  FillChar(AMemoryMap, SizeOf(AMemoryMap), Ord(csUnallocated));
  dep_004095F4;
  LPMediumBlockPoolHeader := dep_008FD7D4;
  while LPMediumBlockPoolHeader <> @dep_008FD7D0 do
  begin
    LChunkIndex := Cardinal(LPMediumBlockPoolHeader) shr 16;
    for LInd := 0 to (MediumBlockPoolSize - 1) shr 16 do
    begin
      if (LChunkIndex + LInd) > High(AMemoryMap) then
        Break;
      AMemoryMap[LChunkIndex + LInd] := csAllocated;
    end;
    LPMediumBlockPoolHeader := LPMediumBlockPoolHeader.NextMediumBlockPoolHeader;
  end;
  dep_008FD7E0 := False;
  dep_004097B0;
  LPLargeBlock := dep_008FF878;
  while LPLargeBlock <> @dep_008FF874 do
  begin
    LChunkIndex := Cardinal(LPLargeBlock) shr 16;
    LLargeBlockSize := LPLargeBlock.BlockSizeAndFlags and DropMediumAndLargeFlagsMask;
    for LInd := 0 to (LLargeBlockSize - 1) shr 16 do
    begin
      if (LChunkIndex + LInd) > High(AMemoryMap) then
        Break;
      AMemoryMap[LChunkIndex + LInd] := csAllocated;
    end;
    LPLargeBlock := LPLargeBlock.NextLargeBlockHeader;
  end;
  dep_008FF870 := False;
  LInd := 0;
  while LInd <= 65535 do
  begin
    if AMemoryMap[LInd] = csUnallocated then
    begin
      if dep_0040845C(Pointer(LInd * 65536), LMBI, SizeOf(LMBI)) = 0 then
      begin
        FillChar(AMemoryMap[LInd], 65536 - LInd, csSysReserved);
        Break;
      end;
      LNextChunk := (LMBI.RegionSize - 1) shr 16 + LInd + 1;
      if LNextChunk > 65536 then
        LNextChunk := 65536;
      if LMBI.State = MEM_COMMIT then
      begin
        FillChar(AMemoryMap[LInd], LNextChunk - LInd, csSysAllocated);
      end
      else
      begin
        if LMBI.State = MEM_RESERVE then
          FillChar(AMemoryMap[LInd], LNextChunk - LInd, csSysReserved);
      end;
      LInd := LNextChunk;
    end
    else
    begin
      Inc(LInd);
    end;
  end;
end;
end.
