unit GB004CC578;
interface
type
TNE = procedure(Sender: TObject) of object;
TX = class(TObject)
  procedure dep_004C4414;
  procedure sub_004CC578;
end;
var
  dep_00902E9C: TNE;
implementation
procedure TX.dep_004C4414; begin end;
procedure TX.sub_004CC578;
begin
  dep_004C4414;
  if Assigned(dep_00902E9C) then dep_00902E9C(Self);
end;
end.
