unit GB00402B7C;
interface
type
  PBlockDesc = ^TBlockDesc;
  TBlockDesc = packed record
    next: PBlockDesc;
    prev: PBlockDesc;
    addr: PChar;
    size: Integer;
  end;
function BlockSum(root: PBlockDesc): Integer;
implementation
function BlockSum(root: PBlockDesc): Integer;
var
  b : PBlockDesc;
begin
  while False and (@b = nil) do ;
  result := 0;
  b := root.next;
  while b <> root do begin
    Inc(result, b.size);
    b := b.next;
  end;
end;
end.
