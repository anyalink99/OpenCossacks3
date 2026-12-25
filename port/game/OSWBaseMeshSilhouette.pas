unit OSWBaseMeshSilhouette;
{$I oc3.inc}

{ Mesh connectivity for shadow silhouettes (native unit OSWBaseMeshSilhouette, code 0x4F5220..0x4F576B).
  Field layout from port/decl; bodies from this repository's decomp/ recovery and the game disassembly. }

interface

uses Classes, OSWPersistentClasses, OSWScene, OSWSilhouette, OSWVectorLists, OSWVectorFileObjects;

type
  TFaceGroupConnectivity = class(TConnectivity)
  public
    FMeshObject: TMeshObject;                    { 24 }
    FOwnsVertices: Boolean;                      { 28 }
    procedure Clear; override;                                       { 0x4F5220 }
    constructor Create(APrecomputeFaceNormal: Boolean); override;    { 0x4F5264 }
    constructor Sub_004F52D8(AMeshObject: TMeshObject; APrecomputeFaceNormal: Boolean); { CreateFromMesh }
    destructor Destroy; override;                                    { 0x4F5328 }
    procedure Sub_004F52A0(AMeshObject: TMeshObject);                { SetMeshObject }
    procedure Sub_004F5354;                                          { RebuildEdgeList }
  end;

  TOSWBaseMeshConnectivity = class(TBaseConnectivity)
  public
    FGLBaseMesh: TOSWBaseMesh;                   { 08 }
    FFaceGroupConnectivityList: TList;           { 0C }
    function GetEdgeCount: Integer; override;                        { 0x4F56B8 }
    function GetFaceCount: Integer; override;                        { 0x4F56EC }
    constructor Create(APrecomputeFaceNormal: Boolean); override;    { 0x4F54E0 }
    constructor Sub_004F5534(TheBaseMesh: TOSWBaseMesh);             { CreateFromMesh }
    destructor Destroy; override;                                    { 0x4F5678 }
    procedure CreateSilhouette(const SilhouetteParameters: TOSWSilhouetteParameters;
      var ASilhouette: TOSWSilhouette; AddToSilhouette: Boolean); override; { 0x4F5608 }
    procedure Sub_004F5480(SaveFaceGroupConnectivity: Boolean);      { Clear }
    procedure Sub_004F5594(const Value: TOSWBaseMesh);               { SetGLBaseMesh }
    function Sub_004F56B0: Integer;                                  { ConnectivityCount }
    function Sub_004F5720(I: Integer): TFaceGroupConnectivity;       { GetFaceGroupConnectivity }
  end;

var
  { 0x8F20B8: class reference the game tests with `is` (0x4F5550, 0x4F55AA); nothing in the image stores into
    the slot, so it stays nil at run time and the test is always False. }
  G008F20B8: TClass = nil;

implementation

var
  G00902EE0: Integer;   { unit init counter }

function IsClass008F20B8(Obj: TObject): Boolean;
begin
  { System.@IsClass: (Obj <> nil) and Obj.InheritsFrom(Class) }
  Result := (Obj <> nil) and (G008F20B8 <> nil) and Obj.InheritsFrom(G008F20B8);
end;

{ TFaceGroupConnectivity }

procedure TFaceGroupConnectivity.Clear;
begin
  if FVertices <> nil then
  begin
    if FOwnsVertices then
      FVertices.Sub_004A96C4
    else
      FVertices := nil;
    inherited Clear;
    if (not FOwnsVertices) and (FMeshObject <> nil) then
      FVertices := FMeshObject.FVertices;
  end
  else
    inherited Clear;
end;

constructor TFaceGroupConnectivity.Create(APrecomputeFaceNormal: Boolean);
begin
  inherited Create(APrecomputeFaceNormal);
  FOwnsVertices := True;
end;

procedure TFaceGroupConnectivity.Sub_004F52A0(AMeshObject: TMeshObject);
begin
  Clear;
  FMeshObject := AMeshObject;
  if FOwnsVertices then
    FVertices.Free;
  FVertices := AMeshObject.FVertices;
  FOwnsVertices := False;
  Sub_004F5354;
end;

constructor TFaceGroupConnectivity.Sub_004F52D8(AMeshObject: TMeshObject; APrecomputeFaceNormal: Boolean);
begin
  Create(APrecomputeFaceNormal);
  Sub_004F52A0(AMeshObject);
end;

destructor TFaceGroupConnectivity.Destroy;
begin
  FVertices := nil;
  inherited Destroy;
end;

procedure TFaceGroupConnectivity.Sub_004F5354;
var
  I, J, N: Integer;
  FG: TFGVertexIndexList;
  T: PIntegerArray;
begin
  Clear;
  for I := 0 to FMeshObject.FFaceGroups.Count - 1 do
  begin
    FG := TFGVertexIndexList(FMeshObject.FFaceGroups.Sub_00509074(I));
    case Ord(FG.FMode) of
      0, 2:
        begin
          N := FG.Sub_00506734;
          for J := 0 to N - 1 do
          begin
            T := @FG.FVertexIndices.List^[J * 3];
            Sub_004C61D8(T^[0], T^[1], T^[2]);
          end;
        end;
      1:
        for J := 0 to FG.FVertexIndices.Count - 3 do
        begin
          T := @FG.FVertexIndices.List^[J];
          if (J and 1) = 0 then
            Sub_004C61D8(T^[0], T^[1], T^[2])
          else
            Sub_004C61D8(T^[2], T^[1], T^[0]);
        end;
      3:
        begin
          T := FG.FVertexIndices.List;
          for J := 2 to FG.FVertexIndices.Count - 1 do
            Sub_004C61D8(T^[0], T^[J - 1], T^[J]);
        end;
    end;
  end;
end;

{ TOSWBaseMeshConnectivity }

procedure TOSWBaseMeshConnectivity.Sub_004F5480(SaveFaceGroupConnectivity: Boolean);
var
  I: Integer;
begin
  if SaveFaceGroupConnectivity then
  begin
    for I := 0 to Sub_004F56B0 - 1 do
      Sub_004F5720(I).Clear;
  end
  else
  begin
    for I := 0 to Sub_004F56B0 - 1 do
      Sub_004F5720(I).Free;
    FFaceGroupConnectivityList.Clear;
  end;
end;

constructor TOSWBaseMeshConnectivity.Create(APrecomputeFaceNormal: Boolean);
begin
  FFaceGroupConnectivityList := TList.Create;
  inherited Create(APrecomputeFaceNormal);
end;

constructor TOSWBaseMeshConnectivity.Sub_004F5534(TheBaseMesh: TOSWBaseMesh);
begin
  Create(not IsClass008F20B8(TheBaseMesh));
  Sub_004F5594(TheBaseMesh);
end;

procedure TOSWBaseMeshConnectivity.Sub_004F5594(const Value: TOSWBaseMesh);
var
  I: Integer;
  Connectivity: TFaceGroupConnectivity;
begin
  Sub_004F5480(False);
  FGLBaseMesh := Value;
  FPrecomputeFaceNormal := not IsClass008F20B8(Value);
  FGLBaseMesh := Value;
  for I := 0 to Value.Sub_00509C98.Count - 1 do
  begin
    Connectivity := TFaceGroupConnectivity.Sub_004F52D8(Value.Sub_00509C98.Sub_004FB2F0(I),
      FPrecomputeFaceNormal);
    FFaceGroupConnectivityList.Add(Connectivity);
  end;
end;

procedure TOSWBaseMeshConnectivity.CreateSilhouette(const SilhouetteParameters: TOSWSilhouetteParameters;
  var ASilhouette: TOSWSilhouette; AddToSilhouette: Boolean);
var
  I: Integer;
begin
  if ASilhouette = nil then
    ASilhouette := TOSWSilhouette.Create
  else
    ASilhouette.Sub_004C5C94;
  for I := 0 to Sub_004F56B0 - 1 do
    Sub_004F5720(I).CreateSilhouette(SilhouetteParameters, ASilhouette, True);
end;

destructor TOSWBaseMeshConnectivity.Destroy;
begin
  Sub_004F5480(False);
  FFaceGroupConnectivityList.Free;
  inherited Destroy;
end;

function TOSWBaseMeshConnectivity.Sub_004F56B0: Integer;
begin
  Result := FFaceGroupConnectivityList.Count;
end;

function TOSWBaseMeshConnectivity.GetEdgeCount: Integer;
var
  I: Integer;
begin
  Result := 0;
  for I := 0 to Sub_004F56B0 - 1 do
    Result := Result + Sub_004F5720(I).GetEdgeCount;
end;

function TOSWBaseMeshConnectivity.GetFaceCount: Integer;
var
  I: Integer;
begin
  Result := 0;
  for I := 0 to Sub_004F56B0 - 1 do
    Result := Result + Sub_004F5720(I).GetFaceCount;
end;

function TOSWBaseMeshConnectivity.Sub_004F5720(I: Integer): TFaceGroupConnectivity;
begin
  Result := TFaceGroupConnectivity(FFaceGroupConnectivityList[I]);
end;

initialization
  Dec(G00902EE0);   { 0x4F5764 }
finalization
  Inc(G00902EE0);   { 0x4F5734 }
end.
