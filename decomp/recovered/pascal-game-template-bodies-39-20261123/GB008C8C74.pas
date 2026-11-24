unit GB008C8C74;
interface
type
TW008C8C74_0 = class;
TV008C8C74 = class;
TW008C8C74_2 = class;
TW008C8C74_0 = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: TW008C8C74_2;
end;
TV008C8C74 = class(TObject)
  function dep_008C70D8: TW008C8C74_0;
  procedure sub_008C8C74;
end;
TW008C8C74_2 = class(TObject)
  procedure dep_008B4058;
end;
implementation
function TV008C8C74.dep_008C70D8: TW008C8C74_0;
begin Result := nil; end;
procedure TW008C8C74_2.dep_008B4058;
begin end;
procedure TV008C8C74.sub_008C8C74;
begin
  if Pointer(dep_008C70D8) = nil then Exit;
  dep_008C70D8.F8.dep_008B4058;
end;
end.
