unit SpatialGrid91;
{$C-}{$R-}{$Q-}{$B-}{$A4}
interface
uses SysUtils,ScriptNative80,SpatialQuery91;
type
 TSpatialOwnerList91=class(TObject)
  Reserved:Integer;Items:Pointer;Count:Integer;
  function Item(Index:Integer):TSpatialOwner91;
  procedure Exchange(A,B:Integer);
 end;
 TSpatialGrid91=class(TObject)
  Gap004:array[0..159]of Byte;Columns,Rows:Integer;
  Width,Height,CellWidth,CellHeight:Single;Cells:TSpatialCells91;
  Gap0C0:array[0..7]of Byte;CacheA,CacheB,CacheC,CacheD:Integer;
  function CellX(Value:Single):Integer;
  function CellY(Value:Single):Integer;
  function ValidX(Value:Integer):Boolean;
  function ValidY(Value:Integer):Boolean;
  function Cell(Col,Row:Integer):TSpatialSector91;
  function CellAt(X,Y:Single):TSpatialSector91;
  procedure SetDimensions(AWidth,AHeight,ASizeX,ASizeY:Single);
  procedure Clear;
  procedure QueryGroups(List:TSpatialList91;Filter:Pointer;X1,Y1,X2,Y2:Single);
  procedure SortRayHits(List:TSpatialOwnerList91;Origin:TVector3);
 end;
function GridFloor91(Value:Single):Integer;
function RectsSpatial91(const A,B:TSpatialRect91):Boolean;
procedure CollectGroups91(Sector:TSpatialSector91;List:TSpatialList91;Filter:Pointer);
function PositionSpatial91(const Value:TSpatialVector91):TVector3;
function DistanceSpatial91(const A,B:TVector3):Single;
implementation
function TSpatialOwnerList91.Item(Index:Integer):TSpatialOwner91;begin raise Exception.Create('Native list item boundary');end;
procedure TSpatialOwnerList91.Exchange(A,B:Integer);begin raise Exception.Create('Native list swap boundary');end;
function TSpatialGrid91.ValidX(Value:Integer):Boolean;begin raise Exception.Create('Native grid X check boundary');end;
function TSpatialGrid91.ValidY(Value:Integer):Boolean;begin raise Exception.Create('Native grid Y check boundary');end;
procedure TSpatialGrid91.Clear;begin raise Exception.Create('Native grid clear boundary');end;
function GridFloor91(Value:Single):Integer;begin raise Exception.Create('Native grid floor boundary');end;
function RectsSpatial91(const A,B:TSpatialRect91):Boolean;begin raise Exception.Create('Native rectangle intersection boundary');end;
procedure CollectGroups91(Sector:TSpatialSector91;List:TSpatialList91;Filter:Pointer);begin raise Exception.Create('Native group collection boundary');end;
function PositionSpatial91(const Value:TSpatialVector91):TVector3;begin raise Exception.Create('Native position value boundary');end;
function DistanceSpatial91(const A,B:TVector3):Single;begin raise Exception.Create('Native point distance boundary');end;
function TSpatialGrid91.CellX(Value:Single):Integer;
begin
 Result:=GridFloor91((Columns div 2*CellWidth+Value+Columns mod 2*0.5*CellWidth)/CellWidth);
 if Result>=Columns then Result:=Columns-1 else if Result<0 then Result:=0;
end;
function TSpatialGrid91.CellY(Value:Single):Integer;
begin
 Result:=GridFloor91((Rows div 2*CellHeight+Value+Rows mod 2*0.5*CellHeight)/CellHeight);
 if Result>=Rows then Result:=Rows-1 else if Result<0 then Result:=0;
end;
function TSpatialGrid91.Cell(Col,Row:Integer):TSpatialSector91;
begin if ValidX(Col)and ValidY(Row)then Result:=Cells[Col][Row]else Result:=nil;end;
function TSpatialGrid91.CellAt(X,Y:Single):TSpatialSector91;
begin Result:=Cell(CellX(X),CellY(Y));end;
procedure TSpatialGrid91.SetDimensions(AWidth,AHeight,ASizeX,ASizeY:Single);
begin Width:=AWidth;Height:=AHeight;CellWidth:=ASizeX;CellHeight:=ASizeY;CacheA:=0;CacheB:=0;CacheC:=0;CacheD:=0;Clear;end;
procedure TSpatialGrid91.QueryGroups(List:TSpatialList91;Filter:Pointer;X1,Y1,X2,Y2:Single);
var I,J,ColMin,RowMin,ColMax:Integer;QueryRect,CubeRect:TSpatialRect91;
begin
 if List<>nil then begin
  QueryRect.Left:=MinSpatial91(X1,X2);QueryRect.Top:=MinSpatial91(Y1,Y2);
  QueryRect.Right:=MaxSpatial91(X2,X1);QueryRect.Bottom:=MaxSpatial91(Y2,Y1);
  ColMin:=CellX(QueryRect.Left);RowMin:=CellY(QueryRect.Top);ColMax:=CellX(QueryRect.Right);
  for J:=RowMin to CellY(QueryRect.Bottom)do
   for I:=ColMin to ColMax do begin
    CubeRect:=Cells[I][J].Cube;
    if RectsSpatial91(QueryRect,CubeRect)then CollectGroups91(Cells[I][J],List,Filter);
   end;
 end;
end;
procedure TSpatialGrid91.SortRayHits(List:TSpatialOwnerList91;Origin:TVector3);
var I,J:Integer;
begin
 for I:=0 to List.Count-1 do
  for J:=0 to I-1 do begin
   if DistanceSpatial91(PositionSpatial91(List.Item(I).Position^),Origin)<DistanceSpatial91(PositionSpatial91(List.Item(J).Position^),Origin)then List.Exchange(I,J);
  end;
end;
end.
