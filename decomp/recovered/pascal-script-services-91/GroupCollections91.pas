unit GroupCollections91;
{$C-}{$R-}{$Q-}{$B-}{$A4}
interface
uses SysUtils,ScriptNative80;
type
 TMemberArray91=array of TGameObjectView;
 TMemberList91=class(TObject)
  Reserved004:Integer;Items:TMemberArray91;Count:Integer;
  function Item(Index:Integer):TArmyValuesView;
 end;
 TRouteInfo91=record X,Z,Angle,Columns:Single end;
 TRouteList91=class(TObject)
  Reserved004,Count:Integer;
  function Item(Index:Integer):TRouteInfo91;
 end;
 TDistanceObject91=class(TGameObjectView)
  function Distance(Other:TGameObjectView):Single;
 end;
 TGroupPackedHandle91=packed record Player,Index:Word end;
 THandlePlayer91=class(TObject)function Handle:Integer;end;
 TGroupCollections91=class(TObject)
  Gap004:array[0..11]of Byte;Members:TMemberList91;
  Gap014:array[0..180]of Byte;Picked:Boolean;Gap0CA:array[0..5]of Byte;NearObjects:TMemberList91;
  Gap0D4:array[0..167]of Byte;Route:TRouteList91;Actions:TMemberList91;
  function Count:Integer;
  function NearestCount:Integer;
  function NativePlayer:TPlayerView;
  function NativeIndex:Integer;
  function Handle:Integer;
  function Item(Index:Integer):TGameObjectView;
  function NearestObject(Index:Integer):TGameObjectView;
  procedure SetPicked(Value:Boolean);
  function Nearest(Obj:TGameObjectView):TGameObjectView;
  function TrackPosition(Index:Cardinal;var Position:TVector3):Boolean;
  function TrackAngle(Index:Cardinal;var Angle:Single):Boolean;
  function TrackCols(Index:Cardinal;var Cols:Integer):Boolean;
 end;
function NativeColumns91(Value:Single):Integer;
implementation
function THandlePlayer91.Handle:Integer;begin raise Exception.Create('Retained native player handle boundary');end;
function TMemberList91.Item(Index:Integer):TArmyValuesView;begin raise Exception.Create('Retained native list boundary');end;
function TRouteList91.Item(Index:Integer):TRouteInfo91;begin raise Exception.Create('Retained native route boundary');end;
function TDistanceObject91.Distance(Other:TGameObjectView):Single;begin raise Exception.Create('Retained native distance boundary');end;
function TGroupCollections91.Count:Integer;begin raise Exception.Create('Retained native count boundary');end;
function TGroupCollections91.NearestCount:Integer;begin raise Exception.Create('Retained native count boundary');end;
function TGroupCollections91.NativePlayer:TPlayerView;begin raise Exception.Create('Retained native player boundary');end;
function TGroupCollections91.NativeIndex:Integer;begin raise Exception.Create('Retained native index boundary');end;
function NativeColumns91(Value:Single):Integer;begin raise Exception.Create('Retained native column conversion boundary');end;
{$W+}
function TGroupCollections91.Handle:Integer;
var Value:TGroupPackedHandle91;
begin
 if Self<>nil then begin Value.Player:=THandlePlayer91(NativePlayer).Handle or $8000;Value.Index:=NativeIndex or $8000;end
 else Integer(Value):=0;
 Result:=Integer(Value);
end;
{$W-}
function TGroupCollections91.Item(Index:Integer):TGameObjectView;
begin if(Index>-1)and(Index<Members.Count)then Result:=Members.Items[Index]else Result:=nil;end;

function TGroupCollections91.NearestObject(Index:Integer):TGameObjectView;
begin if(Index>=0)and(Index<NearestCount)then Result:=NearObjects.Items[Index]else Result:=nil;end;
procedure TGroupCollections91.SetPicked(Value:Boolean);
var I:Integer;
begin if Value<>Picked then begin Picked:=Value;for I:=0 to Count-1 do Members.Items[I].Picked:=Picked;end;end;
function TGroupCollections91.Nearest(Obj:TGameObjectView):TGameObjectView;
var BestDistance,Distance:Single;I:Integer;
begin
 Result:=nil;BestDistance:=3.4E38;
 if Obj<>nil then for I:=0 to Count-1 do begin
  Distance:=TDistanceObject91(Obj).Distance(Members.Items[I]);
  if Distance<BestDistance then begin BestDistance:=Distance;Result:=Members.Items[I];end;
 end;
end;
function TGroupCollections91.TrackPosition(Index:Cardinal;var Position:TVector3):Boolean;
var Info:TRouteInfo91;
begin Result:=Index<Route.Count;if Result then begin Info:=Route.Item(Index);Position.X:=Info.X;Position.Y:=0;Position.Z:=Info.Z;end else Position:=NativeUniformDefault3;end;
function TGroupCollections91.TrackAngle(Index:Cardinal;var Angle:Single):Boolean;
var Info:TRouteInfo91;
begin Result:=Index<Route.Count;if Result then begin Info:=Route.Item(Index);Angle:=Info.Angle;end else Angle:=0;end;
function TGroupCollections91.TrackCols(Index:Cardinal;var Cols:Integer):Boolean;
var Info:TRouteInfo91;
begin Result:=Index<Route.Count;if Result then begin Info:=Route.Item(Index);Cols:=NativeColumns91(Info.Columns);end else Cols:=0;end;
end.
