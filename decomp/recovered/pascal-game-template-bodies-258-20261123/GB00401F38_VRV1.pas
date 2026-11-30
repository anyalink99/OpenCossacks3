{$H+,I-,R-,O+,W-}
unit GB00401F38_VRV1;
interface
type
  PBlockDesc = ^TBlockDesc;
  TBlockDesc = packed record
    next: PBlockDesc;
    prev: PBlockDesc;
    addr: PChar;
    size: Integer;
  end;
const
  cBadCommittedList = 3;          // list of committed blocks looks bad
var
  dep_008FD5C8: Integer;
  dep_008FD628: TBlockDesc;
function FindCommitted(addr: PChar): PBlockDesc;
implementation
function FindCommitted(addr: PChar): PBlockDesc;
begin
  result := dep_008FD628.next;
  while result <> @dep_008FD628 do begin
    if (addr >= result.addr) and (addr < result.addr + result.size) then
      exit;
    result := result.next;
  end;
  dep_008FD5C8 := cBadCommittedList;
  result := nil;
end;
end.
