{$H+,I-,R-,O+,W-}
unit GB004014C4_VRV1;
interface
const
  LMEM_FIXED = 0;
type
  PBlockDesc = ^TBlockDesc;
  TBlockDesc = packed record
    next: PBlockDesc;
    prev: PBlockDesc;
    addr: PChar;
    size: Integer;
  end;
  PBlockDescBlock = ^TBlockDescBlock;
  TBlockDescBlock = packed record
    next: PBlockDescBlock;
    data: array [0..99] of TBlockDesc;
  end;
var
  dep_008FD5E4: PBlockDescBlock;
  dep_008FD5E8: PBlockDesc;
function dep_00401484(flags, size: Integer): Pointer; stdcall;
function GetBlockDesc: PBlockDesc;
implementation
function dep_00401484(flags, size: Integer): Pointer; stdcall;
begin
end;
function GetBlockDesc: PBlockDesc;
// Get a block descriptor.
// Will return nil for failure.
var
  bd:  PBlockDesc;
  bdb: PBlockDescBlock;
  i:   Integer;
begin
  if dep_008FD5E8 = nil then begin
    bdb := dep_00401484(LMEM_FIXED, sizeof(bdb^));
    if bdb = nil then begin
      result := nil;
      exit;
    end;
    bdb.next := dep_008FD5E4;
    dep_008FD5E4 := bdb;
    for i := low(bdb.data) to high(bdb.data) do begin
      bd := @bdb.data[i];
      bd.next := dep_008FD5E8;
      dep_008FD5E8 := bd;
    end;
  end;
  bd := dep_008FD5E8;
  dep_008FD5E8 := bd.next;
  result := bd;
end;
end.
