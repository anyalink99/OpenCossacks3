//@TS.sub_00890FD0
unit GB00890FD0;
interface
type
TVec4 = record X, Y, Z, W: Single; end;
TQ = class(TObject)
  procedure dep_00890E60(const V: TVec4);
end;
TS = class(TObject)
  function dep_00890F54: TQ;
  procedure sub_00890FD0(X, Y, Z: Single);
end;
function dep_004A2224(X, Y, Z: Single): TVec4;
implementation
procedure TQ.dep_00890E60(const V: TVec4); begin end;
function TS.dep_00890F54: TQ; begin Result := nil; end;
function dep_004A2224(X, Y, Z: Single): TVec4; begin end;
procedure TS.sub_00890FD0(X, Y, Z: Single);
begin
  dep_00890F54.dep_00890E60(dep_004A2224(X, Y, Z));
end;
end.
