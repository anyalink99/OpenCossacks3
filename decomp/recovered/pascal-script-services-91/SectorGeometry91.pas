unit SectorGeometry91;
{$C-}{$R-}{$Q-}{$B-}{$A4}
interface
uses SysUtils,ScriptNative80,SpatialQuery91,SpatialGrid91;
type
 TSectorGeometry91=class;
 TSectorChild91=class(TObject)
  Gap004:array[0..7]of Byte;Owner:TObject;Gap010:array[0..23]of Byte;Enabled:Boolean;
  procedure RemoveSector(Sector:TSectorGeometry91;Notify:Boolean);
 end;
 TSectorChildren91=array[0..0]of TSectorChild91;
 PSectorChildren91=^TSectorChildren91;
 TSectorOutput91=class(TObject)
  function Add(Value:TObject):Integer;
  function IndexOf(Value:TObject):Integer;
  procedure AddList(Value:TObject);
 end;
 TSectorPartition91=class(TSpatialGrid91)
  function GetWidth:Single;
  function GetHeight:Single;
  function GetCellWidth:Single;
  function GetCellHeight:Single;
 end;
 TSectorGeometry91=class(TObject)
  Reserved004:Integer;Items:PSectorChildren91;Count:Integer;
  Gap010:array[0..11]of Byte;Partition:TSectorPartition91;Col,Row:Integer;
  Reserved028:Integer;EnabledCount,Weight,Reserved034:Integer;
  CachedX,CachedY:Single;CachedRect,ExpandedRect:TSpatialRect91;
  function Rect:TSpatialRect91;
  function Left:Single;
  function Bottom:Single;
  function Item(Index:Integer):TSectorChild91;
  procedure Delete(Index:Integer);
  function NativeRemove(Child:TSectorChild91):Integer;
  procedure ClearChildren(Notify:Boolean);
  procedure RemoveChild(Child:TSectorChild91;Notify:Boolean);
  procedure CollectDecals(List:TSectorOutput91);
 end;
implementation
procedure TSectorChild91.RemoveSector(Sector:TSectorGeometry91;Notify:Boolean);begin raise Exception.Create('Native child unlink boundary');end;
function TSectorOutput91.Add(Value:TObject):Integer;begin raise Exception.Create('Native output append boundary');end;
function TSectorOutput91.IndexOf(Value:TObject):Integer;begin raise Exception.Create('Native output lookup boundary');end;
procedure TSectorOutput91.AddList(Value:TObject);begin raise Exception.Create('Native list append boundary');end;
procedure TSectorGeometry91.Delete(Index:Integer);begin raise Exception.Create('Native list delete boundary');end;
function TSectorGeometry91.NativeRemove(Child:TSectorChild91):Integer;begin raise Exception.Create('Native list remove boundary');end;
function TSectorPartition91.GetWidth:Single;begin Result:=Width;end;
function TSectorPartition91.GetHeight:Single;begin Result:=Height;end;
function TSectorPartition91.GetCellWidth:Single;begin Result:=CellWidth;end;
function TSectorPartition91.GetCellHeight:Single;begin Result:=CellHeight;end;
function TSectorGeometry91.Rect:TSpatialRect91;begin raise Exception.Create('Retained native rectangle boundary');end;
function TSectorGeometry91.Left:Single;begin Result:=Rect.Left;end;
function TSectorGeometry91.Bottom:Single;begin Result:=Rect.Bottom;end;
function TSectorGeometry91.Item(Index:Integer):TSectorChild91;begin Result:=Items^[Index];end;
procedure TSectorGeometry91.ClearChildren(Notify:Boolean);
var I:Integer;Child:TSectorChild91;
begin
 for I:=Count-1 downto 0 do begin
  Child:=Items^[I];Delete(I);if Notify then Child.RemoveSector(Self,False);
 end;
end;
procedure TSectorGeometry91.RemoveChild(Child:TSectorChild91;Notify:Boolean);
var Index:Integer;
begin
 Index:=NativeRemove(Child);
 if(Index>=0)and Child.Enabled and(EnabledCount>0)then Dec(EnabledCount);
 if Notify then Child.RemoveSector(Self,False);
end;
procedure TSectorGeometry91.CollectDecals(List:TSectorOutput91);
begin List.AddList(Self);end;
end.
