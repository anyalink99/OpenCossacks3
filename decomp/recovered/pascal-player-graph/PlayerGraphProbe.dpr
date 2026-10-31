library PlayerGraphProbe;
uses C3ObjectGraph;
function LoadObject(Obj:TObjectPayload;Stream:Pointer):Boolean;stdcall;begin Result:=Obj.Load(Stream);end;
exports LoadObject,ReferenceTagsAddress;
begin end.
