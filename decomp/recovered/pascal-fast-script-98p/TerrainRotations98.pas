unit TerrainRotations98;
interface
uses ScriptMapTypes81;
type
 TPatternCliffCell98=packed record
  Corners,Edges:array[0..1,0..1]of Byte;Tail:array[0..4]of Byte;
 end;
 TPatternHeights98=array[0..1,0..1]of Single;
 TTerrainRotations98=class
 function RotateTiles(Value:TMapTerrainCell;Angle:Single):TMapTerrainCell;
 function RotateCliffs(Value:TPatternCliffCell98;Angle:Single):TPatternCliffCell98;
 function RotateHeights(Value:TPatternHeights98;Angle:Single):TPatternHeights98;
 end;
function DegreesNative(Value:Single):Single;
function QuarterRoundNative(Value:Single):Integer;
implementation
function DegreesNative(Value:Single):Single;begin Result:=0;end;
function QuarterRoundNative(Value:Single):Integer;begin Result:=0;end;
function TTerrainRotations98.RotateTiles(Value:TMapTerrainCell;Angle:Single):TMapTerrainCell;
var I:Integer;
begin Result:=Value;if Angle<0 then Angle:=2*Pi+Angle;
for I:=1 to QuarterRoundNative(DegreesNative(Angle)/90) do begin
Result.Tiles[0,0]:=Value.Tiles[0,1];
Result.Tiles[1,0]:=Value.Tiles[0,0];
Result.Tiles[1,1]:=Value.Tiles[1,0];
Result.Tiles[0,1]:=Value.Tiles[1,1];
Value:=Result;end;end;
function TTerrainRotations98.RotateCliffs(Value:TPatternCliffCell98;Angle:Single):TPatternCliffCell98;
var I:Integer;
begin Result:=Value;if Angle<0 then Angle:=2*Pi+Angle;
for I:=1 to QuarterRoundNative(DegreesNative(Angle)/90) do begin
Result.Corners[0,0]:=Value.Corners[0,1];
Result.Corners[1,0]:=Value.Corners[0,0];
Result.Corners[1,1]:=Value.Corners[1,0];
Result.Corners[0,1]:=Value.Corners[1,1];
Result.Edges[0,0]:=Value.Edges[0,1];
Result.Edges[1,0]:=Value.Edges[0,0];
Result.Edges[1,1]:=Value.Edges[1,0];
Result.Edges[0,1]:=Value.Edges[1,1];
Value:=Result;end;end;
function TTerrainRotations98.RotateHeights(Value:TPatternHeights98;Angle:Single):TPatternHeights98;
var I:Integer;
begin Result:=Value;if Angle<0 then Angle:=2*Pi+Angle;
for I:=1 to QuarterRoundNative(DegreesNative(Angle)/90) do begin
Result[0,0]:=Value[1,0];
Result[0,1]:=Value[0,0];
Result[1,1]:=Value[0,1];
Result[1,0]:=Value[1,1];
Value:=Result;end;end;
end.
