unit GB00402BA0;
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
  PBlockDesc = ^TBlockDesc;
  TBlockDesc = packed record
    next: PBlockDesc;
    prev: PBlockDesc;
    addr: PChar;
    size: Integer;
  end;
  THeapStatus = record
    TotalAddrSpace: Cardinal;
    TotalUncommitted: Cardinal;
    TotalCommitted: Cardinal;
    TotalAllocated: Cardinal;
    TotalFree: Cardinal;
    FreeSmall: Cardinal;
    FreeBig: Cardinal;
    Unused: Cardinal;
    Overhead: Cardinal;
    HeapErrorCode: Cardinal;
  end;
  TCS = record A: array[0..5] of Integer; end;
const
  cAlign        = 4;
  cThisUsedFlag = 2;
  cPrevFreeFlag = 1;
  cFillerFlag   = Integer($80000000);
  cFlags        = cThisUsedFlag or cPrevFreeFlag or cFillerFlag;
  cSmallSize    = 4*1024;
  cHeapOk = 0; cBadCurAlloc = 7; cBadUsedBlock = 9; cBadNextBlock = 11; cBadFreeList = 12; cBadFreeBlock = 13; cBadBalance = 14;
type
  TSmallTab    = array [sizeof(TFree) div cAlign .. cSmallSize div cAlign] of PFree;
var
  dep_008FD5C8: Integer;
  dep_008FD5C4: Boolean;
  dep_008FD04D: Boolean;
  dep_008FD5CC: TCS;
  dep_008FD5EC: TBlockDesc;
  dep_008FD5FC: TBlockDesc;
  dep_008FD628: TBlockDesc;
  dep_008FD60C: TFree;
  dep_008FD61C: Integer;
  dep_008FD620: PChar;
  dep_008FD624: ^TSmallTab;
procedure dep_004014AC(var CS: TCS); stdcall;
procedure dep_004014B4(var CS: TCS); stdcall;
function dep_00402B7C(root: PBlockDesc): Integer;
function sub_00402BA0: THeapStatus;
implementation
procedure dep_004014AC(var CS: TCS); stdcall; begin end;
procedure dep_004014B4(var CS: TCS); stdcall; begin end;
function dep_00402B7C(root: PBlockDesc): Integer; begin Result := 0; end;
function sub_00402BA0: THeapStatus;
label L0, L1, L2, L3;
var
  size, freeSize, userSize: Cardinal;
  f: PFree;
  a, e: PChar;
  i: Integer;
  b: PBlockDesc;
  prevFree: Boolean;
  A1: Cardinal absolute freeSize;
  A2: Cardinal absolute userSize;
  A3: Pointer absolute f;
  A4: Pointer absolute a;
  A5: Pointer absolute e;
  A6: Pointer absolute b;
begin

  result.TotalAddrSpace   := 0;
  result.TotalUncommitted := 0;
  result.TotalCommitted   := 0;
  result.TotalAllocated   := 0;
  result.TotalFree        := 0;
  result.FreeSmall        := 0;
  result.FreeBig          := 0;
  result.Unused           := 0;
  result.Overhead         := 0;
  result.HeapErrorCode    := cHeapOk;

  if not dep_008FD5C4 then exit;

  try
    if dep_008FD04D then dep_004014AC(dep_008FD5CC);

    result.totalAddrSpace   := dep_00402B7C(@dep_008FD5EC);
    result.totalUncommitted := dep_00402B7C(@dep_008FD5FC);
    result.totalCommitted   := dep_00402B7C(@dep_008FD628);

    size := 0;
    for i := Low(dep_008FD624^) to High(dep_008FD624^) do begin
      f := dep_008FD624[i];
      if f <> nil then begin
        repeat
          Inc(size, f.size);
          if (f.prev.next <> f) or (f.next.prev <> f) or (f.size < sizeof(TFree)) then begin
            dep_008FD5C8 := cBadFreeList;
            break;
          end;
          f := f.next;
        until f = dep_008FD624[i];
      end;
    end;
    result.freeSmall := size;

    size := 0;
    f := dep_008FD60C.next;
    while f <> @dep_008FD60C do begin
      if (f.prev.next <> f) or (f.next.prev <> f) or (f.size < sizeof(TFree)) then begin
        dep_008FD5C8 := cBadFreeList;
        break;
      end;
      Inc(size, f.size);
      f := f.next;
    end;
    result.freeBig := size;

    result.unused := dep_008FD61C;
    result.totalFree := result.freeSmall + result.freeBig + result.unused;

    freeSize := 0;
    userSize := 0;
    result.overhead := 0;

    b := dep_008FD628.next;
    prevFree := False;
    while b <> @dep_008FD628 do begin
      a := b.addr;
      e := a + b.size;
      while a < e do begin
        if (a = dep_008FD620) and (dep_008FD61C > 0) then begin
          size := dep_008FD61C;
          Inc(freeSize, size);
          if prevFree then
            dep_008FD5C8 := cBadCurAlloc;
          prevFree := False;
        end else begin
          if prevFree <> ((PUsed(a).sizeFlags and cPrevFreeFlag) <> 0) then
            dep_008FD5C8 := cBadNextBlock;
          if False then goto L0;
          L0: if (PUsed(a).sizeFlags and cThisUsedFlag) = 0 then begin
            if False then goto L1;
            L1: f := PFree(a);
            if (f.prev.next <> f) or (f.next.prev <> f) or (f.size < sizeof(TFree)) then
              dep_008FD5C8 := cBadFreeBlock;
            size := f.size;
            Inc(freeSize, size);
            prevFree := True;
          end else begin
            if False then goto L2;
            L2: size := PUsed(a).sizeFlags and not cFlags;
            if False then goto L3;
            L3: if (PUsed(a).sizeFlags and cFillerFlag) <> 0 then begin
              Inc(result.overhead, size);
              if (a > b.addr) and (a + size < e) then
                dep_008FD5C8 := cBadUsedBlock;
          end else begin
            Inc(userSize, size-sizeof(TUsed));
            Inc(result.overhead, sizeof(TUsed));
          end;
          prevFree := False;
        end;
      end;
      Inc(a, size);
      end;
      b := b.next;
    end;
    if result.totalFree <> freeSize then
      dep_008FD5C8 := cBadBalance;

    result.totalAllocated := userSize;
    result.HeapErrorCode := dep_008FD5C8;
  finally
    if dep_008FD04D then dep_004014B4(dep_008FD5CC);
  end;
end;

end.
