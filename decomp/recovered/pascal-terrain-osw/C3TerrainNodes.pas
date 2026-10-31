unit C3TerrainNodes;
interface
uses C3TerrainOSWModels,Classes,SysUtils,C3TerrainMesh;
type TMatrix=array[0..15]of Single;PMatrix=^TMatrix;
 TComponentView=class Gap004:array[0..$33]of Byte;constructor Create(Owner:TObject);end;
 TCoordinate=class constructor Create(Owner:TObject;const Value:TVector4;Style:Integer);end;
 TCoordinateClass=class of TCoordinate;
 TBaseNode=class(TComponentView)
 Matrix:PMatrix;Flags3C:TNodeFlags;Gap03D:array[0..6]of Byte;Position,Direction,Up,Scale:TCoordinate;DefaultFlags:TNodeFlags;Gap055:array[0..10]of Byte;Parent:TObject;Visible:Boolean;Gap065:array[0..10]of Byte;Rotation:TCoordinate;Unknown74,SortMode,CalcMode:Byte;Gap077:array[0..$20]of Byte;DrawState:TObject;Value9C:Integer;
 constructor Create(Owner:TObject);
 end;
 TProxyNode=class(TBaseNode)UnknownA0:Pointer;Definition:TObject;Options:TNodeFlags;constructor Create(Owner:TObject);end;
var CoordinateClass:TCoordinateClass;InitialPosition,InitialDirection,InitialUp,InitialScale,InitialRotation:PVector4;InitialMatrix:PMatrix;
function NativeAllocateBlock(Size:Integer):Pointer;
implementation
function NativeAllocateBlock(Size:Integer):Pointer;begin Hit(9,nil,nil,Size);GetMem(Result,Size);end;
constructor TComponentView.Create(Owner:TObject);begin Hit(8,Self,Owner,0);end;
constructor TCoordinate.Create(Owner:TObject;const Value:TVector4;Style:Integer);begin Hit(7,Self,Owner,Style);if CoordinateCount>High(CoordinateValues)then raise Exception.Create('Owned coordinate log full');CoordinateValues[CoordinateCount,0]:=Value.X;CoordinateValues[CoordinateCount,1]:=Value.Y;CoordinateValues[CoordinateCount,2]:=Value.Z;CoordinateValues[CoordinateCount,3]:=Value.W;Inc(CoordinateCount);end;
constructor TBaseNode.Create(Owner:TObject);
begin inherited Create(Owner);Parent:=nil;Flags3C:=[];DefaultFlags:=[nf0,nf1,nf2,nf3];
 Position:=CoordinateClass.Create(Self,InitialPosition^,0);Rotation:=CoordinateClass.Create(Self,InitialRotation^,1);Direction:=CoordinateClass.Create(Self,InitialDirection^,1);Up:=CoordinateClass.Create(Self,InitialUp^,1);Scale:=CoordinateClass.Create(Self,InitialScale^,1);
 Matrix:=NativeAllocateBlock(SizeOf(TMatrix));Matrix^:=InitialMatrix^;Visible:=True;SortMode:=0;CalcMode:=0;DrawState:=nil;Value9C:=0;
end;
constructor TProxyNode.Create(Owner:TObject);begin inherited Create(Owner);Flags3C:=Flags3C+[nf1];Options:=[nf0,nf1,nf2];end;
end.
