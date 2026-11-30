{$H+,I-,R-,O+,W-}
unit GB004015AC_VRV1;
interface
type
  PBlockDesc = ^TBlockDesc;
  TBlockDesc = packed record
    next: PBlockDesc;
    prev: PBlockDesc;
    addr: PChar;
    size: Integer;
  end;
var
  dep_008FD5E8: PBlockDesc;
procedure DeleteBlock(bd: PBlockDesc);
implementation
procedure DeleteBlock(bd: PBlockDesc);
var
  prev, next: PBlockDesc;
begin
  prev := bd.prev;
  next := bd.next;
  prev.next := next;
  next.prev := prev;
  bd.next := dep_008FD5E8;
  dep_008FD5E8 := bd;
end;
end.
