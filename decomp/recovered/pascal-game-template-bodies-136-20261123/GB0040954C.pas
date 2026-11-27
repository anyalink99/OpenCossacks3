unit GB0040954C;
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
implementation
function Outer(APointer: Pointer): TClass;
var
  LMemInfo: TMemInfo;
  function dep_004094D0(APAddress: Pointer): Boolean;
  begin
    Result := LMemInfo.RegionSize = Cardinal(APAddress);
  end;
  function sub_0040954C(AClassPointer: Pointer; ADepth: Integer): Boolean;
  var
    LParentClassSelfPointer: PCardinal;
  begin
    if (ADepth < 1000)
      and dep_004094D0(Pointer(Integer(AClassPointer) + vmtSelfPtr))
      and dep_004094D0(Pointer(Integer(AClassPointer) + vmtParent)) then
    begin
      LParentClassSelfPointer := PPointer(Integer(AClassPointer) + vmtParent)^;
      Result := (PPointer(Integer(AClassPointer) + vmtSelfPtr)^ = AClassPointer)
        and ((LParentClassSelfPointer = nil)
          or (dep_004094D0(LParentClassSelfPointer)
            and sub_0040954C(PCardinal(LParentClassSelfPointer^), ADepth + 1)));
    end
    else
      Result := False;
  end;
begin
  LMemInfo.RegionSize := 0;
  if sub_0040954C(APointer, 0) then Result := APointer else Result := nil;
end;
end.
