unit GB00402178;
interface
type
  PFree = ^TFree;
  TFree = packed record
    prev: PFree;
    next: PFree;
    size: Integer;
  end;
const
  cAlign        = 4;
  cSmallSize    = 4*1024;
  cDecommitMin  = 15*1024;
type
  TSmallTab    = array [sizeof(TFree) div cAlign .. cSmallSize div cAlign] of PFree;
var
  dep_008FD618: PFree;
  dep_008FD624: ^TSmallTab;
function dep_004020BC(addr: Pointer; size: Integer): Boolean;
procedure sub_00402178(a: Pointer; size: Integer);
implementation
function dep_004020BC(addr: Pointer; size: Integer): Boolean; begin Result := False; end;
procedure sub_00402178(a: Pointer; size: Integer);
var
  f, n, p: PFree;
begin
  while False and ((@f = nil) or (@n = nil) or (@p = nil)) do ;
  f := PFree(a);
  f.size := size;
  PFree(PChar(f) + size - sizeof(TFree)).size := size;
  if size <= cSmallSize then begin
    n := dep_008FD624[size div cAlign];
    if n = nil then begin
      dep_008FD624[size div cAlign] := f;
      f.next := f;
      f.prev := f;
    end else begin
      p := n.prev;
      f.next := n;
      f.prev := p;
      n.prev := f;
      p.next := f;
    end;
  end else if (size < cDecommitMin) or not dep_004020BC(a, size) then begin
    n := dep_008FD618;
    dep_008FD618 := f;
    p := n.prev;
    f.next := n;
    f.prev := p;
    n.prev := f;
    p.next := f;
  end;
end;
end.
