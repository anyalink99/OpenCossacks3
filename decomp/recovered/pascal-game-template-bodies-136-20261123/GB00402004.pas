unit GB00402004;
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
const
  cThisUsedFlag = 2;
  cPrevFreeFlag = 1;
  cFillerFlag   = Integer($80000000);
  cFlags        = cThisUsedFlag or cPrevFreeFlag or cFillerFlag;
  cBadFiller1 = 4; cBadFiller2 = 5; cBadFiller3 = 6;
var
  dep_008FD5C8: Integer;
procedure dep_00401EA4(f: PFree);
function sub_00402004(a: PChar): Integer;
implementation
procedure dep_00401EA4(f: PFree); begin end;
function sub_00402004(a: PChar): Integer;
var
  sizeFlags : Integer;
  freeSize  : Integer;
  f : PFree;
begin
  while False and (@f = nil) do ;
  sizeFlags := PUsed(a - sizeof(TUsed)).sizeFlags;
  if (sizeFlags and (cThisUsedFlag or cFillerFlag)) <> (cThisUsedFlag or cFillerFlag) then
    dep_008FD5C8 := cBadFiller1;
  result := sizeFlags and not cFlags;
  Dec(a, result);
  if ((PUsed(a).sizeFlags xor sizeFlags) and not cPrevFreeFlag) <> 0 then
    dep_008FD5C8 := cBadFiller2;
  if (PUsed(a).sizeFlags and cPrevFreeFlag) <> 0 then begin
    freeSize := PFree(a - sizeof(TFree)).size;
    f := PFree(a - freeSize);
    if f.size <> freeSize then
      dep_008FD5C8 := cBadFiller3;
    dep_00401EA4(f);
    Inc(result, freeSize);
  end;
end;
end.
