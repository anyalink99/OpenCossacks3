unit SpatialBorder91;
{$C-}{$R-}{$Q-}{$B-}{$A4}
interface
uses SysUtils,SpatialQuery91;
type
 TBorderSettings91=class(TObject)
  Gap004:array[0..275]of Byte;Margin:Single;Gap11C:array[0..63]of Byte;Extend:Boolean;
 end;
 TBorderWorld91=class(TObject)
  Gap004:array[0..255]of Byte;Enabled:Boolean;Gap105:array[0..22]of Byte;Settings:TBorderSettings91;
 end;
 TBorderAncestor91=class(TObject)
  Gap004:array[0..83]of Byte;Parent:TBorderAncestor91;Gap05C:array[0..231]of Byte;World:TBorderWorld91;
 end;
 TBorderPartition91=class(TObject)
  Gap004:array[0..83]of Byte;Parent:TBorderAncestor91;Gap05C:array[0..71]of Byte;
  Columns,Rows:Integer;Width,Height,CellWidth,CellHeight:Single;
 end;
 TSpatialBorder91=class(TObject)
  Gap004:array[0..23]of Byte;Partition:TBorderPartition91;Col,Row:Integer;
  Gap028:array[0..15]of Byte;CachedX,CachedY:Single;CachedRect,ExpandedRect:TSpatialRect91;
  function CenterX:Single;
  function CenterY:Single;
  function BorderRect:TSpatialRect91;
  function RegularRect:TSpatialRect91;
 end;
implementation
function TSpatialBorder91.CenterX:Single;
begin
 if CachedX<>1048576 then Result:=CachedX
 else begin
  CachedX:=(Col*Partition.CellWidth+Partition.CellWidth*0.5)-
   (Partition.Columns div 2*Partition.CellWidth+Partition.Columns mod 2*0.5*Partition.CellWidth);
  Result:=CachedX;
 end;
end;
function TSpatialBorder91.CenterY:Single;
begin
 if CachedY<>1048576 then Result:=CachedY
 else begin
  CachedY:=(Row*Partition.CellHeight+Partition.CellHeight*0.5)-
   (Partition.Rows div 2*Partition.CellHeight+Partition.Rows mod 2*0.5*Partition.CellHeight);
  Result:=CachedY;
 end;
end;
function TSpatialBorder91.BorderRect:TSpatialRect91;
var Context:TBorderWorld91;X,Y,Margin:Single;
begin
 Context:=Partition.Parent.Parent.World;
 if Context.Enabled and Context.Settings.Extend then begin
  if ExpandedRect.Left<>1048576 then Result:=ExpandedRect
  else begin
   X:=CenterX;Y:=CenterY;Margin:=Context.Settings.Margin;
   if Col=0 then begin
    ExpandedRect.Left:=X-Partition.CellWidth*0.5-Margin;ExpandedRect.Right:=Partition.CellWidth*0.5+X;
   end else if Col=Partition.Columns-1 then begin
    ExpandedRect.Left:=X-Partition.CellWidth*0.5;ExpandedRect.Right:=Partition.CellWidth*0.5+X+Margin;
   end else begin
    ExpandedRect.Left:=X-Partition.CellWidth*0.5;ExpandedRect.Right:=Partition.CellWidth*0.5+X;
   end;
   if Row=0 then begin
    ExpandedRect.Top:=Y-Partition.CellHeight*0.5-Margin;ExpandedRect.Bottom:=Partition.CellHeight*0.5+Y;
   end else if Row=Partition.Rows-1 then begin
    ExpandedRect.Top:=Y-Partition.CellHeight*0.5;ExpandedRect.Bottom:=Partition.CellHeight*0.5+Y+Margin;
   end else begin
    ExpandedRect.Top:=Y-Partition.CellHeight*0.5;ExpandedRect.Bottom:=Partition.CellHeight*0.5+Y;
   end;
   Result:=ExpandedRect;
  end;
 end else begin
  if CachedRect.Left<>1048576 then Result:=CachedRect
  else begin
   X:=CenterX;Y:=CenterY;
   CachedRect.Left:=X-Partition.CellWidth*0.5;CachedRect.Top:=Y-Partition.CellHeight*0.5;
   CachedRect.Right:=Partition.CellWidth*0.5+X;CachedRect.Bottom:=Partition.CellHeight*0.5+Y;
   Result:=CachedRect;
  end;
 end;
end;
function TSpatialBorder91.RegularRect:TSpatialRect91;
var X,Y:Single;
begin
 if CachedRect.Left<>1048576 then Result:=CachedRect
 else begin
  X:=CenterX;Y:=CenterY;
  CachedRect.Left:=X-Partition.CellWidth*0.5;CachedRect.Top:=Y-Partition.CellHeight*0.5;
  CachedRect.Right:=Partition.CellWidth*0.5+X;CachedRect.Bottom:=Partition.CellHeight*0.5+Y;
  Result:=CachedRect;
 end;
end;
end.
