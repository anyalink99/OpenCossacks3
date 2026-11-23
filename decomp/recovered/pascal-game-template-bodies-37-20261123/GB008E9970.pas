unit GB008E9970;
interface
type
TW008E9970_0 = class;
TW008E9970_0 = class(TObject)

end;
TV008E9970 = class(TObject) procedure sub_008E9970; end;
var dep_00906060: TW008E9970_0;
implementation
procedure TV008E9970.sub_008E9970;
begin
  if Pointer(dep_00906060) = nil then Exit;
  dep_00906060.Free;
  dep_00906060 := TW008E9970_0(0);
end;
end.
