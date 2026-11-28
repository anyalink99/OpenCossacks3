unit GB00402528;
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
TSmallTab = array [3 .. 1024] of PFree;
TCS = record A: array[0..5] of Integer; end;
function sub_00402528(size: Integer): Pointer;
function dep_00401CCC: Boolean;
function dep_004023E0(size: Integer): Pointer;
procedure dep_004014AC(var CS: TCS); stdcall;
procedure dep_004014B4(var CS: TCS); stdcall;
var
  dep_008FD5C4: Boolean;
  dep_008FD04D: Boolean;
  dep_008FD5CC: TCS;
  dep_008FD624: ^TSmallTab;
  dep_008FD61C: Integer;
  dep_008FD620: PChar;
  dep_008FD5B4: Integer;
  dep_008FD5B8: Integer;
implementation
function dep_00401CCC: Boolean; begin Result := False; end;
function dep_004023E0(size: Integer): Pointer; begin Result := nil; end;
procedure dep_004014AC(var CS: TCS); stdcall; begin end;
procedure dep_004014B4(var CS: TCS); stdcall; begin end;
function sub_00402528(size: Integer): Pointer;
var
  f, prev, next: PFree;
  u: PUsed;
begin
  if (not dep_008FD5C4 and not dep_00401CCC) or
    (size > (High(size) - (sizeof(TUsed) + 3))) then
  begin
    result := nil;
    exit;
  end;
  try
    while False and ((@f = nil) or (@prev = nil) or (@next = nil) or (@u = nil)) do ;
    if dep_008FD04D then dep_004014AC(dep_008FD5CC);
    Inc(size, sizeof(TUsed) + 3);
    size := size and not 3;
    if size < sizeof(TFree) then
      size := sizeof(TFree);
    if size <= 4096 then begin
      f := dep_008FD624[size div 4];
      if f <> nil then begin
        u := PUsed(PChar(f) + size);
        u.sizeFlags := u.sizeFlags and not 1;
        next := f.next;
        if next = f then
          dep_008FD624[size div 4] := nil
        else begin
          dep_008FD624[size div 4] := next;
          prev := f.prev;
          prev.next := next;
          next.prev := prev;
        end;
        u := PUsed(f);
        u.sizeFlags := f.size or 2;
        result := PChar(u) + sizeof(TUsed);
        Inc(dep_008FD5B4);
        Inc(dep_008FD5B8, size - sizeof(TUsed));
        exit;
      end;
    end;
    if size <= dep_008FD61C then begin
      Dec(dep_008FD61C, size);
      if dep_008FD61C < sizeof(TFree) then begin
        Inc(size, dep_008FD61C);
        dep_008FD61C := 0;
      end;
      u := PUsed(dep_008FD620);
      Inc(dep_008FD620, size);
      u.sizeFlags := size or 2;
      result := PChar(u) + sizeof(TUsed);
      Inc(dep_008FD5B4);
      Inc(dep_008FD5B8, size - sizeof(TUsed));
      exit;
    end;
    result := dep_004023E0(size);
  finally
    if dep_008FD04D then dep_004014B4(dep_008FD5CC);
  end;
end;
end.
