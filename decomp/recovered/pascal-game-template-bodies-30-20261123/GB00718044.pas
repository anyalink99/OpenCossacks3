unit GB00718044;
{$G+}
interface
uses GC00718044;
type
TW00718044_0 = class;
TW00718044_0 = class(TObject)

end;
TV00718044 = class(TObject) procedure sub_00718044; end;
procedure dep_0047C6C8(P0: TObject);
procedure dep_00891628(P0: Integer);
implementation
var
  dep_00900034: TW00718044_0 absolute GC00718044.dep_00900034;
procedure dep_0047C6C8(P0: TObject);
begin end;
procedure dep_00891628(P0: Integer);
begin end;
procedure TV00718044.sub_00718044;
begin
  if Pointer(dep_00900034) = nil then Exit;
  dep_0047C6C8(dep_00900034);
  dep_00891628(1);
end;
end.
