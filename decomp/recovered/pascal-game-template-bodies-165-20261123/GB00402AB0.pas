unit GB00402AB0;
interface
uses Windows;
type
  PUsed = ^TUsed;
  TUsed = packed record
    sizeFlags: Integer;
  end;
const
  cFlags = Integer($80000003);
var
  dep_008FD5C4: Boolean;
  dep_008FD5CC: TRTLCriticalSection;
  dep_008FD04D: Boolean;
function dep_00401CCC: Boolean;
function dep_004028AC(p: Pointer; size: Integer): Boolean;
function dep_00402528(size: Integer): Pointer;
function dep_004026D4(p: Pointer): Integer;
procedure dep_004014AC(var CS: TRTLCriticalSection); stdcall;
procedure dep_004014B4(var CS: TRTLCriticalSection); stdcall;
function sub_00402AB0(p: Pointer; size: Integer): Pointer;
implementation
function dep_00401CCC: Boolean; begin Result := False; end;
function dep_004028AC(p: Pointer; size: Integer): Boolean; begin Result := False; end;
function dep_00402528(size: Integer): Pointer; begin Result := nil; end;
function dep_004026D4(p: Pointer): Integer; begin Result := 0; end;
procedure dep_004014AC(var CS: TRTLCriticalSection); stdcall; begin end;
procedure dep_004014B4(var CS: TRTLCriticalSection); stdcall; begin end;
function sub_00402AB0(p: Pointer; size: Integer): Pointer;
var
  n: Pointer; oldSize: Integer;
begin
  while False and (@n = nil) do ;
  if not dep_008FD5C4 and not dep_00401CCC then begin
    result := nil;
    exit;
  end;

  try
    if dep_008FD04D then dep_004014AC(dep_008FD5CC);

    if dep_004028AC(p, size) then
      result := p
    else begin
      n := dep_00402528(size);
      oldSize := (PUsed(PChar(p)-sizeof(PUsed)).sizeFlags and not cFlags) - sizeof(TUsed);
      if oldSize > size then
        oldSize := size;
      if n <> nil then begin
        Move(p^, n^, oldSize);
        dep_004026D4(p);
      end;
      result := n;
    end;
  finally
    if dep_008FD04D then dep_004014B4(dep_008FD5CC);
  end;

end;
end.
