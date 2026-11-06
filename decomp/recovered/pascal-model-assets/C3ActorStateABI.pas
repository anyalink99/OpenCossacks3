unit C3ActorStateABI;
{ Explicit scene, skeleton and material native boundaries. These CPU models and
  source VMTs are never installed or counted. All scene mutations require hooks. }
interface
uses Classes,SysUtils,C3MeshNative,C3MeshGeometry,C3ModelMeshABI;
type
 TActorMatrix=array[0..3,0..3]of Single;
 TActorMatrixArray=array[0..MaxInt div 128-1]of TActorMatrix;PActorMatrixArray=^TActorMatrixArray;
 TActorObjectList=class(TPersistentObjectList)end;
 TSkeletonFrameView=class(TPersistentObject)
 public
  Owner:Pointer;Name:String;Position,Rotation:TModelVectorList;Quaternion,MatrixList:TObject;RotationMode:Byte;
  constructor Create;override;
  function Count:Integer;function LocalMatrices:PActorMatrixArray;
 end;
 TActorMaterialCollection=class(TCollection)
 public function GetItem(Index:Integer):TCollectionItem;
 end;
 TActorLibrary=class(TComponent)
 public Native30_34:Cardinal;Materials:TActorMaterialCollection;
 end;
 TActorMaterial=class(TPersistent)
 public Native04_38:array[0..51]of Byte;LibraryObject:TActorLibrary;
  procedure SetLibraryMaterial(Value:TCollectionItem);
  procedure SetLibrary(Value:TActorLibrary);
  procedure Assign(Source:TPersistent);override;
 end;
 TActorStyle=(asDirectDraw,asOther);TActorStyles=set of TActorStyle;
 TActorBaseMesh=class(TComponent)
 public
  Native30_3C:array[0..11]of Byte;ObjectStyle:TActorStyles;Native3D_A0:array[0..98]of Byte;
  Material:TActorMaterial;LibraryMaterialName:String;MeshObjects:TMeshObjectList;MaterialLibrary:TObject;NativeB0_DC:array[0..43]of Byte;
  procedure SetMaterialLibrary(Value:TObject);
  constructor Create(AOwner:TComponent);override;
  procedure Assign(Source:TPersistent);override;
  procedure V30;virtual;abstract;
  procedure V34;virtual;abstract;
  procedure SceneNotify(Sender:TObject);virtual;
  procedure V3C;virtual;abstract;
  procedure DestroyHandle;virtual;
  procedure V44;virtual;abstract;
  procedure V48;virtual;abstract;
  procedure V4C;virtual;abstract;
  procedure V50;virtual;abstract;
  procedure V54;virtual;abstract;
  procedure V58;virtual;abstract;
  procedure V5C;virtual;abstract;
  procedure V60;virtual;abstract;
  procedure V64;virtual;abstract;
  procedure V68;virtual;abstract;
  procedure V6C;virtual;abstract;
  procedure V70;virtual;abstract;
  procedure V74;virtual;abstract;
  procedure V78;virtual;abstract;
  procedure V7C;virtual;abstract;
  procedure V80;virtual;abstract;
  procedure V84;virtual;abstract;
  procedure V88;virtual;abstract;
  procedure V8C;virtual;abstract;
  procedure V90;virtual;abstract;
  procedure V94;virtual;abstract;
  procedure V98;virtual;abstract;
  procedure V9C;virtual;abstract;
  procedure StructureChanged;virtual;
  procedure VA4;virtual;abstract;
  procedure VA8;virtual;abstract;
  procedure VAC;virtual;abstract;
  procedure VB0;virtual;abstract;
  procedure PrepareMesh;virtual;
  procedure VB8;virtual;abstract;
  function GetMeshObjects:TMeshObjectList;virtual;
  procedure VC0;virtual;abstract;
  procedure VC4;virtual;abstract;
  procedure VC8;virtual;abstract;
  procedure VCC;virtual;abstract;
  procedure VD0;virtual;abstract;
  procedure VD4;virtual;abstract;
  procedure VD8;virtual;abstract;
  procedure VDC;virtual;abstract;
  procedure VE0;virtual;abstract;
 end;
type TActorBoundary=procedure(Instance:TObject;Operation:Integer);
type TNextFrameService=function(Instance:TObject):Integer;
var OnActorBoundary:TActorBoundary;OnRetainedNextFrame:TNextFrameService;
procedure ActorBoundary(Instance:TObject;Operation:Integer);
function RetainedNextFrame(Instance:TObject):Integer;
function MeshFrameCount(List:TMeshObjectList):Integer;
procedure SetHmgVector(var Dest:TVector;const Value:TAffineVector;W:Single);
function GetAnimationID(Instance:TCollectionItem):Integer;
implementation
procedure ActorBoundary(Instance:TObject;Operation:Integer);begin if not Assigned(OnActorBoundary)then raise Exception.Create('Actor native boundary requires explicit fixture');OnActorBoundary(Instance,Operation);end;
constructor TSkeletonFrameView.Create;begin ActorBoundary(Self,2);inherited;end;
function TSkeletonFrameView.Count:Integer;begin ActorBoundary(Self,3);Result:=Position.Count;end;
function TSkeletonFrameView.LocalMatrices:PActorMatrixArray;begin ActorBoundary(Self,4);Result:=Pointer(MatrixList);end;
function TActorMaterialCollection.GetItem(Index:Integer):TCollectionItem;begin Result:=inherited Items[Index];end;
procedure TActorMaterial.SetLibraryMaterial(Value:TCollectionItem);begin ActorBoundary(Self,5);end;
procedure TActorMaterial.SetLibrary(Value:TActorLibrary);begin ActorBoundary(Self,16);LibraryObject:=Value;end;
procedure TActorMaterial.Assign(Source:TPersistent);begin ActorBoundary(Self,6);end;
constructor TActorBaseMesh.Create(AOwner:TComponent);begin ActorBoundary(Self,7);inherited;end;
procedure TActorBaseMesh.Assign(Source:TPersistent);begin ActorBoundary(Self,8);end;
procedure TActorBaseMesh.SceneNotify(Sender:TObject);begin ActorBoundary(Self,15);end;
procedure TActorBaseMesh.SetMaterialLibrary(Value:TObject);begin ActorBoundary(Self,9);MaterialLibrary:=Value;end;
procedure TActorBaseMesh.DestroyHandle;begin ActorBoundary(Self,10);end;
procedure TActorBaseMesh.StructureChanged;begin ActorBoundary(Self,11);end;
procedure TActorBaseMesh.PrepareMesh;begin ActorBoundary(Self,12);end;
function TActorBaseMesh.GetMeshObjects:TMeshObjectList;begin Result:=MeshObjects;end;
function RetainedNextFrame(Instance:TObject):Integer;begin ActorBoundary(Instance,13);if not Assigned(OnRetainedNextFrame)then raise Exception.Create('Retained native frame step requires a fixture');Result:=OnRetainedNextFrame(Instance);end;
function MeshFrameCount(List:TMeshObjectList):Integer;begin ActorBoundary(List,14);Result:=List.Count;end;
procedure SetHmgVector(var Dest:TVector;const Value:TAffineVector;W:Single);var I:Integer;begin for I:=0 to 2 do Dest[I]:=Value[I];Dest[3]:=W;end;
function GetAnimationID(Instance:TCollectionItem):Integer;begin Result:=Instance.ID;end;
end.
