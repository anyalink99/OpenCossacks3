unit TerrainPatternTags98;
interface
uses ScriptMapNative81;
type
 TPatternTagGrid98=class(TMapGridOwnerView)
 private Pad060:array[0..4]of Byte;
 public Notify:Boolean;
 end;
 TPatternContext98=class(TMapPatternsView)
 public Reserved00C:Integer;World:Pointer;Grid:TPatternTagGrid98;
 end;
 TTerrainPatternTags98=class
 public Owner:TPatternContext98;
 function Tag(X,Y:Integer):Integer;
 procedure SetEnabled(X,Y:Integer;AValue:Boolean);
 end;
implementation
function TTerrainPatternTags98.Tag(X,Y:Integer):Integer;
begin
if (X> -Owner.Grid.Height div 2) and (X<Owner.Grid.Height div 2) and (Y> -Owner.Grid.Width div 2) and (Y<Owner.Grid.Width div 2) then
Result:=Owner.Grid.Cells[X+Owner.Grid.Height div 2,Y+Owner.Grid.Width div 2].BaseTag;
end;
procedure TTerrainPatternTags98.SetEnabled(X,Y:Integer;AValue:Boolean);
begin Owner.Map.SetEnabled(X+Owner.Map.Height div 2,Y+Owner.Map.Width div 2,AValue);end;
end.
