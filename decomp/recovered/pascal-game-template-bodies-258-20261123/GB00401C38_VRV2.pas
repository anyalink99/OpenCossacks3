{$H+,I-,R-,O+,W-}
unit GB00401C38_VRV2;
interface
type
  PBlock = ^TBlock;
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
  cCommitAlign = 16*1024;
var
  dep_008FD5FC: TBlockDesc;
function dep_00401990(addr: Pointer; maxSize: Integer): TBlock;
function dep_004015E0(prev: PBlockDesc; const b: TBlock) : TBlock;
function dep_00401808(addr: Pointer; maxSize: Integer): TBlock;
function dep_00401668(bd: PBlockDesc; const b: TBlock): Boolean;
function FreeCommitted(addr: PChar; maxSize: Integer): TBlock;
implementation
function dep_00401990(addr: Pointer; maxSize: Integer): TBlock; begin end;
function dep_004015E0(prev: PBlockDesc; const b: TBlock) : TBlock; begin end;
function dep_00401808(addr: Pointer; maxSize: Integer): TBlock; begin end;
function dep_00401668(bd: PBlockDesc; const b: TBlock): Boolean; begin Result := False; end;
function FreeCommitted(addr: PChar; maxSize: Integer): TBlock;
// Free at most maxSize bytes of address space at addr.
// Returns the block that was actually freed.
var
  startAddr, endAddr: PChar;
  b: TBlock;
begin
  startAddr := PChar(Integer(addr + (cCommitAlign-1)) and not (cCommitAlign-1));
  endAddr := PChar(Integer(addr + maxSize) and not (cCommitAlign-1));
  if endAddr > startAddr then begin
    result := dep_00401990(startAddr, endAddr - startAddr);
    b := dep_004015E0(@dep_008FD5FC, result);
    if b.addr <> nil then
      b := dep_00401808(b.addr, b.size);
    if b.addr <> nil then
      dep_00401668(@dep_008FD5FC, b);
  end else
    result.addr := nil;
end;
end.
