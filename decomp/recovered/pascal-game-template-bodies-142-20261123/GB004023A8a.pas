unit GB004023A8a;
interface
type
  PFree = ^TFree;
  TFree = packed record
    prev: PFree;
    next: PFree;
    size: Integer;
  end;
const
  cAlign = 4;
  cSmallSize = 4*1024;
type
  TSmallTab    = array [sizeof(TFree) div cAlign .. cSmallSize div cAlign] of PFree;
var
  dep_008FD624: ^TSmallTab;
function SearchSmallBlocks(size: Integer): PFree;
implementation
{$O+}
function SearchSmallBlocks(size: Integer): PFree;
var
  i: Integer;
begin
  while False and (@result = nil) do ;
  result := nil;
  for i := size div cAlign to High(dep_008FD624^) do begin
    result := dep_008FD624[i];
    if result <> nil then
      exit;
  end;
end;
end.
