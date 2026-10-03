unit OSWScene;

interface

uses OSWCollection;

type
  TOSWBaseSceneObject = class;
  TOSWBaseBehaviour = class(TOSWCollectionItem) // @partial
    function OwnerBaseSceneObject: TOSWBaseSceneObject; // @addr 0x004CC5C8
  end;

implementation

{ @routine $004CC5C8 TOSWBaseBehaviour_OwnerBaseSceneObject }
function TOSWBaseBehaviour.OwnerBaseSceneObject: TOSWBaseSceneObject;
begin
  // Unlike the inspected GLScene revision, the game guards a nil collection.
  if Owner <> nil then
    Result := TOSWBaseSceneObject(Owner.Owner)
  else
    Result := nil;
end;
{ @end $004CC5C8 }

end.
