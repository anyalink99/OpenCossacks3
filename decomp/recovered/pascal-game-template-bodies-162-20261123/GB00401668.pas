unit GB00401668;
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
procedure dep_004015AC(bd: PBlockDesc);
function dep_00401550(prev: PBlockDesc; const b: TBlock): Boolean;
function RemoveBlock(bd: PBlockDesc; const b: TBlock): Boolean;
implementation
procedure dep_004015AC(bd: PBlockDesc); begin end;
function dep_00401550(prev: PBlockDesc; const b: TBlock): Boolean; begin Result := False; end;
function RemoveBlock(bd: PBlockDesc; const b: TBlock): Boolean;
var
  n: TBlock;
  start: PBlockDesc;
begin
  while False and (@bd = nil) do ;
  start := bd;
  repeat
    if (bd.addr <= b.addr) and (bd.addr + bd.size >= b.addr + b.size) then begin
      if bd.addr = b.addr then begin
        Inc(bd.addr, b.size);
        Dec(bd.size, b.size);
        if bd.size = 0 then
          dep_004015AC(bd);
      end else if bd.addr + bd.size = b.addr + b.size then
        Dec(bd.size, b.size)
      else begin
        n.addr := b.addr + b.size;
        n.size := bd.addr + bd.size - n.addr;
        bd.size := b.addr - bd.addr;
        if not dep_00401550(bd, n) then begin
          result := False;
          exit;
        end;
      end;
      result := True;
      exit;
    end;
    bd := bd.next;
  until bd = start;
  result := False;
end;
end.
