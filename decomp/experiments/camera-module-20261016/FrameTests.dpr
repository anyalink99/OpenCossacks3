program FrameTests;
{$APPTYPE CONSOLE}
uses SysUtils,CameraFrame;
var A,Track:TCameraFrame;T,R:TTransformData;Times:TProgressTime;
    I,Checks:Integer;Expected:Single;
 Manager:TMotionManager;Terrain:TTerrain;BoundsList:TVectorList;
 Zero,XAxis,ZAxis:TVector3;Scene:TBoundsScene;
procedure Check(Condition:Boolean;const Name:string);
begin Inc(Checks);if not Condition then begin Writeln('FAILED: ',Name);Halt(1);end;end;
procedure Near(Value,Expected:Single;const Name:string);
begin Check(Abs(Value-Expected)<0.001,Name);end;
procedure Init;
begin
 FillChar(A,SizeOf(A),0);FillChar(Track,SizeOf(Track),0);
 FillChar(T,SizeOf(T),0);FillChar(R,SizeOf(R),0);
 A.Transform:=@R;A.TargetObject:=@Track;Track.Transform:=@T;
 A.FollowTime:=1000;A.MinTargetHeight:=100;A.MinRelativeHeight:=200;
 A.MaxTargetHeight:=1;A.SmoothRelative.Z:=10;A.Value3B0:=100;
 A.SkipHeight:=True;FixtureTerrain:=0;FixtureTracked:=nil;FixtureCell:=nil;
 FillChar(Manager,SizeOf(Manager),0);FillChar(Terrain,SizeOf(Terrain),0);
 Manager.Context:=@Terrain;A.Presets:=@Manager;
 FillChar(BoundsList,SizeOf(BoundsList),0);A.Bounds:=@BoundsList;
 FillChar(Zero,SizeOf(Zero),0);XAxis:=Zero;ZAxis:=Zero;XAxis.X:=1;ZAxis.Z:=1;
 ZeroVector:=@Zero;AxisX:=@XAxis;AxisZ:=@ZAxis;FixtureInside:=True;
 FillChar(FixtureVertices,SizeOf(FixtureVertices),0);FixtureZoneCount:=0;
