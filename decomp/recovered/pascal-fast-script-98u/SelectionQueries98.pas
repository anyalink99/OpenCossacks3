unit SelectionQueries98;
interface
uses ObjectSelection98,ScriptMapNative81;
type
 TSelectionQuad98=array[0..3]of TMapVector3;
 TQuerySpatial98=class(TMapWorldSpatialView)
 procedure QueryBoundsNative(Bounds:TSelectionQuad98;List:TMapApiListView;Player:TMapPlayerView);
 procedure QueryBoundsSpecialNative(Bounds:TSelectionQuad98;List:TMapApiListView;Player:TMapPlayerView);
 procedure QueryScreenNative(X1,Y1,X2,Y2:Integer;List:TMapApiListView;Player:TMapPlayerView);
 end;
 TSelectionQueries98=class(TObjectSelection98)
 public SpecialBounds:Boolean;
 procedure ApplyNative(List:TMapApiListView;Mode:Byte);
 procedure SelectBounds(Bounds:TSelectionQuad98;Mode:Byte;Player:TMapPlayerView);
 procedure SelectScreen(X1,Y1,X2,Y2:Integer;Mode:Byte;Player:TMapPlayerView);
 end;
implementation
procedure TQuerySpatial98.QueryBoundsNative(Bounds:TSelectionQuad98;List:TMapApiListView;Player:TMapPlayerView);begin end;
procedure TQuerySpatial98.QueryBoundsSpecialNative(Bounds:TSelectionQuad98;List:TMapApiListView;Player:TMapPlayerView);begin end;
procedure TQuerySpatial98.QueryScreenNative(X1,Y1,X2,Y2:Integer;List:TMapApiListView;Player:TMapPlayerView);begin end;
procedure TSelectionQueries98.ApplyNative(List:TMapApiListView;Mode:Byte);begin end;
procedure TSelectionQueries98.SelectBounds(Bounds:TSelectionQuad98;Mode:Byte;Player:TMapPlayerView);
begin if (Spatial<>nil) and (Mode<>0) then begin
Results.Clear;
if SpecialBounds then TQuerySpatial98(Spatial).QueryBoundsSpecialNative(Bounds,Results,Player)
else TQuerySpatial98(Spatial).QueryBoundsNative(Bounds,Results,Player);
ApplyNative(Results,Mode);
end;end;
procedure TSelectionQueries98.SelectScreen(X1,Y1,X2,Y2:Integer;Mode:Byte;Player:TMapPlayerView);
begin if (Spatial<>nil) and (Mode<>0) then begin
Results.Clear;
TQuerySpatial98(Spatial).QueryScreenNative(X1,Y1,X2,Y2,Results,Player);
ApplyNative(Results,Mode);
end;end;
end.
