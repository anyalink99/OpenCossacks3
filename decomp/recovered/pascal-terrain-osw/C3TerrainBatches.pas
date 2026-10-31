unit C3TerrainBatches;
interface
uses C3TerrainOSWModels,Classes,SysUtils,C3TerrainMesh;
type TRenderBucket=class;TGroup=class;
 TDraw=class Gap004:array[0..$2B]of Byte;Scale:Single;end;
 TRenderBucket=class function Add(Index:Integer;Texture:TTexture;Callback:TNotifyEvent):TDraw;end;
 TBucket=class Buckets:TRenderBucket;end;
 TBucketList=class function Item(Key:Pointer):TBucket;end;
 TSource=class Key:Pointer;Unknown008:Integer;ShadowKey:Pointer;WithoutTexture,WithoutShadow:Boolean;end;
 TTarget=class Main,Shadow:TBucket;MainDraw,ShadowDraw:TDraw;end;
 TGroup=class
 constructor Create;procedure SetDetail(Value:C3TerrainMesh.TDetail);function Count:Integer;
 function Source(Index:Integer):TSource;function Target(Index:Integer):TTarget;
 end;
 TGroupClass=class of TGroup;
 TGroups=class procedure Add(Group:TGroup);end;
 TCliffBatches=class
 Main,Shadow:TBucketList;Groups:TGroups;
 function Find(Detail:C3TerrainMesh.TDetail;Texture:TTexture):TGroup;
 function Add(Detail:C3TerrainMesh.TDetail;Texture:TTexture;Before,After:TNotifyEvent;Scale:Single):TGroup;
 end;
var NativeGroupClass:TGroupClass;
var FixtureSources:array of TSource;FixtureTargets:array of TTarget;
 FixtureFound,FixtureCreated:TGroup;FixtureDraws:TList;
 FixtureMainList,FixtureShadowList:TBucketList;FixtureMain,FixtureShadow:TBucket;
 FixtureCallbacks:array[0..31]of TMethod;FixtureCallbackCount:Integer;
implementation
procedure Boundary;begin raise Exception.Create('Retained terrain batches boundary');end;
function TRenderBucket.Add(Index:Integer;Texture:TTexture;Callback:TNotifyEvent):TDraw;begin Hit(15,Self,Texture,Index);if FixtureCallbackCount>High(FixtureCallbacks)then raise Exception.Create('Owned callback log full');FixtureCallbacks[FixtureCallbackCount]:=TMethod(Callback);Inc(FixtureCallbackCount);Result:=TDraw.Create;FixtureDraws.Add(Result);end;
function TBucketList.Item(Key:Pointer):TBucket;begin Hit(14,Self,Key,0);if Self=FixtureMainList then Result:=FixtureMain else if Self=FixtureShadowList then Result:=FixtureShadow else raise Exception.Create('Unowned bucket list');end;
constructor TGroup.Create;begin Hit(10,Self,nil,0);FixtureCreated:=Self;end;
procedure TGroup.SetDetail(Value:C3TerrainMesh.TDetail);begin Hit(11,Self,Value,0);end;
function TGroup.Count:Integer;begin Hit(16,Self,nil,0);Result:=Length(FixtureSources);end;
function TGroup.Source(Index:Integer):TSource;begin Hit(17,Self,nil,Index);Result:=FixtureSources[Index];end;
function TGroup.Target(Index:Integer):TTarget;begin Hit(18,Self,nil,Index);Result:=FixtureTargets[Index];end;
procedure TGroups.Add(Group:TGroup);begin Hit(12,Self,Group,0);end;
function TCliffBatches.Find(Detail:C3TerrainMesh.TDetail;Texture:TTexture):TGroup;begin Hit(13,Self,Detail,0);Result:=FixtureFound;end;
function TCliffBatches.Add(Detail:C3TerrainMesh.TDetail;Texture:TTexture;Before,After:TNotifyEvent;Scale:Single):TGroup;
var I:Integer;Node:TTarget;
begin Result:=Find(Detail,Texture);if Result=nil then begin Result:=NativeGroupClass.Create;Result.SetDetail(Detail);
 for I:=0 to Result.Count-1 do begin Node:=Result.Target(I);Node.Main:=Main.Item(Result.Source(I).Key);Node.MainDraw:=Node.Main.Buckets.Add(0,Texture,Before);Node.MainDraw.Scale:=Scale;
 if Result.Source(I).WithoutShadow then begin Node.Shadow:=nil;Node.ShadowDraw:=nil;end else begin Node.Shadow:=Shadow.Item(Result.Source(I).ShadowKey);
 if Result.Source(I).WithoutTexture then Node.ShadowDraw:=Node.Shadow.Buckets.Add(0,nil,After)
 else begin Node.ShadowDraw:=Node.Shadow.Buckets.Add(0,Texture,After);Node.ShadowDraw.Scale:=Scale;end;
 end;
 end;Groups.Add(Result);end;end;
end.
