unit GB004020BC;
interface
type
  TBlock = packed record
    addr: PChar;
    size: Integer;
  end;
  PBlockDesc = ^TBlockDesc;
  TBlockDesc = packed record
    next: PBlockDesc;
    prev: PBlockDesc;
    addr: PChar;
    size: Integer;
  end;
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
function dep_00401F38(addr: PChar): PBlockDesc;
function dep_00401C38(addr: PChar; maxSize: Integer): TBlock;
procedure dep_00401F7C(a: PChar; size: Integer);
procedure dep_00401FDC(a: PChar; size: Integer);
function dep_00401668(bd: PBlockDesc; const b: TBlock): Boolean;
function DecommitFree(a: PChar; size: Integer): Boolean;
implementation
function dep_00401F38(addr: PChar): PBlockDesc; begin Result := nil; end;
function dep_00401C38(addr: PChar; maxSize: Integer): TBlock; begin Result.addr := nil; end;
procedure dep_00401F7C(a: PChar; size: Integer); begin end;
procedure dep_00401FDC(a: PChar; size: Integer); begin end;
function dep_00401668(bd: PBlockDesc; const b: TBlock): Boolean; begin Result := False; end;
function DecommitFree(a: PChar; size: Integer): Boolean;
var
  b: TBlock;
  bd: PBlockDesc;
begin
  while False and (@bd = nil) do ;
  Result := False;
  bd := dep_00401F38(a);
  if bd = nil then Exit;
  if bd.addr + bd.size - (a + size) <= sizeof(TFree) then
    size := bd.addr + bd.size - a;

  if a - bd.addr < sizeof(TFree) then
    b := dep_00401C38(bd.addr, size + (a - bd.addr))
  else
    b := dep_00401C38(a + sizeof(TUsed), size - sizeof(TUsed));

  if b.addr <> nil then
  begin
    dep_00401F7C(a, b.addr - a);
    if bd.addr + bd.size > b.addr + b.size then
      dep_00401FDC(b.addr + b.size, a + size - (b.addr + b.size));
    dep_00401668(bd,b);
    result := True;
  end;
end;
end.
