unit GB004026D4;
interface
type
  PFree = ^TFree;
  TFree = packed record
    prev: PFree;
    next: PFree;
    size: Integer;
  end;
  PUsed = ^TUsed;
  TUsed = packed record
    sizeFlags: Integer;
  end;
  TCS = record A: array[0..5] of Integer; end;
const
  cAlign        = 4;
  cThisUsedFlag = 2;
  cPrevFreeFlag = 1;
  cFillerFlag   = Integer($80000000);
  cFlags        = cThisUsedFlag or cPrevFreeFlag or cFillerFlag;
  cSmallSize    = 4*1024;
  cDecommitMin  = 15*1024;
  cHeapOk = 0; cCantInit = 8; cBadUsedBlock = 9; cBadPrevBlock = 10; cBadNextBlock = 11;
var
  dep_008FD5C8: Integer;
  dep_008FD5C4: Boolean;
  dep_008FD04D: Boolean;
  dep_008FD5CC: TCS;
  dep_008FD5B4: Integer;
  dep_008FD5B8: Integer;
  dep_008FD620: PChar;
  dep_008FD61C: Integer;
function dep_00401CCC: Boolean;
procedure dep_004014AC(var CS: TCS); stdcall;
procedure dep_004014B4(var CS: TCS); stdcall;
procedure dep_00401EA4(f: PFree);
procedure dep_00402270;
procedure dep_00402178(a: Pointer; size: Integer);
function sub_004026D4(p: Pointer): Integer;
implementation
function dep_00401CCC: Boolean; begin Result := False; end;
procedure dep_004014AC(var CS: TCS); stdcall; begin end;
procedure dep_004014B4(var CS: TCS); stdcall; begin end;
procedure dep_00401EA4(f: PFree); begin end;
procedure dep_00402270; begin end;
procedure dep_00402178(a: Pointer; size: Integer); begin end;
function sub_004026D4(p: Pointer): Integer;
// Deallocate memory block.
label
  abort;
var
  u, n : PUsed;
  f : PFree;
  prevSize, nextSize, size : Integer;
  RA: Integer absolute Result;
  uA: Pointer absolute u;
  nA: Pointer absolute n;
  fA: Pointer absolute f;
begin
  dep_008FD5C8 := cHeapOk;

  if not dep_008FD5C4 and not dep_00401CCC then begin
    dep_008FD5C8 := cCantInit;
    result := cCantInit;
    exit;
  end;

  try
    if dep_008FD04D then dep_004014AC(dep_008FD5CC);

    u := p;
    u := PUsed(PChar(u) - sizeof(TUsed)); { inv: u = address of allocated block being freed }
    size := u.sizeFlags;
    { inv: size = SET(block size) + [block flags] }

    { validate that the interpretation of this block as a used block is correct }
    if (size and cThisUsedFlag) = 0 then begin
      dep_008FD5C8 := cBadUsedBlock;
      goto abort;
    end;

    { inv: the memory block addressed by 'u' and 'p' is an allocated block }

    Dec(dep_008FD5B4);
    Dec(dep_008FD5B8,size and not cFlags - sizeof(TUsed));

    if (size and cPrevFreeFlag) <> 0 then begin
      { previous block is free, coalesce }
      prevSize := PFree(PChar(u)-sizeof(TFree)).size;
      if (prevSize < sizeof(TFree)) or ((prevSize and cFlags) <> 0) then begin
        dep_008FD5C8 := cBadPrevBlock;
        goto abort;
      end;

      f := PFree(PChar(u) - prevSize);
      if f^.size <> prevSize then begin
        dep_008FD5C8 := cBadPrevBlock;
        goto abort;
      end;

      inc(size, prevSize);
      u := PUsed(f);
      dep_00401EA4(f);
    end;

    size := size and not cFlags;
    { inv: size = block size }

    n := PUsed(PChar(u) + size);
    { inv: n = block following the block to free }

    if PChar(n) = dep_008FD620 then begin
      { inv: u = last block allocated }
      dec(dep_008FD620, size);
      inc(dep_008FD61C, size);
      if dep_008FD61C > cDecommitMin then
        dep_00402270;
      result := cHeapOk;
      exit;
    end;

    if (n.sizeFlags and cThisUsedFlag) <> 0 then begin
      { inv: n is a used block }
      if (n.sizeFlags and not cFlags) < sizeof(TUsed) then begin
        dep_008FD5C8 := cBadNextBlock;
        goto abort;
      end;
      n.sizeFlags := n.sizeFlags or cPrevFreeFlag
    end else begin
      { inv: block u & n are both free; coalesce }
      f := PFree(n);
      if (f.next = nil) or (f.prev = nil) or (f.size < sizeof(TFree)) then begin
        dep_008FD5C8 := cBadNextBlock;
        goto abort;
      end;
      nextSize := f.size;
      inc(size, nextSize);
      dep_00401EA4(f);
      { inv: last block (which was free) is not on free list }
    end;

    dep_00402178(u, size);
abort:
    result := dep_008FD5C8;
  finally
    if dep_008FD04D then dep_004014B4(dep_008FD5CC);
  end;
end;
end.
