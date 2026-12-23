unit TestSpacePartition;
{ The space partition reaches its world through Parent (TXShadowMap) .Parent (TXRenderTree): the horizon render
  (+144, enabled +104) with the terrain borders (+11C: border size +118, enabled +15C) decides whether the outer
  sectors reach out by the border size; the water manager is the terrain's (+B4, +E0). The camera's fog distance
  reads the corners of the shadow map's view frustum (render tree +C4, +174, corners +64).
  The objects are made with NewInstance only (zeroed fields, no constructor), so no scene or GL is needed. }

{$I oc3.inc}

interface

uses
  Classes, SysUtils, fpcunit, testregistry, OSWVectorTypes, OSWScene, XSpacePartition, XShadowMap, XRenderer,
  XHorizonRender, XTerrainBorders, XTerrain, XViewFrustum, XCamera, XWater;

type
  TTestSpacePartition = class(TTestCase)
  private
    FTree: TXRenderTree;
    FHorizon: TXHorizonRender;
    FBorders: TXTerrainBorders;
    FShadow: TXShadowMap;
    FPartition: TXSpacePartition;
    FTerrain: TXTerrain;
  protected
    procedure SetUp; override;
    procedure TearDown; override;
  published
    procedure TestBorderSettings;
    procedure TestBorderRectDisabled;
    procedure TestBorderRectExtended;
    procedure TestBorderRectHorizonOff;
    procedure TestWaterManager;
    procedure TestFrustumCorners;
    procedure TestCircleQuery;
  end;

implementation

uses
  OSWPersistentClasses;

procedure TTestSpacePartition.SetUp;
begin
  FTree := TXRenderTree(TXRenderTree.NewInstance);
  FHorizon := TXHorizonRender(TXHorizonRender.NewInstance);
  FBorders := TXTerrainBorders(TXTerrainBorders.NewInstance);
  FShadow := TXShadowMap(TXShadowMap.NewInstance);
  FPartition := TXSpacePartition(TXSpacePartition.NewInstance);
  FTerrain := TXTerrain(TXTerrain.NewInstance);
  FTree.FHorizonRender := FHorizon;
  FTree.FTerrain := FTerrain;
  FTree.FShadowMap := FShadow;
  FHorizon.FTerrainBorders := FBorders;
  FShadow.FParent := FTree;
  FPartition.FParent := FShadow;
  { a 3 x 3 grid of 10 x 20 sectors }
  FPartition.FCountX := 3;
  FPartition.FCountY := 3;
  FPartition.FSectorWidth := 10;
  FPartition.FSectorHeight := 20;
end;

procedure TTestSpacePartition.TearDown;
begin
  FPartition.FreeInstance;
  FShadow.FreeInstance;
  FBorders.FreeInstance;
  FHorizon.FreeInstance;
  FTerrain.FreeInstance;
  FTree.FreeInstance;
end;

procedure TTestSpacePartition.TestBorderSettings;
begin
  AssertFalse('enabled default', WorldBorderEnabled(FTree));
  AssertFalse('extend default', WorldBorderExtend(FTree));
  FHorizon.FEnabled := True;
  FBorders.FEnabled := True;
  FBorders.FBorderSize := 7.5;
  AssertTrue('enabled', WorldBorderEnabled(FTree));
  AssertTrue('extend', WorldBorderExtend(FTree));
  AssertEquals('margin', 7.5, WorldBorderMargin(FTree), 0);
end;

procedure TTestSpacePartition.TestBorderRectDisabled;
var
  S: TXSpaceSector;
  R: TXSpaceRect;
begin
  FBorders.FBorderSize := 7.5;
  S := TXSpaceSector.Create(FPartition);
  try
    R := S.BorderRect;                         { sector (0, 0): centre (-10, -20) }
    AssertEquals('left', -15, R.Left, 1e-5);
    AssertEquals('right', -5, R.Right, 1e-5);
    AssertEquals('top', -30, R.Top, 1e-5);
    AssertEquals('bottom', -10, R.Bottom, 1e-5);
  finally
    S.Free;
  end;
end;

procedure TTestSpacePartition.TestBorderRectExtended;
var
  S: TXSpaceSector;
  R: TXSpaceRect;
begin
  FHorizon.FEnabled := True;
  FBorders.FEnabled := True;
  FBorders.FBorderSize := 7.5;
  S := TXSpaceSector.Create(FPartition);
  try
    R := S.BorderRect;                         { the corner sector reaches out on the left and the top }
    AssertEquals('left', -22.5, R.Left, 1e-5);
    AssertEquals('right', -5, R.Right, 1e-5);
    AssertEquals('top', -37.5, R.Top, 1e-5);
    AssertEquals('bottom', -10, R.Bottom, 1e-5);
  finally
    S.Free;
  end;
