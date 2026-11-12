unit HeightSlope92;
{$C-}{$R-}{$Q-}{$B-}{$A4}
interface
uses ScriptMapNative81,ScriptMapGlobals81,SysUtils;
type THeightSlope92=class(TMapHeightValuesView)
 function AdjacentMark(X,Y:Integer):Byte;
 function SlopeZ(X,Y,Step:Integer):Single;
 function SampleVertex(X,Y:Integer):Single;
end;
function MaximumPattern92(const Pattern:TMapPatternCell):ShortInt;
implementation
function MaximumPattern92(const Pattern:TMapPatternCell):ShortInt;begin raise Exception.Create('Native maximum pattern height');end;
function THeightSlope92.AdjacentMark(X,Y:Integer):Byte;
var H:ShortInt;I,J,NX,NY:Integer;
begin
 if CellBounds(X shr 1,Y shr 1)then begin
  H:=Patterns[X shr 1,Y shr 1].Heights[X and 1,Y and 1];
  for I:=-1 to 1 do for J:=-1 to 1 do
   if(I<>0)or(J<>0)then begin
    NX:=I*2+X;NY:=J*2+Y;
    if CellBounds(NX shr 1,NY shr 1)and
     (Patterns[NX shr 1,NY shr 1].Heights[NX and 1,NY and 1]=H+1)and
     (Patterns[NX shr 1,NY shr 1].Marks[NX and 1,NY and 1]<>0)then begin
     Result:=Patterns[X shr 1,Y shr 1].Marks[X and 1,Y and 1];Exit;
    end;
   end;
  Result:=0;
 end else Result:=0;
end;
function THeightSlope92.SlopeZ(X,Y,Step:Integer):Single;
var A,B:Single;Direction,Normal:TMapVector3;
begin
 if CellBounds(X,Y)and CellBounds(X,Y+Step)then begin
  if AdjacentMark(X,Y)<>0 then A:=PatternHighest(Patterns[X,Y])+Vertices[X,Y]+0.5
  else A:=Patterns[X,Y].HeightOffset+Vertices[X,Y];
  if AdjacentMark(X,Y+Step)<>0 then B:=PatternHighest(Patterns[X,Y+Step])+Vertices[X,Y+Step]+0.5
  else B:=Patterns[X,Y+Step].HeightOffset+Vertices[X,Y+Step];
  Direction.X:=0;Direction.Y:=A-B;Direction.Z:=1;
  NormalizeMapVector(Direction);Normal:=CrossMapVector(Direction,XAxis);NormalizeMapVector(Normal);
  Result:=TerrainRadiansToDegrees(TerrainArcCos(Normal.Y));
 end else Result:=0;
end;
function THeightSlope92.SampleVertex(X,Y:Integer):Single;
begin
 Result:=Pattern(X,Height-Y).HeightOffset+Value(X,Y);
 if(X<Width)and(Y<Height)then
  if(LowestNearbyPattern(X*2,(Height-Y)*2)=Pattern(X,Height-Y).HeightOffset)then
   if Pattern(X,Height-Y).Marks[0,0]=1 then
   if(LowestNearbyPattern(X*2,(Height-Y)*2)=MaximumPattern92(Pattern(X,Height-Y))-1)or
     (LowestNearbyPattern(X*2,(Height-Y)*2)=MaximumPattern92(Pattern(X-1,Height-Y))-1)or
     (LowestNearbyPattern(X*2,(Height-Y)*2)=MaximumPattern92(Pattern(X,Height-Y-1))-1)or
     (LowestNearbyPattern(X*2,(Height-Y)*2)=MaximumPattern92(Pattern(X-1,Height-Y-1))-1)then
    Result:=Result+0.5;
end;
end.
