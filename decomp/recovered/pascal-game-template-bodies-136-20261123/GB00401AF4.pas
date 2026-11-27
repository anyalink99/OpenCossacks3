unit GB00401AF4;
interface
type
  PBlockDesc = ^TBlockDesc;
  TBlockDesc = packed record
    next: PBlockDesc;
    prev: PBlockDesc;
    addr: PChar;
    size: Integer;
  end;
  TBlock = packed record
    addr: PChar;
    size: Integer;
  end;
const
  cCommitAlign = 16*1024;
var
  dep_008FD5FC: TBlockDesc;
function dep_00401790(addr: PChar; minSize: Integer): TBlock;
function dep_004015E0(prev: PBlockDesc; const b: TBlock) : TBlock;
function dep_00401808(addr: Pointer; maxSize: Integer): TBlock;
function dep_004018D0(addr: Pointer; minSize: Integer): TBlock;
procedure dep_004015AC(bd: PBlockDesc);
function sub_00401AF4(addr: PChar; minSize: Integer): TBlock;
implementation
function dep_00401790(addr: PChar; minSize: Integer): TBlock; begin end;
function dep_004015E0(prev: PBlockDesc; const b: TBlock) : TBlock; begin end;
function dep_00401808(addr: Pointer; maxSize: Integer): TBlock; begin end;
function dep_004018D0(addr: Pointer; minSize: Integer): TBlock; begin end;
procedure dep_004015AC(bd: PBlockDesc); begin end;
function sub_00401AF4(addr: PChar; minSize: Integer): TBlock;
var
  bd: PBlockDesc;
  b: TBlock;
begin
  while False and (@bd = nil) do ;
  minSize := (minSize + (cCommitAlign-1)) and not (cCommitAlign-1);
  repeat

    bd := dep_008FD5FC.next;
    while (bd <> @dep_008FD5FC) and (bd.addr <> addr) do
      bd := bd.next;

    if bd.addr = addr then begin
      if bd.size >= minSize then
        break;
      b := dep_00401790(bd.addr + bd.size, minSize - bd.size);
      if b.addr <> nil then begin
        if dep_004015E0(@dep_008FD5FC, b).addr <> nil then
          continue
        else begin
          dep_00401808(b.addr, b.size);
          result.addr := nil;
          exit;
        end;
      end;
    end;

    b := dep_00401790(addr, minSize);
    if b.addr = nil then
      break;

    if dep_004015E0(@dep_008FD5FC, b).addr = nil then begin
      dep_00401808(b.addr, b.size);
      result.addr := nil;
      exit;
    end;
  until false;

  if (bd.addr = addr) and (bd.size >= minSize) then begin
    result := dep_004018D0(bd.addr, minSize);
    if result.addr = nil then
      exit;
    Inc(bd.addr, result.size);
    Dec(bd.size, result.size);
    if bd.size = 0 then
      dep_004015AC(bd);
  end else
    result.addr := nil;
end;
end.
