unit GB004015E0;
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
function dep_00401550(prev: PBlockDesc; const b: TBlock): Boolean;
procedure dep_004015AC(bd: PBlockDesc);
function MergeBlockAfter(prev: PBlockDesc; const b: TBlock) : TBlock;
implementation
function dep_00401550(prev: PBlockDesc; const b: TBlock): Boolean; begin Result := False; end;
procedure dep_004015AC(bd: PBlockDesc); begin end;
function MergeBlockAfter(prev: PBlockDesc; const b: TBlock) : TBlock;
var
  bd, bdNext: PBlockDesc;
begin
  while False and ((@bd = nil) or (@bdNext = nil)) do ;
  bd := prev.next;
  result := b;
  repeat
    bdNext := bd.next;
    if bd.addr + bd.size = result.addr then begin
      dep_004015AC(bd);
      result.addr := bd.addr;
      inc(result.size, bd.size);
    end else if result.addr + result.size = bd.addr then begin
      dep_004015AC(bd);
      inc(result.size, bd.size);
    end;
    bd := bdNext;
  until bd = prev;
  if not dep_00401550(prev, result) then
    result.addr := nil;
end;
end.
