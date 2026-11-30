{$H+,I-,R-,O+,W-}
unit GB004018D0_VRV2;
interface
const
  MEM_COMMIT   = $1000;
  PAGE_READWRITE = 4;
  cPageAlign  = 4*1024;
type
  TBlock = packed record
    addr: PChar;
    size: Integer;
  end;
  PBlockDesc = ^TBlockDesc;
  TBlockDesc = packed record
    next: PBlockDesc;
    prev: PBlockDesc;
    addr: PChar;
    size: Integer;
  end;
var
  dep_008FD5EC: TBlockDesc;
function dep_00401494(lpAddress: Pointer; dwSize, flAllocationType, flProtect: Cardinal): Pointer; stdcall;
function Commit(addr: Pointer; minSize: Integer): TBlock;
implementation
function dep_00401494(lpAddress: Pointer; dwSize, flAllocationType, flProtect: Cardinal): Pointer; stdcall; begin Result := nil; end;
function Commit(addr: Pointer; minSize: Integer): TBlock;
// Commits memory.
// Returns the block that was actually committed.
// Will return a block with addr = nil on failure.
var
  bd: PBlockDesc;
  loAddr, hiAddr, startAddr, endAddr: PChar;
begin
  startAddr := PChar(Integer(addr) and not (cPageAlign-1));
  endAddr := PChar(((Integer(addr) + minSize) + (cPageAlign-1)) and not (cPageAlign-1));
  result.addr := startAddr;
  result.size := endAddr - startAddr;
  bd := dep_008FD5EC.next;
  while bd <> @dep_008FD5EC do begin
    // Commit the intersection of the block described by bd and [startAddr..endAddr)
    loAddr := bd.addr;
    hiAddr := loAddr + bd.size;
    if loAddr < startAddr then
      loAddr := startAddr;
    if hiAddr > endAddr then
      hiAddr := endAddr;
    if loAddr < hiAddr then begin
      if dep_00401494(loAddr, hiAddr - loAddr, MEM_COMMIT, PAGE_READWRITE) = nil then begin
        result.addr := nil;
        exit;
      end;
    end;
    bd := bd.next;
  end;
end;
end.
