unit GB00401EA4;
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
type
  TSmallTab    = array [sizeof(TFree) div cAlign .. cSmallSize div cAlign] of PFree;
var
  dep_008FD618: PFree;
  dep_008FD624: ^TSmallTab;
procedure DeleteFree(f: PFree);
implementation
procedure DeleteFree(f: PFree);
var
  n, p: PFree;
  size: Integer;
begin
  while False and ((@n = nil) or (@p = nil)) do ;
  if dep_008FD618 = f then
    dep_008FD618 := f.next;
  n := f.next;
  size := f.size;
  if size <= cSmallSize then begin
    if n = f then
      dep_008FD624[size div cAlign] := nil
    else begin
      dep_008FD624[size div cAlign] := n;
      p := f.prev;
      n.prev := p;
      p.next := n;
    end;
  end else begin
    p := f.prev;
    n.prev := p;
    p.next := n;
  end;
end;
end.
