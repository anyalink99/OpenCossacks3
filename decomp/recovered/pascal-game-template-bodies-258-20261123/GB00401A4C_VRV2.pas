{$H+,I-,R-,O+,W-}
unit GB00401A4C_VRV2;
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
function dep_004018D0(addr: Pointer; minSize: Integer): TBlock;
procedure dep_004015AC(bd: PBlockDesc);
function dep_0040172C(minSize: Integer): TBlock;
function dep_004015E0(prev: PBlockDesc; const b: TBlock) : TBlock;
function dep_00401808(addr: Pointer; maxSize: Integer): TBlock;
function GetCommitted(minSize: Integer): TBlock;
implementation
function dep_004018D0(addr: Pointer; minSize: Integer): TBlock; begin end;
procedure dep_004015AC(bd: PBlockDesc); begin end;
function dep_0040172C(minSize: Integer): TBlock; begin end;
function dep_004015E0(prev: PBlockDesc; const b: TBlock) : TBlock; begin end;
function dep_00401808(addr: Pointer; maxSize: Integer): TBlock; begin end;
function GetCommitted(minSize: Integer): TBlock;
// Get a block of committed memory.
// Returns a committed memory block, possibly much bigger than requested.
// Will return a block with a nil addr on failure.
var
  bd: PBlockDesc;
begin
  minSize := (minSize + (cCommitAlign-1)) and not (cCommitAlign-1);
  repeat
    bd := dep_008FD5FC.next;
    while bd <> @dep_008FD5FC do begin
      if bd.size >= minSize then begin
        result := dep_004018D0(bd.addr, minSize);
        if result.addr = nil then
          exit;
        Inc(bd.addr, result.size);
        Dec(bd.size, result.size);
        if bd.size = 0 then
          dep_004015AC(bd);
        exit;
      end;
      bd := bd.next;
    end;
    result := dep_0040172C(minSize);
    if result.addr = nil then
      exit;
    if dep_004015E0(@dep_008FD5FC, result).addr = nil then begin
      dep_00401808(result.addr, result.size);
      result.addr := nil;
      exit;
    end;
  until False;
end;
end.
