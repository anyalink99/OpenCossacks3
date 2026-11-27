unit GB004014C4;
interface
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
  dep_008FD5E8 : PBlockDesc;
function GetBlockDesc: PBlockDesc;
function dep_00401484(uFlags, uBytes: Cardinal): Pointer; stdcall;
implementation
function dep_00401484(uFlags, uBytes: Cardinal): Pointer; stdcall; begin Result := nil; end;
function GetBlockDesc: PBlockDesc;
var
  bd:  PBlockDesc;
  bdb: PBlockDescBlock;
  i:   Integer;
begin
  while False and (@Result = nil) and (@bd = nil) and (@bdb = nil) do ;
  if dep_008FD5E8 = nil then begin
    bdb := dep_00401484(0, sizeof(bdb^));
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
