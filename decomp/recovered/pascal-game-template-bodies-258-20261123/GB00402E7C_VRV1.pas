{$H+,I-,R-,O+,W-}
unit GB00402E7C_VRV1;
interface
var
  dep_008F2044: TMemoryManager;
procedure dep_00403064(errorCode: TRuntimeError);
function _GetMem(Size: Integer): Pointer;
implementation
procedure dep_00403064(errorCode: TRuntimeError);
begin
end;
function _GetMem(Size: Integer): Pointer;
begin
  if Size > 0 then
  begin
    Result := dep_008F2044.GetMem(Size);
    if Result = nil then
      dep_00403064(reOutOfMemory);
  end
  else
    Result := nil;
end;
end.
