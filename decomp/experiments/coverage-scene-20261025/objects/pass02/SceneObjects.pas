unit SceneObjects;
{$O+}{$R-}{$Q-}{$B-}{$A8}
interface
type
 TVector4=packed record X,Y,Z,W:Single;end;
 TFlagSet=set of 0..7;
 TMatrix=array[0..3]of TVector4;PMatrix=^TMatrix;
 PCoordinate=^TCoordinate;TCoordinate=packed record Pad:array[0..$1B]of Byte;Coordinates:TVector4;end;
 TSceneObjectView=class;
 PItems=^TItems;TItems=array[0..16383]of TSceneObjectView;
 PChildList=^TChildList;TChildList=packed record Pad:array[0..7]of Byte;Items:PItems;Count:Integer;end;
 TSceneObjectView=class
  Pad004:array[$004..$037]of Byte;Matrix:PMatrix;
  StateFlags:TFlagSet;Pad03D:array[$03D..$043]of Byte;
  Position:PCoordinate;AxisZ:PCoordinate;AxisY:PCoordinate;Scale:PCoordinate;
  DirtyFlags:TFlagSet;Pad055:array[$055..$05F]of Byte;Children:PChildList;
  function ChildByIndex(Index:Integer):TSceneObjectView;
  procedure MarkTransformDirty;
  procedure SetStateFlag4(Value:Boolean);
  procedure SetStateFlag5(Value:Boolean);
  procedure RebuildLocalMatrix;
 end;
const TransformDirtyMask:TFlagSet=[1,2];
function ListItem(A:PChildList;Index:Integer):TSceneObjectView;
procedure NotifyTransformState(A:TSceneObjectView);
function BasisVector(A:TSceneObjectView):TVector4;
procedure ScaleVectorTo(const A:TVector4;Factor:Single;var B:TVector4);
procedure CopyPosition(var A:TVector4;const B:TVector4);
function RetainMethods(Index:Integer):Pointer;
implementation
function ListItem(A:PChildList;Index:Integer):TSceneObjectView;begin Result:=nil;end;
procedure NotifyTransformState(A:TSceneObjectView);begin end;
function BasisVector(A:TSceneObjectView):TVector4;begin FillChar(Result,SizeOf(Result),0);end;
procedure ScaleVectorTo(const A:TVector4;Factor:Single;var B:TVector4);begin end;
procedure CopyPosition(var A:TVector4;const B:TVector4);begin end;
function TSceneObjectView.ChildByIndex(Index:Integer):TSceneObjectView;
var L:PChildList;SavedIndex:Integer;A:TSceneObjectView;
begin SavedIndex:=Index;A:=Self;L:=A.Children;if L<>nil then Result:=ListItem(L,SavedIndex)else Result:=nil;end;
procedure TSceneObjectView.MarkTransformDirty;
var Mask:TFlagSet;Items:PItems;I:Integer;
begin
 Mask:=TransformDirtyMask;
 if Mask*DirtyFlags<>Mask then begin
  DirtyFlags:=DirtyFlags+Mask;
  if Children<>nil then begin Items:=Children^.Items;for I:=0 to Children^.Count-1 do Items^[I].MarkTransformDirty;end;
 end;
end;
procedure TSceneObjectView.SetStateFlag4(Value:Boolean);
begin
 if Value and not(4 in StateFlags)then begin MarkTransformDirty;NotifyTransformState(Self);Include(StateFlags,4);end
 else if not Value and(4 in StateFlags)then begin MarkTransformDirty;NotifyTransformState(Self);Exclude(StateFlags,4);end;
end;
procedure TSceneObjectView.SetStateFlag5(Value:Boolean);
begin
 if Value and not(5 in StateFlags)then begin Include(StateFlags,5);MarkTransformDirty;end
 else if not Value and(5 in StateFlags)then begin Exclude(StateFlags,5);MarkTransformDirty;end;
end;
procedure TSceneObjectView.RebuildLocalMatrix;
begin
 if 0 in DirtyFlags then begin
  ScaleVectorTo(BasisVector(Self),Scale^.Coordinates.X,Matrix^[0]);
  ScaleVectorTo(AxisY^.Coordinates,Scale^.Coordinates.Y,Matrix^[1]);
  ScaleVectorTo(AxisZ^.Coordinates,Scale^.Coordinates.Z,Matrix^[2]);
  CopyPosition(Matrix^[3],Position^.Coordinates);
  Exclude(DirtyFlags,0);Include(DirtyFlags,1);Include(DirtyFlags,2);
 end;
end;
function RetainMethods(Index:Integer):Pointer;
begin case Index of 0:Result:=@TSceneObjectView.ChildByIndex;1:Result:=@TSceneObjectView.MarkTransformDirty;
2:Result:=@TSceneObjectView.SetStateFlag4;3:Result:=@TSceneObjectView.SetStateFlag5;4:Result:=@TSceneObjectView.RebuildLocalMatrix;else Result:=nil;end;end;
end.
