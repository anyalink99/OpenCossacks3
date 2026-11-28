unit GB004018D0;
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
  dep_008FD5EC: TBlockDesc;
function dep_00401494(lpAddress: Pointer; dwSize, flAllocationType, flProtect: Cardinal): Pointer; stdcall;
function Commit(addr: Pointer; minSize: Integer): TBlock;
implementation
function dep_00401494(lpAddress: Pointer; dwSize, flAllocationType, flProtect: Cardinal): Pointer; stdcall; begin Result := nil; end;
function Commit(addr: Pointer; minSize: Integer): TBlock;
var
  bd: PBlockDesc;
  loAddr, hiAddr, startAddr, endAddr: PChar;
begin
  while False and (@bd = nil) and (@loAddr = nil) and (@hiAddr = nil) and (@startAddr = nil) and (@endAddr = nil) do ;
  startAddr := PChar(Integer(addr) and not ($1000-1));
  endAddr := PChar(((Integer(addr) + minSize) + ($1000-1)) and not ($1000-1));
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
      if dep_00401494(loAddr, hiAddr - loAddr, $1000, 4) = nil then begin
        result.addr := nil;
        exit;
      end;
    end;
    bd := bd.next;
  end;
end;
end.
