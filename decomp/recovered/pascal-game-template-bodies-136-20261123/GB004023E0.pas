unit GB004023E0;
interface
type
  PFree = ^TFree;
  TFree = packed record
    prev: PFree;
    next: PFree;
    size: Integer;
  end;
  TFR = record p: PFree; end;
  PUsed = ^TUsed;
  TUR = record p: PUsed; end;
  TPR = record p: Pointer; end;
  TUsed = packed record
    sizeFlags: Integer;
  end;
const
  cAlign        = 4;
  cThisUsedFlag = 2;
  cPrevFreeFlag = 1;
  cSmallSize    = 4*1024;
var
  dep_008FD5B4: Integer;
  dep_008FD5B8: Integer;
  dep_008FD610: PFree;
  dep_008FD618        : PFree;
  dep_008FD61C     : Integer;
  dep_008FD620     : PChar;
procedure dep_00401EA4(f: PFree);
procedure dep_00402178(a: Pointer; size: Integer);
function dep_004023A8(size: Integer): PFree;
function dep_00402348(minSize: Integer): Boolean;
function sub_004023E0(size: Integer): Pointer;
implementation
procedure dep_00401EA4(f: PFree); begin end;
procedure dep_00402178(a: Pointer; size: Integer); begin end;
function dep_004023A8(size: Integer): PFree; begin Result := nil; end;
function dep_00402348(minSize: Integer): Boolean; begin Result := False; end;
function sub_004023E0(size: Integer): Pointer;
var
  u: PUsed; f:PFree;
  saveSize, rest: Integer;
begin
  while False and (@f = nil) do ;
  while False and (@u = nil) do ;
  while False and (@Result = nil) do ;
  repeat

    f := dep_008FD610;
    if (size <= f.size) then
      break;

    f := dep_008FD618;
    if f.size >= size then
      break;

    saveSize := f.size;
    f.size := size;
    repeat
      f := f.next
    until f.size >= size;
    dep_008FD618.size := saveSize;
    if f <> dep_008FD618 then begin
      dep_008FD618 := f;
      break;
    end;

    if size <= cSmallSize then begin
      f := dep_004023A8(size);
      if f <> nil then
        break;
    end;

    if not dep_00402348(size) then begin
      result := nil;
      exit;
    end;

    if dep_008FD61C >= size then begin
      Dec(dep_008FD61C, size);
      if dep_008FD61C < sizeof(TFree) then begin
        Inc(size, dep_008FD61C);
        dep_008FD61C := 0;
      end;
      u := PUsed(dep_008FD620);
      Inc(dep_008FD620, size);
      u.sizeFlags := size or cThisUsedFlag;
      result := PChar(u) + sizeof(TUsed);
      Inc(dep_008FD5B4);
      Inc(dep_008FD5B8,size - sizeof(TUsed));
      exit;
    end;

  until False;

  dep_00401EA4(f);

  rest := f.size - size;
  if rest >= sizeof(TFree) then begin
    dep_00402178(PChar(f) + size, rest);
  end else begin
    size := f.size;
    if f = dep_008FD618 then
      dep_008FD618 := f.next;
    u := PUsed(PChar(f) + size);
    u.sizeFlags := u.sizeFlags and not cPrevFreeFlag;
  end;

  u := PUsed(f);
  u.sizeFlags := size or cThisUsedFlag;

  result := PChar(u) + sizeof(TUsed);
  Inc(dep_008FD5B4);
  Inc(dep_008FD5B8,size - sizeof(TUsed));

end;
end.
