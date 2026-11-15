unit ObjectSelection98;
interface
uses ScriptMapNative81;
type
 TSelectionList98=class(TMapApiListView)
 function IndexOfNative(Value:TObject):Integer;
 end;
 TSelectionSpatial98=class(TMapWorldSpatialView)
 procedure QueryPointNative(List:TMapApiListView;X,Y:Single);
 procedure QueryRectNative(List:TMapApiListView;X1,Y1,X2,Y2:Single);
 end;
 TObjectSelection98=class
 public Owner:TMapWorldView;Selected,Results:TSelectionList98;
 procedure Slot0;virtual;
 procedure AddObject(Value:TObject);virtual;
 procedure RemoveObject(Value:TObject);virtual;
 procedure ClearSelection;virtual;
 function CountNative:Integer;
 function Item(Index:Integer):TObject;
 function Contains(Value:TObject):Boolean;
 procedure RemoveAll;
 procedure Clear;
 function Spatial:TMapWorldSpatialView;
 procedure SelectArea(ReplaceSelection:Boolean;X1,Y1,X2,Y2:Single);
 end;
implementation
function TSelectionList98.IndexOfNative(Value:TObject):Integer;begin Result:=0;end;
procedure TSelectionSpatial98.QueryPointNative(List:TMapApiListView;X,Y:Single);begin end;
procedure TSelectionSpatial98.QueryRectNative(List:TMapApiListView;X1,Y1,X2,Y2:Single);begin end;
procedure TObjectSelection98.Slot0;begin end;
procedure TObjectSelection98.AddObject(Value:TObject);begin end;
procedure TObjectSelection98.RemoveObject(Value:TObject);begin end;
procedure TObjectSelection98.ClearSelection;begin end;
function TObjectSelection98.CountNative:Integer;begin Result:=0;end;
function TObjectSelection98.Item(Index:Integer):TObject;
begin if (Index>=0) and (Index<CountNative) then Result:=Selected.Item(Index) else Result:=nil;end;
function TObjectSelection98.Contains(Value:TObject):Boolean;
begin Result:=Selected.IndexOfNative(Value)>=0;end;
procedure TObjectSelection98.RemoveAll;
begin while CountNative>0 do RemoveObject(Item(0));end;
procedure TObjectSelection98.Clear;
begin ClearSelection;end;
function TObjectSelection98.Spatial:TMapWorldSpatialView;
begin Result:=Owner.Spatial;end;
procedure TObjectSelection98.SelectArea(ReplaceSelection:Boolean;X1,Y1,X2,Y2:Single);
var I:Integer;
begin if Spatial<>nil then begin
Results.Clear;
if (X1=X2) and (Y1=Y2) then TSelectionSpatial98(Spatial).QueryPointNative(Results,X1,-Y1)
else begin
if X1=X2 then X2:=X1+0.1;
if Y1=Y2 then Y2:=Y1+0.1;
TSelectionSpatial98(Spatial).QueryRectNative(Results,X1,-Y1,X2,-Y2);
end;
if ReplaceSelection then begin ClearSelection;for I:=0 to Results.Count-1 do AddObject(Results.Item(I));end
else for I:=0 to Results.Count-1 do
if Contains(Results.Item(I)) then RemoveObject(Results.Item(I)) else AddObject(Results.Item(I));
end;end;
end.
