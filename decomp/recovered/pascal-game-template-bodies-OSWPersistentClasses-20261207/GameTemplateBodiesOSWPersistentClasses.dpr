library GameTemplateBodiesOSWPersistentClasses;
uses
  OSWPersistentClasses;
var Keep: array[0..1] of Pointer;
begin
  Keep[0] := @OSWPersistentClasses.TPersistentObjectList.Create;
  Keep[1] := Pointer(OSWPersistentClasses.TPersistentObjectList);
end.