end;
begin
 Checks:=0;Init;
 Check(SizeOf(A)=$3D4,'native object size');
 Check(Integer(@A.SmoothRelative)-Integer(@A)=$300,'smooth relative offset');
 Check(Integer(@A.Timer2E8)-Integer(@A)=$2E8,'timer offset');
 Check(Integer(@A.FollowTime)-Integer(@A)=$228,'integer period offset');
 for I:=0 to 20 do begin
  Init;FixtureTracked:=@Track;T.Vector.X:=10;A.Mode1C9:=True;
  A.Factor1C0:=I;Times.DeltaTime:=0.5;UpdateDynModes(@A,Times);
  Expected:=I*0.5;if Expected>10 then Expected:=10;
  Near(A.SmoothTarget.X,Expected,'dynamic target step');
  Near(A.SmoothTarget.Y,0,'dynamic target y');
 end;
 for I:=0 to 12 do begin
  Init;FixtureTracked:=@Track;A.Mode1CB:=True;A.Factor1C0:=100;
  A.Factor1CC:=I;A.Factor1D0:=0;A.Factor1D4:=2;A.Factor1D8:=0;
  Times.DeltaTime:=1;UpdateDynModes(@A,Times);
  Near(A.SmoothRelative.X,I,'relative follow radius');
  Near(A.SmoothRelative.Y,2,'relative follow offset');
 end;
 for I:=0 to 10 do begin
  Init;A.MarkedObject:=@Track;T.Vector.X:=100;
  UpdateMarked(@A,I/10);Near(A.SmoothTarget.X,I*10,'marked target interpolation');
  Init;A.MarkedObject:=@Track;T.Vector.X:=100;T.Vector.Y:=70;
  A.Flag26C:=True;A.SmoothTarget.Y:=3;UpdateMarked(@A,I/10);
  Near(A.SmoothTarget.Y,3,'marked preserve height');
 end;
 Init;A.MarkedObject:=@Track;T.Vector.X:=100;UpdateMarked(@A,5);
 Near(A.SmoothTarget.X,100,'marked factor saturation');
 Init;A.MarkedObject:=@Track;A.Flags29C:=[8];A.MarkedRelative.X:=40;
 A.Value21C:=1;UpdateMarked(@A,1);Near(A.SmoothRelative.X,40,'marked relative blend');
 Check(not (8 in A.Flags29C),'marked completion flag');
 for I:=1 to 20 do begin
  Init;A.Flags29C:=[2];A.Value230:=0.25;A.Value22C:=0.25;
  A.CurrentDirection.X:=1;A.RequestedDirection.X:=1;A.Value288:=I;A.Value2A8:=1;
  UpdateFree(@A,False,1);Near(A.SmoothTarget.X,I,'free movement timer');
  Near(A.Timer2B0,0,'free timer consumed');
 end;
 Init;A.Flags29C:=[2];A.Value22C:=0.25;A.CurrentDirection.X:=1;
 A.Value288:=10;A.Value2A8:=1;UpdateFree(@A,False,0.25);
 Near(A.SmoothTarget.X,0,'timer strict period boundary');
 Near(A.Timer2B0,0.25,'timer pending boundary');
 UpdateFree(@A,False,0.25);Near(A.SmoothTarget.X,5,'timer next step');
 Init;A.Flags29C:=[2];A.Value22C:=0;A.Value288:=10;UpdateFree(@A,False,1);
 Near(A.Timer2B0,0,'zero period disabled');
 for I:=1 to 10 do begin
  Init;A.Flags29C:=[2];A.Value22C:=0.25;A.Value288:=I;A.CurrentDirection.X:=1;
  A.Value2A8:=1;A.SmoothTarget.Y:=50;UpdateElastic(@A,False,1);
  Near(A.SmoothTarget.X,I,'elastic movement timer');
  Near(A.Height320,49/99,'elastic normalized height');
 end;
 Init;A.Flags29C:=[7];A.Value1F0:=-2;A.Value1F4:=2;
 A.Value1F8:=-3;A.Value1FC:=3;A.SmoothTarget.X:=100;A.SmoothTarget.Z:=-100;
 UpdateFree(@A,False,0);Near(A.SmoothTarget.X,2,'free x bounds');
 Near(A.SmoothTarget.Z,-3,'free z bounds');
 for I:=0 to 10 do begin
  Init;FixtureTerrain:=I;Near(TerrainHeight(@A,5,6),I,'base terrain height');
  FixtureCell:=@Track;T.Vector.Y:=10;Near(TerrainHeight(@A,5,6),17,'cell terrain maximum');
 end;
 Init;A.SmoothTarget.X:=30;A.SmoothTarget.Y:=4;
 Near(TCameraFrameView(@A).ComputeBoundedTarget.X,30,'empty bounds preserve target');
 BoundsList.Count:=1;FixtureVertices[0].X:=2;
 Near(TCameraFrameView(@A).ComputeBoundedTarget.Y,4,'inside bounds preserve height');
 FixtureInside:=False;FixtureClosest.X:=7;FixtureClosest.Z:=8;A.BoundInset:=0;
 Near(TCameraFrameView(@A).ComputeBoundedTarget.X,7,'nearest bound projection');
 Near(TCameraFrameView(@A).ComputeBoundedTarget.Y,4,'projection keeps target height');
 Init;BoundsList.Count:=1;FixtureVertices[0].X:=10;FixtureVertices[0].Z:=20;
 A.Value338:=3;RebuildVisibleBounds(@A);Check(BoundsList.Count=4,'one point expanded to four');
 Near(FixtureVertices[0].X,13,'expanded point x');Near(FixtureVertices[0].Z,23,'expanded point z');
 Near(FixtureVertices[2].X,7,'opposite expanded x');Near(FixtureVertices[2].Z,17,'opposite expanded z');
 Init;Scene.Zones:=@Scene;A.ExclusionList:=@Scene;FixtureZoneCount:=1;
 FixtureZones[0].Active:=True;FixtureZones[0].Kind:=0;FixtureZones[0].Position.X:=5;
 FixtureZones[0].Position.Y:=100;FixtureZones[0].Position.Z:=9;RebuildBounds(@A);
 Check(BoundsList.Count=1,'single active zone hull');Near(FixtureVertices[0].Y,0,'hull flattens height');
 Init;FixtureZoneCount:=0;A.ExclusionList:=nil;RebuildBounds(@A);
 Check(BoundsList.Count=0,'missing scene clears bounds');
 for I:=0 to 10 do begin
  Init;A.Flag115:=True;A.OtherDestX:=100;A.OtherDestZ:=50;A.Value11C:=1;
  Times.DeltaTime:=I/10;UpdateOtherMovement(@A,Times);
  Near(A.SmoothTarget.X,I*10,'other target interpolation');Near(A.SmoothTarget.Z,I*5,'other z interpolation');
 end;
 Writeln('{"status":"passed","checks":',Checks,'}');
end.
