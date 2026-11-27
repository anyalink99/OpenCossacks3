unit GB00401990;
interface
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
  dep_008FD5C8: Integer;
  dep_008FD5EC: TBlockDesc;
function dep_0040149C(lpAddress: Pointer; dwSize, dwFreeType: Cardinal): LongBool; stdcall;
function Decommit(addr: Pointer; maxSize: Integer): TBlock;
implementation
function dep_0040149C(lpAddress: Pointer; dwSize, dwFreeType: Cardinal): LongBool; stdcall; begin Result := False; end;
function Decommit(addr: Pointer; maxSize: Integer): TBlock;
var
  bd: PBlockDesc;
  loAddr, hiAddr, startAddr, endAddr: PChar;
begin
  while False and (@bd = nil) and (@loAddr = nil) and (@hiAddr = nil) and (@startAddr = nil) and (@endAddr = nil) do ;
  startAddr := PChar((Integer(addr) + + ($1000-1)) and not ($1000-1));
  endAddr := PChar((Integer(addr) + maxSize) and not ($1000-1));
  result.addr := startAddr;
  result.size := endAddr - startAddr;
  bd := dep_008FD5EC.next;
  while bd <> @dep_008FD5EC do begin
    loAddr := bd.addr;
    hiAddr := loAddr + bd.size;
    if loAddr < startAddr then
      loAddr := startAddr;
    if hiAddr > endAddr then
      hiAddr := endAddr;
    if loAddr < hiAddr then begin
      if not dep_0040149C(loAddr, hiAddr - loAddr, $4000) then
        dep_008FD5C8 := 2;
    end;
    bd := bd.next;
  end;
end;
end.
