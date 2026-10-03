unit OSWScene;

{$O+}{$R-}{$Q-}{$B-}{$A8}

interface

uses OSWCollection;

type

TOSWBaseBehaviour = class;

TOSWBaseSceneObject = class;

TOSWBaseSceneObject = class(TObject) end;

TOSWBaseBehaviour = class(TOSWCollectionItem)
  public
  public
  function OwnerBaseSceneObject: TOSWBaseSceneObject;
end;

function Address_TOSWBaseBehaviour_OwnerBaseSceneObject: Pointer;

procedure LinkRecoveredTypes;

implementation

function Address_TOSWBaseBehaviour_OwnerBaseSceneObject: Pointer; begin Result := @TOSWBaseBehaviour.OwnerBaseSceneObject; end;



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



procedure LinkRecoveredTypes;
begin
  TOSWBaseBehaviour.ClassName;
end;

end.
