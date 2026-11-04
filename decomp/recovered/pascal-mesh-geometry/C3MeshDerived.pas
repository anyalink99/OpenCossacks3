unit C3MeshDerived;
{ Borrowed derived-class views and retained methods. No owning allocations. }
interface
uses Classes,C3MeshNative,C3MeshGeometry;
type
 TExternalSkeletonMesh=class(TMeshObject)public procedure Prepare;reintroduce;end;
 TMorphTargetListView=class(TPersistentObjectList)public function Item(Index:Integer):TBaseMeshObject;end;
 TTexturedFaceGroupView=class(TFGVertexIndexList)public TexCoords:TAffineVectorList;end;
 TMorphableMeshView=class(TMeshObject)
 public
  MorphTargets:TMorphTargetListView;
  procedure MorphTo(Index:Integer);
  procedure Lerp(Index1,Index2:Integer;Factor:Single);
 end;
 TSkinnedMeshView=class(TMeshObject)
 public
  SkeletonData:TPersistentObjectList;
  procedure SetVertexCount(Value:Integer);
  procedure SetBoneCount(Value:Integer);
  function GetVertexCount:Integer;
 end;
procedure PrepareSkeletonMesh(Instance:TObject);
function NativeIsClass(Instance:TObject;AClass:TClass):Boolean;
type TDerivedFixtureHook=procedure(Operation:Integer;Instance:TObject;A,B:Integer;Factor:Single);
var DerivedFixtureHook:TDerivedFixtureHook;
implementation
uses SysUtils;
procedure RecordCall(Operation:Integer;Instance:TObject;A,B:Integer;Factor:Single);
begin if not Assigned(DerivedFixtureHook)then raise Exception.Create('Native derived mesh fixture boundary');DerivedFixtureHook(Operation,Instance,A,B,Factor);end;
procedure TExternalSkeletonMesh.Prepare;begin RecordCall(1,Self,0,0,0);end;
function TMorphTargetListView.Item(Index:Integer):TBaseMeshObject;begin Result:=TBaseMeshObject(List[Index]);end;
procedure TMorphableMeshView.MorphTo(Index:Integer);begin RecordCall(2,Self,Index,0,0);end;
procedure TMorphableMeshView.Lerp(Index1,Index2:Integer;Factor:Single);begin RecordCall(3,Self,Index1,Index2,Factor);end;
procedure TSkinnedMeshView.SetVertexCount(Value:Integer);begin RecordCall(4,Self,Value,0,0);end;
procedure TSkinnedMeshView.SetBoneCount(Value:Integer);begin RecordCall(5,Self,Value,0,0);end;
function TSkinnedMeshView.GetVertexCount:Integer;begin Result:=SkeletonData.Count;end;
procedure PrepareSkeletonMesh(Instance:TObject);begin RecordCall(1,Instance,0,0,0);end;
function NativeIsClass(Instance:TObject;AClass:TClass):Boolean;begin Result:=Assigned(Instance)and Instance.InheritsFrom(AClass);end;
end.
