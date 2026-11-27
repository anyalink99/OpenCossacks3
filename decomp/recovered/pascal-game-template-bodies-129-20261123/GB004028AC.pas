unit GB004028AC;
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
  cAlign        = 4;
  cThisUsedFlag = 2;
  cPrevFreeFlag = 1;
  cFillerFlag   = Integer($80000000);
  cFlags        = cThisUsedFlag or cPrevFreeFlag or cFillerFlag;
var
  dep_008FD5B8: Integer;
  dep_008FD61C: Integer;
  dep_008FD620: PChar;
procedure dep_00401EA4(f: PFree);
procedure dep_00401FB8(a: PChar);
procedure dep_00402270;
procedure dep_00402178(a: Pointer; size: Integer);
function dep_00402374(addr: Pointer; minSize: Integer): Boolean;
function sub_004028AC(p: Pointer; newSize: Integer): Boolean;
implementation
procedure dep_00401EA4(f: PFree); begin end;
procedure dep_00401FB8(a: PChar); begin end;
procedure dep_00402270; begin end;
procedure dep_00402178(a: Pointer; size: Integer); begin end;
function dep_00402374(addr: Pointer; minSize: Integer): Boolean; begin Result := False; end;
function sub_004028AC(p: Pointer; newSize: Integer): Boolean;
var u, n: PUsed; f: PFree; oldSize, blkSize, neededSize: Integer;
begin
  while False and ((@u = nil) or (@n = nil) or (@f = nil)) do ;
  Inc(newSize, sizeof(TUsed)+cAlign-1);
  newSize := newSize and not (cAlign-1);
  if newSize < sizeof(TFree) then
    newSize := sizeof(TFree);
  u := PUsed(PChar(p) - sizeof(TUsed));
  oldSize := u.sizeFlags and not cFlags;
  n := PUsed( PChar(u) + oldSize );
  if newSize = oldSize then
  begin
    Result := True;
    Exit;
  end;
  if newSize < oldSize then begin
    blkSize := oldSize - newSize;
    if PChar(n) = dep_008FD620 then begin
      Dec(dep_008FD620, blkSize);
      Inc(dep_008FD61C, blkSize);
      if dep_008FD61C < sizeof(TFree) then begin
        Inc(dep_008FD620, blkSize);
        Dec(dep_008FD61C, blkSize);
        newSize := oldSize;
      end;
    end else begin
      n := PUsed(PChar(u) + oldSize);
      if n.sizeFlags and cThisUsedFlag = 0 then begin
        f := PFree(n);
        Inc(blkSize, f.size);
        dep_00401EA4(f);
      end;
      if blkSize >= sizeof(TFree) then begin
        n := PUsed(PChar(u) + newSize);
        n.sizeFlags := blkSize or cThisUsedFlag;
        dep_00401FB8(PChar(n) + sizeof(TUsed));
      end else
        newSize := oldSize;
    end;
  end else begin
    repeat
      neededSize := newSize - oldSize;
      if PChar(n) = dep_008FD620 then begin
        if dep_008FD61C >= neededSize then begin
          Dec(dep_008FD61C, neededSize);
          Inc(dep_008FD620, neededSize);
          if dep_008FD61C < sizeof(TFree) then begin
            Inc(dep_008FD620, dep_008FD61C);
            Inc(newSize, dep_008FD61C);
            dep_008FD61C := 0;
          end;
          Inc(dep_008FD5B8, newSize - oldSize);
          u.sizeFlags := newSize or u.sizeFlags and cFlags;
          result := true;
          exit;
        end else begin
          dep_00402270;
          n := PUsed( PChar(u) + oldSize );
        end;
      end;

      if n.sizeFlags and cThisUsedFlag = 0 then begin
        f := PFree(n);
        blkSize := f.size;
        if blkSize < neededSize then begin
          n := PUsed(PChar(n) + blkSize);
          Dec(neededSize, blkSize);
        end else begin
          dep_00401EA4(f);
          Dec(blkSize, neededSize);
          if blkSize >= sizeof(TFree) then
            dep_00402178(PChar(u) + newSize, blkSize)
          else begin
            Inc(newSize, blkSize);
            n := PUsed(PChar(u) + newSize);
            n.sizeFlags := n.sizeFlags and not cPrevFreeFlag;
          end;
          break;
        end;
      end;

      if n.sizeFlags and cFillerFlag <> 0 then begin
        n := PUsed(PChar(n) + n.sizeFlags and not cFlags);
        if dep_00402374(n, neededSize) then begin
          n := PUsed( PChar(u) + oldSize );
          continue;
        end;
      end;

      result := False;
      exit;

    until False;

  end;

  Inc(dep_008FD5B8, newSize - oldSize);
  u.sizeFlags := newSize or u.sizeFlags and cFlags;
  result := True;

end;

end.
