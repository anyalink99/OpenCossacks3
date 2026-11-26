unit GB004097F0;
interface
type
PLargeBlockHeader = ^TLargeBlockHeader;
TLargeBlockHeader = record
  PreviousLargeBlockHeader: PLargeBlockHeader;
  NextLargeBlockHeader: PLargeBlockHeader;
  UserAllocatedSize: Cardinal;
  BlockSizeAndFlags: Cardinal;
end;
var dep_008FF870: Boolean;
var dep_008FF874: PLargeBlockHeader;
var dep_008FF878: PLargeBlockHeader;
function dep_0040843C(lpAddress: Pointer; dwSize, flAllocationType, flProtect: Cardinal): Pointer; stdcall;
procedure dep_004097B0;
function sub_004097F0(ASize: Cardinal): Pointer;
implementation
function dep_0040843C(lpAddress: Pointer; dwSize, flAllocationType, flProtect: Cardinal): Pointer; stdcall; begin Result := nil; end;
procedure dep_004097B0; begin end;
function sub_004097F0(ASize: Cardinal): Pointer;
var
  LLargeUsedBlockSize: Cardinal;
  LOldFirstLargeBlock: PLargeBlockHeader;
begin
  LLargeUsedBlockSize := (ASize + 16 + $10000 - 1 + 4) and -$10000;
  Result := dep_0040843C(nil, LLargeUsedBlockSize, $1000 or $100000, 4);
  if Result <> nil then
  begin
    PLargeBlockHeader(Result).UserAllocatedSize := ASize;
    PLargeBlockHeader(Result).BlockSizeAndFlags := LLargeUsedBlockSize or 4;
    dep_004097B0;
    LOldFirstLargeBlock := dep_008FF878;
    PLargeBlockHeader(Result).PreviousLargeBlockHeader := @dep_008FF874;
    dep_008FF878 := Result;
    PLargeBlockHeader(Result).NextLargeBlockHeader := LOldFirstLargeBlock;
    LOldFirstLargeBlock.PreviousLargeBlockHeader := Result;
    dep_008FF870 := False;
    Inc(PByte(Result), 16);
  end;
end;
end.