end;

procedure TTestSpacePartition.TestBorderRectHorizonOff;
var
  S: TXSpaceSector;
  R: TXSpaceRect;
begin
  FHorizon.FEnabled := False;
  FBorders.FEnabled := True;
  FBorders.FBorderSize := 7.5;
  S := TXSpaceSector.Create(FPartition);
  try
    R := S.BorderRect;
    AssertEquals('left', -15, R.Left, 1e-5);
    AssertEquals('top', -30, R.Top, 1e-5);
  finally
    S.Free;
  end;
end;

procedure TTestSpacePartition.TestWaterManager;
var
  W: TObject;
begin
  AssertNull('no water manager', WaterManager(FPartition));
  W := TObject.Create;
  try
    {$PUSH}{$OBJECTCHECKS OFF} { any object stands for the water manager here }
    FTerrain.FE0 := TXWaterManager(W);
    {$POP}
    AssertSame('water manager of the terrain', W, WaterManager(FPartition));
  finally
    FTerrain.FE0 := nil;
    W.Free;
  end;
end;

procedure TTestSpacePartition.TestFrustumCorners;
var
  F: TXViewFrustum;
  C: TXRenderFrustumCorners;
  I: Integer;
begin
  F := TXViewFrustum(TXViewFrustum.NewInstance);
  try
    for I := 0 to 7 do
    begin
      F.FCorners[I][0] := I;
      F.FCorners[I][1] := 10 + I;
      F.FCorners[I][2] := 20 + I;
    end;
    FShadow.FFrustum := F;
    C := Sub_FrustumCorners(FTree);
    AssertEquals('V64', 0, C.V64[0], 0);
    AssertEquals('V70', 11, C.V70[1], 0);
    AssertEquals('V7C', 22, C.V7C[2], 0);
    AssertEquals('V88', 3, C.V88[0], 0);
    AssertEquals('V94', 14, C.V94[1], 0);
    AssertEquals('VA0', 25, C.VA0[2], 0);
    AssertEquals('VAC', 6, C.VAC[0], 0);
    AssertEquals('VB8', 27, C.VB8[2], 0);
  finally
    FShadow.FFrustum := nil;
    F.FreeInstance;
  end;
end;

{ 0x50FF64: a circle meets a box when its centre is inside or an edge is nearer than the radius; the corners are
  (left, top), (right, top), (right, bottom), (left, bottom). The port once mixed left/top of one corner with
  right/bottom of another, so boxes away from the middle of the map were missed or found by mistake. }
procedure TTestSpacePartition.TestCircleQuery;
var
  P: TXSpacePartition;
  O: TOSWBaseSceneObject;
  C: TXSpaceChild;
  L: TPersistentObjectList;
  B: TXSpaceAABB;

  function Hits(X, Y, R: Single): Integer;
  begin
    L.Clear;
    P.QueryDecalsCircle(L, X, Y, R);
    Result := L.Count;
  end;

  procedure Place(X, Z: Single);
  begin
    O.Position.Sub_00890CA4(X, 0, Z);
    C.SetEnabled(False);
    C.SetEnabled(True);
  end;

begin
  P := TXSpacePartition.Create(nil);
  O := TOSWBaseSceneObject.Create(nil);
  L := TPersistentObjectList.Create;
  try
    L.OwnsItems := False;
    P.SetDimensions(64, 64, 2, 2);
    O.Position.Sub_00890CA4(20, 0, 5);
    C := P.AddSpaceChild(O);
    C.FBoundingData := 1;
    B.Min[0] := -0.25; B.Min[1] := -0.25; B.Min[2] := -0.25;
    B.Max[0] := 0.25; B.Max[1] := 0.25; B.Max[2] := 0.25;
    C.SetBox(B);
    C.SetCustomBoxAndRefresh(True);
    C.SetEnabled(True);
    AssertEquals('inside', 1, Hits(20.1, 5.1, 0.01));
    AssertEquals('right of it, near', 1, Hits(20.75, 5, 0.6));
    AssertEquals('left of it, near', 1, Hits(19.25, 5, 0.6));
    AssertEquals('below it, near', 1, Hits(20, 5.75, 0.6));
    AssertEquals('above it, near', 1, Hits(20, 4.25, 0.6));
    AssertEquals('right of it, too far', 0, Hits(20.95, 5, 0.6));
    Place(10, -10);
    AssertEquals('on the other diagonal, too far', 0, Hits(8.5, -8.5, 1));
    AssertEquals('at the corner, near', 1, Hits(9.5, -9.5, 0.4));
  finally
    L.Free;
    P.FreeSpaceChildren;
    O.Free;
    P.Free;
  end;
end;

initialization
  RegisterTest(TTestSpacePartition);
end.
