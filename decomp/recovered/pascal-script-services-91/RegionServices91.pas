unit RegionServices91;
{$C-}{$R-}{$Q-}{$B-}{$A4}
interface
uses ScriptMapNative81;
type TRegionServices91=class(TMapRegionView)
 procedure UpdateCollision(Collision:TMapObjectCollisionView;Left,Top,Right,Bottom:Integer);
 end;
implementation
procedure TRegionServices91.UpdateCollision(Collision:TMapObjectCollisionView;Left,Top,Right,Bottom:Integer);
var Index:Integer;Accepted,OldInside,NewInside:Boolean;
begin
 if Pending then Exit;
 if Enabled then begin
  Accepted:=Qualifies(Collision);
  OldInside:=MapRegionContains(Left,Top,GridMinX,GridMinY,GridMaxX,GridMaxY)or
   MapRegionContains(Right,Top,GridMinX,GridMinY,GridMaxX,GridMaxY)or
   MapRegionContains(Right,Bottom,GridMinX,GridMinY,GridMaxX,GridMaxY)or
   MapRegionContains(Left,Bottom,GridMinX,GridMinY,GridMaxX,GridMaxY);
  if not Accepted and not OldInside then Exit;
  NewInside:=MapRegionContains(Collision.MinX,Collision.MinY,GridMinX,GridMinY,GridMaxX,GridMaxY)or
   MapRegionContains(Collision.MaxX,Collision.MinY,GridMinX,GridMinY,GridMaxX,GridMaxY)or
   MapRegionContains(Collision.MaxX,Collision.MaxY,GridMinX,GridMinY,GridMaxX,GridMaxY)or
   MapRegionContains(Collision.MinX,Collision.MaxY,GridMinX,GridMinY,GridMaxX,GridMaxY);
  if(not Accepted and NewInside)or not(OldInside xor NewInside)then Exit;
  Index:=Objects.IndexOf(Collision.Obj);
  if Index>=0 then begin
   if not NewInside and RemoveObjectAt(Index)then Leave(Collision.Obj);
  end else if NewInside and AddObject(Collision.Obj,False)then Enter(Collision.Obj);
 end;
end;
end.
