unit GC008CC4F0;
interface
type
TPoint = record X, Y: Integer; end;
TMouse = class(TObject)
  function dep_00496C34: TPoint;
end;
TApplication = class(TObject)
  procedure dep_0047D894(P: TPoint);
  procedure dep_0047D594;
end;
var
  dep_00900070: TMouse;
  dep_00900034: TApplication;
implementation
function TMouse.dep_00496C34: TPoint; begin end;
procedure TApplication.dep_0047D894(P: TPoint); begin end;
procedure TApplication.dep_0047D594; begin end;
end.
