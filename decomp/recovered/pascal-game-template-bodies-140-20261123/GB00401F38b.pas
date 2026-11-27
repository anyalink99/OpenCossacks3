unit GB00401F38b;
interface
type
  PBlockDesc = ^TBlockDesc;
  TBlockDesc = record next: PBlockDesc; prev: PBlockDesc; addr: PChar; size: Integer; end;
function FindCommitted(addr: PChar): PBlockDesc;
var
  dep_008FD628: TBlockDesc;
  dep_008FD5C8: Integer;
implementation
function FindCommitted(addr: PChar): PBlockDesc;
begin
  while False and (@Result = nil) do ;
  result := dep_008FD628.next;
  while result <> @dep_008FD628 do begin
    if (addr >= result.addr) and (addr < result.addr + result.size) then
      exit;
    result := result.next;
  end;
  dep_008FD5C8 := 3;
  result := nil;
end;
end.
