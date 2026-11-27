unit GB004094D0;
interface
type
  TMemInfo = record
    BaseAddress: Pointer;
    AllocationBase: Pointer;
    AllocationProtect: Cardinal;
    RegionSize: Cardinal;
    State: Cardinal;
    Protect: Cardinal;
    Type_9: Cardinal;
  end;
function Outer(APointer: Pointer): TClass;
function dep_0040845C(lpAddress: Pointer; var lpBuffer: TMemInfo; dwLength: Cardinal): Cardinal; stdcall;
implementation
function dep_0040845C(lpAddress: Pointer; var lpBuffer: TMemInfo; dwLength: Cardinal): Cardinal; stdcall; begin Result := 0; end;
function Outer(APointer: Pointer): TClass;
var
  LMemInfo: TMemInfo;
  function sub_004094D0(APAddress: Pointer): Boolean;
  begin
    if (Cardinal(APAddress) > 65535)
      and (Cardinal(APAddress) and 3 = 0) then
    begin
      if (Cardinal(LMemInfo.BaseAddress) > Cardinal(APAddress))
        or ((Cardinal(LMemInfo.BaseAddress) + LMemInfo.RegionSize) < (Cardinal(APAddress) + 4)) then
      begin
        LMemInfo.RegionSize := 0;
        dep_0040845C(APAddress,  LMemInfo, SizeOf(LMemInfo));
      end;
      Result := (LMemInfo.RegionSize >= 4)
        and (LMemInfo.State = $1000)
        and (LMemInfo.Protect and $F6 <> 0)
        and (LMemInfo.Protect and $100 = 0);
    end
    else
      Result := False;
  end;
begin
  LMemInfo.RegionSize := 0;
  if sub_004094D0(APointer) then Result := APointer else Result := nil;
end;
end.
