unit TestPastTheEnd2;
{ More accesses past the end of arrays that the original makes and the port skips (see the PORT notes in
  XMapGenerator PortInMask (0x72489C, 0x7249AC, 0x725A68, 0x726AE8), XGameObjectsGrid 0x7C1998 and XProperty
  0x83ABAE), and the weather of XAir, which stays below 100 (so XClouds' [Weather div 10] stays inside).
  Build with --checks (range checks) to prove that the accesses stay inside the arrays. }

{$I oc3.inc}
{$R+}

interface

uses
  Classes, SysUtils, fpcunit, testregistry;

type
  TTestPastTheEnd2 = class(TTestCase)
  published
    procedure TestCastlePointAtTheEdgeOfTheMasks;
    procedure TestCastleRoadPastTheFirstColumn;
    procedure TestSmoothingBeforeTheFirstColumn;
    procedure TestLineFormationBehindTheLastRow;
    procedure TestShortRowOfACollisionMask;
    procedure TestWeatherStaysBelow100;
  end;

implementation

uses
  XProject, XRenderer, XTerrain, XTerrainBorders, XMapGenerator, XGameObject, XGameObjectsGrid, XProperty,
  OSWSerializer, XAir, XCollisionMask;

type
  { a project that has only a terrain (no constructors run: the generator reads only these fields) }
  TFakeTerrain = record
    Project: TXProject;
    Render: TXRender;
    Tree: TXRenderTree;
    Terrain: TXTerrain;
    Borders: TXTerrainBorders;
  end;

procedure MakeTerrain(out F: TFakeTerrain; W, H: Integer; Border: Single);
begin
  F.Project := TXProject(TXProject.NewInstance);
  F.Render := TXRender(TXRender.NewInstance);
  F.Tree := TXRenderTree(TXRenderTree.NewInstance);
  F.Terrain := TXTerrain(TXTerrain.NewInstance);
  F.Borders := TXTerrainBorders(TXTerrainBorders.NewInstance);
  F.Project.FRender := F.Render;
  F.Render.FRenderTree := F.Tree;
  F.Tree.FTerrain := F.Terrain;
  F.Terrain.FD4 := W;
  F.Terrain.FD8 := H;
  F.Terrain.FE8 := F.Borders;
  F.Borders.FBorderSize := Border;
end;

procedure FreeTerrain(var F: TFakeTerrain);
begin
  F.Borders.FreeInstance;
  F.Terrain.FreeInstance;
  F.Tree.FreeInstance;
  F.Render.FreeInstance;
  F.Project.FreeInstance;
end;

function CountMarks(const M: TXBoolMap): Integer;
var
  I, J: Integer;
begin
  Result := 0;
  for I := 0 to High(M) do
    for J := 0 to High(M[I]) do
      if M[I][J] then
        Inc(Result);
end;

procedure TTestPastTheEnd2.TestCastlePointAtTheEdgeOfTheMasks;
var
  F: TFakeTerrain;
  G: TXMapGenerator;
  N: Integer;
begin
  MakeTerrain(F, 20, 20, 0);
  G := TXMapGenerator.Create;
  try
    G.FProject := F.Project;
    N := Length(G.FMask3);                       { FSize * 3 + 3 }
    AssertEquals('mask rows', N, Length(G.FMask2));
    G.Sub_0072489C(3, 4);                        { row 3 + 10, column 4 + 10 }
    AssertTrue('point in the masks (3)', G.FMask3[13][14]);
    AssertTrue('point in the masks (2)', G.FMask2[13][14]);
    G.Sub_0072489C(-11, 0);                      { the row before the first one }
    G.Sub_0072489C(0, N - 10);                   { the column behind the last one }
    G.Sub_0072489C(N - 10, 0);                   { the row behind the last one }
    AssertEquals('only the point inside is marked (3)', 1, CountMarks(G.FMask3));
    AssertEquals('only the point inside is marked (2)', 1, CountMarks(G.FMask2));
    G.Sub_0072489C(N - 11, N - 11);              { the last cell }
    AssertTrue('last cell', G.FMask3[N - 1][N - 1] and G.FMask2[N - 1][N - 1]);
  finally
    G.FProject := nil;
    G.Free;
    FreeTerrain(F);
  end;
end;

procedure TTestPastTheEnd2.TestCastleRoadPastTheFirstColumn;
var
  F: TFakeTerrain;
  G: TXMapGenerator;
begin
  MakeTerrain(F, 20, 20, 0);
  G := TXMapGenerator.Create;
  try
    G.FProject := F.Project;
    { a road of radius 2 along the row 0 + 10 from column -12 + 10 to -8 + 10: its discs reach columns before 0 }
    G.Sub_007249AC(2, 0, -12, 0, -8);
    AssertTrue('road cells', CountMarks(G.FMask3) > 0);
    AssertEquals('both masks', CountMarks(G.FMask3), CountMarks(G.FMask2));
    AssertTrue('a cell of the road', G.FMask3[10][0]);
    AssertFalse('a cell away from the road', G.FMask3[10][8]);
  finally
    G.FProject := nil;
    G.Free;
    FreeTerrain(F);
  end;
end;

procedure TTestPastTheEnd2.TestSmoothingBeforeTheFirstColumn;
var
  F: TFakeTerrain;
  G: TXMapGenerator;
begin
  MakeTerrain(F, 20, 20, 0);
  G := TXMapGenerator.Create;
  try
    G.FProject := F.Project;
    { centre (-50 + 10, 10): every cell lies before the mask; nothing to smooth (the terrain is never reached) }
    G.Sub_00726AE8(-50, 0, 1, 3);
  finally
    G.FProject := nil;
    G.Free;
    FreeTerrain(F);
  end;
end;

procedure TTestPastTheEnd2.TestLineFormationBehindTheLastRow;
var
  G: TXGameObjectsGrid;
  O: array[0..2] of TComponent;
  I: Integer;
begin
  for I := 0 to 2 do
    O[I] := TComponent.Create(nil);
  G := TXGameObjectsGrid.Create;
  try
    G.Formation := 3;
    G.Columns := 1;
    G.Height := 3;
    SetLength(G.Cells, G.Height, G.Columns);
    G.MaxX := 0;
    G.MaxY := 2;
    for I := 0 to 2 do
      G.Cells[I][0] := TXGameObject(O[I]);       { only the Tag (TComponent) is touched }
    G.Sub_007C1998;                              { every other row: 0, 2 and 4 (behind the last row) }
    AssertTrue('row 0', G.Cells[0][0] = TXGameObject(O[0]));
    AssertTrue('row 1 empty', G.Cells[1][0] = nil);
    AssertTrue('row 2', G.Cells[2][0] = TXGameObject(O[1]));
    AssertEquals('tag of row 2', Sub_007C0438(0, 2), O[1].Tag);
    AssertEquals('tag of the row behind the last one, as in the original', Sub_007C0438(0, 4), O[2].Tag);
    G.Cells := nil;
  finally
    G.Free;
    for I := 0 to 2 do
      O[I].Free;
  end;
end;

procedure TTestPastTheEnd2.TestShortRowOfACollisionMask;
var
  Parser: TOSWParserEx;
  Root, Mask, Row: TOSWParserStruct;
  P: TXCollisionMaskProperty;
  I: Integer;
const
  Rows: array[0..2] of AnsiString = ('101', '1', '');
begin
  Parser := TOSWParserEx.Create;                 { reading }
  Root := TOSWParserStruct.Create(nil);
  Root.FParser := Parser;                        { the children take it over }
  P := TXCollisionMaskProperty.Create(nil);
  try
    Mask := TOSWParserStruct.Create(Root);
    Mask.FName := 'Mask';
    for I := 0 to 2 do
    begin
      Row := TOSWParserStruct.Create(Mask);
      Row.FName := IntToStr(I);
      Row.FValue := Rows[I];
    end;
    AssertTrue('loaded', P.LoadFromStruct(Root));
    AssertEquals('width of the first row', 3, P.Mask.Width);
    AssertEquals('rows', 3, P.Mask.Height);
    AssertTrue('0,0', P.Mask.Sub_0084A130(0, 0));
    AssertFalse('0,1', P.Mask.Sub_0084A130(0, 1));
    AssertTrue('0,2', P.Mask.Sub_0084A130(0, 2));
    AssertTrue('1,0', P.Mask.Sub_0084A130(1, 0));
    AssertFalse('1,1: the #0 behind the row', P.Mask.Sub_0084A130(1, 1));
    AssertFalse('1,2: behind the row', P.Mask.Sub_0084A130(1, 2));
    AssertFalse('2,0: empty row', P.Mask.Sub_0084A130(2, 0));
  finally
    P.Free;
    Root.FParser := nil;
    Root.Free;
    Parser.Free;
  end;
end;

procedure TTestPastTheEnd2.TestWeatherStaysBelow100;
var
  A: TXAir;
begin
  A := TXAir.Create;
  try
    A.Weather := 100;
    AssertEquals('clamped as in 0x58EAD0', 99, A.Weather);
    A.WeatherTarget := 250;
    AssertEquals('target clamped', 99, A.WeatherTarget);
  finally
    A.Free;
  end;
end;

initialization
  RegisterTest(TTestPastTheEnd2);
end.
