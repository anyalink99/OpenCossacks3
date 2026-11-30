{$H+,I-,R-,O+,W-}
unit GB00401808_U71;
interface
const
  MEM_RELEASE  = $8000;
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
  cReleaseErr       = 1;          // operating system returned an error when we released
var
  dep_008FD5C8 : Integer;
  dep_008FD5EC: TBlockDesc;
function dep_0040149C(lpAddress: Pointer; dwSize, dwFreeType: DWORD): BOOL; stdcall;
procedure dep_004015AC(bd: PBlockDesc);
function FreeSpace(addr: Pointer; maxSize: Integer): TBlock;
implementation
function dep_0040149C(lpAddress: Pointer; dwSize, dwFreeType: DWORD): BOOL; stdcall;
begin
end;
procedure dep_004015AC(bd: PBlockDesc);
begin
end;
function FreeSpace(addr: Pointer; maxSize: Integer): TBlock;
// Free at most maxSize bytes of address space at addr.
// Returns the block that was actually freed.
var
  bd, bdNext: PBlockDesc;
  minAddr, maxAddr, startAddr, endAddr: PChar;
begin
  minAddr := PChar($FFFFFFFF);
  maxAddr := nil;
  startAddr := addr;
  endAddr   := startAddr + maxSize;
  bd := dep_008FD5EC.next;
  while bd <> @dep_008FD5EC do begin
    bdNext := bd.next;
    if (bd.addr >= startAddr) and (bd.addr + bd.size <= endAddr) then begin
      if minAddr > bd.addr then
        minAddr := bd.addr;
      if maxAddr < bd.addr + bd.size then
        maxAddr := bd.addr + bd.size;
      if not dep_0040149C(bd.addr, 0, MEM_RELEASE) then
        dep_008FD5C8 := cReleaseErr;
      dep_004015AC(bd);
    end;
    bd := bdNext;
  end;
  result.addr := nil;
  if maxAddr <> nil then begin
    result.addr := minAddr;
    result.size := maxAddr - minAddr;
  end;
end;
end.
