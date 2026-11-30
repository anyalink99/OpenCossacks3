{$H+,I-,R-,O+,W-}
unit GB00401990_VRV1;
interface
const
  MEM_DECOMMIT = $4000;
type
  DWORD = Integer;
  BOOL  = LongBool;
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
const
  cDecommitErr      = 2;          // operating system returned an error when we decommited
  cPageAlign  = 4*1024;
var
  dep_008FD5C8: Integer;
  dep_008FD5EC: TBlockDesc;
function dep_0040149C(lpAddress: Pointer; dwSize, dwFreeType: DWORD): BOOL; stdcall;
function Decommit(addr: Pointer; maxSize: Integer): TBlock;
implementation
function dep_0040149C(lpAddress: Pointer; dwSize, dwFreeType: DWORD): BOOL; stdcall;
begin
end;
function Decommit(addr: Pointer; maxSize: Integer): TBlock;
// Decommits address space.
// Returns the block that was actually decommitted.
var
  bd: PBlockDesc;
  loAddr, hiAddr, startAddr, endAddr: PChar;
begin
  startAddr := PChar((Integer(addr) + + (cPageAlign-1)) and not (cPageAlign-1));
  endAddr := PChar((Integer(addr) + maxSize) and not (cPageAlign-1));
  result.addr := startAddr;
  result.size := endAddr - startAddr;
  bd := dep_008FD5EC.next;
  while bd <> @dep_008FD5EC do begin
    // Decommit the intersection of the block described by bd and [startAddr..endAddr)
    loAddr := bd.addr;
    hiAddr := loAddr + bd.size;
    if loAddr < startAddr then
      loAddr := startAddr;
    if hiAddr > endAddr then
      hiAddr := endAddr;
    if loAddr < hiAddr then begin
      if not dep_0040149C(loAddr, hiAddr - loAddr, MEM_DECOMMIT) then
        dep_008FD5C8 := cDecommitErr;
    end;
    bd := bd.next;
  end;
end;
end.
