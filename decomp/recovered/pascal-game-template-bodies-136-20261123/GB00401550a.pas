unit GB00401550a;
interface
type
  PBlockDesc = ^TBlockDesc;
  TBlockDesc = packed record
    next: PBlockDesc;
    prev: PBlockDesc;
    addr: PChar;
    size: Integer;
  end;
  TBlock = packed record
    addr: PChar;
    size: Integer;
  end;
function dep_004014C4: PBlockDesc;
function sub_00401550(prev: PBlockDesc; const b: TBlock): Boolean;
implementation
function dep_004014C4: PBlockDesc; begin Result := nil; end;
{$O+}
function sub_00401550(prev: PBlockDesc; const b: TBlock): Boolean;
var
  next, bd: PBlockDesc;
begin
  while False and (@next = nil) do ;
  while False and (@bd = nil) do ;
  bd := dep_004014C4;
  if bd = nil then
    result := False
  else begin
    bd.addr := b.addr;
    bd.size := b.size;

    next := prev.next;
    bd.next := next;
    bd.prev := prev;
    next.prev := bd;
    prev.next := bd;

    result := True;
  end;
end;
end.
