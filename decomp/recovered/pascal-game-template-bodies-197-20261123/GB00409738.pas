unit GB00409738;
interface
type
  PMediumBlockPoolHeader = ^TMediumBlockPoolHeader;
  TMediumBlockPoolHeader = packed record
    PreviousMediumBlockPoolHeader: PMediumBlockPoolHeader;
    NextMediumBlockPoolHeader: PMediumBlockPoolHeader;
    Reserved1: Cardinal;
    FirstMediumBlockSizeAndFlags: Cardinal;
  end;
const
  MediumBlockPoolSize = 20 * 64 * 1024 - 16;
  MediumBlockPoolHeaderSize = 16;
  BlockHeaderSize = 4;
  IsMediumBlockFlag = 2;
  MEM_COMMIT = $1000;
  PAGE_READWRITE = 4;
var
  dep_008FD7D0: TMediumBlockPoolHeader;
  dep_008FD7E4: Pointer;
  dep_008FD7E8: Cardinal;
procedure dep_004096CC;
function dep_0040843C(lpAddress: Pointer; dwSize, flAllocationType, flProtect: Cardinal): Pointer; stdcall;
function sub_00409738(AFirstBlockSize: Cardinal): Pointer;
implementation
procedure dep_004096CC; begin end;
function dep_0040843C(lpAddress: Pointer; dwSize, flAllocationType, flProtect: Cardinal): Pointer; begin Result := nil; end;
function sub_00409738(AFirstBlockSize: Cardinal): Pointer;
var
  LOldFirstMediumPool: PMediumBlockPoolHeader;
  LNewPool: Pointer;
begin
  dep_004096CC;
  LNewPool := dep_0040843C(nil, MediumBlockPoolSize, MEM_COMMIT, PAGE_READWRITE);
  if LNewPool <> nil then
  begin
    LOldFirstMediumPool := dep_008FD7D0.NextMediumBlockPoolHeader;
    PMediumBlockPoolHeader(LNewPool).PreviousMediumBlockPoolHeader := @dep_008FD7D0;
    dep_008FD7D0.NextMediumBlockPoolHeader := LNewPool;
    PMediumBlockPoolHeader(LNewPool).NextMediumBlockPoolHeader := LOldFirstMediumPool;
    LOldFirstMediumPool.PreviousMediumBlockPoolHeader := LNewPool;
    PCardinal(PChar(LNewPool) + MediumBlockPoolSize - BlockHeaderSize)^ := IsMediumBlockFlag;
    dep_008FD7E8 := (MediumBlockPoolSize - MediumBlockPoolHeaderSize) - AFirstBlockSize;
    Result := PChar(LNewPool) + MediumBlockPoolSize - AFirstBlockSize;
    dep_008FD7E4 := Result;
    PCardinal(Cardinal(Result) - BlockHeaderSize)^ := AFirstBlockSize or IsMediumBlockFlag;
  end
  else
  begin
    dep_008FD7E8 := 0;
    Result := nil;
  end;
end;
end.
