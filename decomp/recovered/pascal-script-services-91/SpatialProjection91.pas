unit SpatialProjection91;
{$C-}{$R-}{$Q-}{$B-}{$A4}
interface
uses SysUtils,ScriptNative80;
type
 TProjectionVector491=packed record X,Y,Z,W:Single;end;
 TProjectionCube91=array[0..7]of TProjectionVector491;
 TProjectionQuad91=array[0..3]of TVector3;
 TProjectionBuffer91=class(TObject)
  function Height:Integer;
  function Project(const V:TVector3):TVector3;
 end;
 TProjectionScene91=class(TObject)Gap004:array[0..75]of Byte;Buffer:TProjectionBuffer91;end;
 TSpatialProjection91=class(TObject)
  Gap004:array[0..87]of Byte;Scene:TProjectionScene91;
  function Intersects(Left,Top,Right,Bottom:Integer;const Cube:TProjectionCube91;Precise:Boolean):Boolean;
 end;
function ProjectionXYZ91(const V:TProjectionVector491):TVector3;
function ProjectionQuadRect91(const Quad:TProjectionQuad91;var Contains:Boolean;Left,Right,Top,Bottom:Single):Boolean;
implementation
function TProjectionBuffer91.Height:Integer;begin raise Exception.Create('Native viewport height');end;
function TProjectionBuffer91.Project(const V:TVector3):TVector3;begin raise Exception.Create('Native projected vector3 result');end;
function ProjectionXYZ91(const V:TProjectionVector491):TVector3;begin raise Exception.Create('Native XYZ extraction');end;
function ProjectionQuadRect91(const Quad:TProjectionQuad91;var Contains:Boolean;Left,Right,Top,Bottom:Single):Boolean;begin raise Exception.Create('Native polygon/rectangle test');end;
function TSpatialProjection91.Intersects(Left,Top,Right,Bottom:Integer;const Cube:TProjectionCube91;Precise:Boolean):Boolean;
var Inside:Boolean;MaxZIndex:Integer;
 Vertices:array[0..7]of TVector3;Quad:TProjectionQuad91;MinZIndex:Integer;
 MinX,MaxX,MinZ,MaxZ:Single;MinXIndex,MaxXIndex:Integer;Projected:TVector3;I:Integer;
 function CheckCorner(Index:Integer):Boolean;
 var Other,J:Integer;
 begin
  Other:=-1;
  for J:=0 to 7 do
   if (J<>Index)and(Cube[J].X=Cube[Index].X)and(Cube[J].Z=Cube[Index].Z)then begin Other:=J;Break;end;
  if Other>=0 then begin
   if Cube[Index].Y=Cube[MaxZIndex].Y then begin
    Quad[0]:=Vertices[MaxZIndex];Quad[1]:=Vertices[Index];Quad[2]:=Vertices[Other];Quad[3]:=Vertices[MinZIndex];
   end else begin
    Quad[0]:=Vertices[MaxZIndex];Quad[1]:=Vertices[Other];Quad[2]:=Vertices[Index];Quad[3]:=Vertices[MinZIndex];
   end;
   Result:=ProjectionQuadRect91(Quad,Inside,Left,Right,Top,Bottom);
  end;
 end;
begin
 MinX:=2147483648.0;MaxX:=-2147483648.0;MinZ:=2147483648.0;MaxZ:=-2147483648.0;
 MinXIndex:=-1;MaxXIndex:=-1;MaxZIndex:=-1;MinZIndex:=-1;
 for I:=0 to 7 do begin
  Projected:=Scene.Buffer.Project(ProjectionXYZ91(Cube[I]));Projected.Z:=Scene.Buffer.Height-Projected.Y;
  Vertices[I]:=Projected;
  if Projected.X<MinX then begin MinX:=Projected.X;MinXIndex:=I;end;
  if Projected.X>MaxX then begin MaxX:=Projected.X;MaxXIndex:=I;end;
  if Projected.Z<MinZ then begin MinZ:=Projected.Z;MinZIndex:=I;end;
  if Projected.Z>MaxZ then begin MaxZ:=Projected.Z;MaxZIndex:=I;end;
 end;
 if not Precise then begin
  if (Left>MaxX)or(Top>MaxZ)or(Right<MinX)or(Bottom<MinZ)then Result:=False else Result:=True;
 end else begin
  if (Left>MaxX)or(Top>MaxZ)or(Right<MinX)or(Bottom<MinZ)then Result:=False else Result:=True;
  if Result then begin
   Inside:=((Left>=MinX)and(Right<=MaxX)and(Top>=MinZ)and(Bottom<=MaxZ))or
    ((Left<=MinX)and(Right>=MaxX)and(Top<=MinZ)and(Bottom>=MaxZ));
   if (not Inside)and(MaxXIndex<>MinZIndex)and(MaxXIndex<>MaxZIndex)and(MinXIndex<>MinZIndex)and(MinXIndex<>MaxZIndex)then begin
    if (not CheckCorner(MinXIndex))and(not CheckCorner(MaxXIndex))then Result:=False else Result:=True;
   end;
  end;
 end;
end;
end.
