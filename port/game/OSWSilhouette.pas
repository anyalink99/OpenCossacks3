unit OSWSilhouette;
{$I oc3.inc}

{ Silhouettes and face/edge connectivity (native unit OSWSilhouette, code 0x4C5BF0..0x4C62B3; class TOSWSilhouette
  0x4C5AB0). Field layout from port\decl\OSWSilhouette.pas; every routine written from the disassembly of
  decomp/game-g/cossacks.exe. In-memory data only. }

interface

uses
  Classes, SysUtils, OSWVectorTypes, OSWGeometry, OSWVectorLists;

type
  TOSWSilhouetteStyle = (ssOmni, ssParallel);

  { 28 bytes (TOSWSilhouette.FParameters, +10..+2B) }
  TOSWSilhouetteParameters = record
    SeenFrom: TAffineVector;                     { 00 }
    LightDirection: TAffineVector;               { 0C }
    Style: TOSWSilhouetteStyle;                  { 18 }
    CappingRequired: Boolean;                    { 19 }
  end;
  POSWSilhouetteParameters = ^TOSWSilhouetteParameters;

  TOSWSilhouette = class(TObject)
  public
    FVertices: TVectorList;                      { 04 }
    FIndices: TIntegerList;                      { 08 }
    FCapIndices: TIntegerList;                   { 0C }
    FParameters: TOSWSilhouetteParameters;       { 10 }
    constructor Create; virtual;                                     { 0x4C5BF0 }
    destructor Destroy; override;                                    { 0x4C5C54 }
    procedure Sub_004C5C94;                                          { Flush }
    property Vertices: TVectorList read FVertices;
    property Indices: TIntegerList read FIndices;
    property CapIndices: TIntegerList read FCapIndices;
    property Parameters: TOSWSilhouetteParameters read FParameters write FParameters;
  end;

  TBaseConnectivity = class(TObject)
  public
    FPrecomputeFaceNormal: Boolean;              { 04 }
    function GetEdgeCount: Integer; virtual;                         { 0x4C5CE0, VMT +00 }
    function GetFaceCount: Integer; virtual;                         { 0x4C5CE4, VMT +04 }
    constructor Create(APrecomputeFaceNormal: Boolean); virtual;     { 0x4C5CB4 }
    procedure CreateSilhouette(const SilhouetteParameters: TOSWSilhouetteParameters;
      var ASilhouette: TOSWSilhouette; AddToSilhouette: Boolean); virtual;   { 0x4C5CD8 (empty) }
    property EdgeCount: Integer read GetEdgeCount;
    property FaceCount: Integer read GetFaceCount;
  end;

  TConnectivity = class(TBaseConnectivity)
  public
    FEdgeVertices: TIntegerList;                 { 08 }
    FEdgeFaces: TIntegerList;                    { 0C }
    FFaceVisible: TByteList;                     { 10 }
    FFaceVertexIndex: TIntegerList;              { 14 }
    FFaceNormal: TAffineVectorList;              { 18 }
    FVertexMemory: TIntegerList;                 { 1C }
    FVertices: TAffineVectorList;                { 20 }
    function GetEdgeCount: Integer; override;                        { 0x4C60A8 }
    function GetFaceCount: Integer; override;                        { 0x4C60B8 }
    constructor Create(APrecomputeFaceNormal: Boolean); override;    { 0x4C5CE8 }
    destructor Destroy; override;                                    { 0x4C5D8C }
    procedure CreateSilhouette(const SilhouetteParameters: TOSWSilhouetteParameters;
      var ASilhouette: TOSWSilhouette; AddToSilhouette: Boolean); override;  { 0x4C5E38 }
    procedure Clear; virtual;                                        { 0x4C5DF4, VMT +10 }
    function Sub_004C60C0(const SeenFrom: TAffineVector; ASilhouette: TOSWSilhouette;
      Index: Integer): Integer;                                      { ReuseOrFindVertexID }
    function Sub_004C6140(Index0, Index1, FaceID: Integer): Integer; { AddIndexedEdge }
    function Sub_004C61D8(Index0, Index1, Index2: Integer): Integer; { AddIndexedFace }
  end;

implementation

{ TOSWSilhouette }

{ 0x4C5BF0 }
constructor TOSWSilhouette.Create;
begin
  inherited Create;
  FVertices := TVectorList.Create;
  FIndices := TIntegerList.Create;
  FCapIndices := TIntegerList.Create;
end;

{ 0x4C5C54 }
destructor TOSWSilhouette.Destroy;
begin
  FCapIndices.Free;
  FIndices.Free;
  FVertices.Free;
  inherited Destroy;
end;

{ 0x4C5C94 }
procedure TOSWSilhouette.Sub_004C5C94;
begin
  FVertices.Sub_004A96B8;
  FIndices.Sub_004A96B8;
  FCapIndices.Sub_004A96B8;
end;

{ TBaseConnectivity }

{ 0x4C5CB4 }
constructor TBaseConnectivity.Create(APrecomputeFaceNormal: Boolean);
begin
  FPrecomputeFaceNormal := APrecomputeFaceNormal;
end;

{ 0x4C5CD8 }
procedure TBaseConnectivity.CreateSilhouette(const SilhouetteParameters: TOSWSilhouetteParameters;
  var ASilhouette: TOSWSilhouette; AddToSilhouette: Boolean);
begin
end;

{ 0x4C5CE0 }
function TBaseConnectivity.GetEdgeCount: Integer;
begin
  Result := 0;
end;

{ 0x4C5CE4 }
function TBaseConnectivity.GetFaceCount: Integer;
begin
  Result := 0;
end;

{ TConnectivity }

{ 0x4C5CE8: the game does not call the inherited constructor }
constructor TConnectivity.Create(APrecomputeFaceNormal: Boolean);
begin
  FFaceVisible := TByteList.Create;
  FFaceVertexIndex := TIntegerList.Create;
  FFaceNormal := TAffineVectorList.Create;
  FEdgeVertices := TIntegerList.Create;
  FEdgeFaces := TIntegerList.Create;
  FPrecomputeFaceNormal := APrecomputeFaceNormal;
  FVertexMemory := TIntegerList.Create;
  FVertices := TAffineVectorList.Create;
end;

{ 0x4C5D8C }
destructor TConnectivity.Destroy;
begin
  Clear;
  FFaceVisible.Free;
  FFaceVertexIndex.Free;
  FFaceNormal.Free;
  FEdgeVertices.Free;
  FEdgeFaces.Free;
  FVertexMemory.Free;
  if FVertices <> nil then
    FVertices.Free;
  inherited Destroy;
end;

{ 0x4C5DF4 }
procedure TConnectivity.Clear;
begin
  FEdgeVertices.Sub_004A96C4;
  FEdgeFaces.Sub_004A96C4;
  FFaceVisible.Sub_004A96C4;
  FFaceVertexIndex.Sub_004A96C4;
  FFaceNormal.Sub_004A96C4;
  FVertexMemory.Sub_004A96C4;
  if FVertices <> nil then
    FVertices.Sub_004A96C4;
end;

{ 0x4C5E38 }
procedure TConnectivity.CreateSilhouette(const SilhouetteParameters: TOSWSilhouetteParameters;
  var ASilhouette: TOSWSilhouette; AddToSilhouette: Boolean);
var
  I, F0, F1, R0, R1, R2: Integer;
  FaceIndex: PIntegerArray;
  EdgePair: PIntegerArray;
  FaceIsVisible: Boolean;
  N: TAffineVector;
begin
  if ASilhouette = nil then
    ASilhouette := TOSWSilhouette.Create
  else if not AddToSilhouette then
    ASilhouette.Sub_004C5C94;
  FVertexMemory.Sub_004A96B8;
  FaceIndex := PIntegerArray(FFaceVertexIndex.List);
  for I := 0 to GetFaceCount - 1 do
  begin
    if FPrecomputeFaceNormal then
      FaceIsVisible := Sub_004A2A20(SilhouetteParameters.SeenFrom, FVertices.List^[FaceIndex^[0]],
        FFaceNormal.List^[I]) >= 0
    else
    begin
      Sub_004A5654(FVertices.List^[FaceIndex^[0]], FVertices.List^[FaceIndex^[1]],
        FVertices.List^[FaceIndex^[2]], N);
      FaceIsVisible := Sub_004A2A20(SilhouetteParameters.SeenFrom, FVertices.List^[FaceIndex^[0]], N) >= 0;
    end;
    FFaceVisible.Sub_004AA8B4(I, Ord(FaceIsVisible));
    if (not FaceIsVisible) and SilhouetteParameters.CappingRequired then
    begin
      { the game evaluates the third vertex first }
      R2 := Sub_004C60C0(SilhouetteParameters.SeenFrom, ASilhouette, FaceIndex^[2]);
      R1 := Sub_004C60C0(SilhouetteParameters.SeenFrom, ASilhouette, FaceIndex^[1]);
      R0 := Sub_004C60C0(SilhouetteParameters.SeenFrom, ASilhouette, FaceIndex^[0]);
      ASilhouette.FCapIndices.Sub_004AA5D0(R0, R1, R2);
    end;
    FaceIndex := PIntegerArray(@FaceIndex^[3]);
  end;
  for I := 0 to GetEdgeCount - 1 do
  begin
    F0 := FEdgeFaces.Sub_004AA618(I * 2);
    F1 := FEdgeFaces.Sub_004AA618(I * 2 + 1);
    if (F1 = -1) or (PByteArray(FFaceVisible.List)^[F0] <> PByteArray(FFaceVisible.List)^[F1]) then
    begin
      EdgePair := PIntegerArray(@PIntegerArray(FEdgeVertices.List)^[I * 2]);
      if PByteArray(FFaceVisible.List)^[F0] = 0 then
      begin
        R0 := Sub_004C60C0(SilhouetteParameters.SeenFrom, ASilhouette, EdgePair^[0]);
        R1 := Sub_004C60C0(SilhouetteParameters.SeenFrom, ASilhouette, EdgePair^[1]);
        ASilhouette.FIndices.Sub_004AA598(R0, R1);
      end
      else if F1 > -1 then
      begin
        R0 := Sub_004C60C0(SilhouetteParameters.SeenFrom, ASilhouette, EdgePair^[0]);
        R1 := Sub_004C60C0(SilhouetteParameters.SeenFrom, ASilhouette, EdgePair^[1]);
        ASilhouette.FIndices.Sub_004AA598(R1, R0);
      end;
    end;
  end;
end;

{ 0x4C60A8 }
function TConnectivity.GetEdgeCount: Integer;
begin
  Result := FEdgeVertices.Count div 2;
end;

{ 0x4C60B8 }
function TConnectivity.GetFaceCount: Integer;
begin
  Result := FFaceVisible.Count;
end;

{ 0x4C60C0 }
function TConnectivity.Sub_004C60C0(const SeenFrom: TAffineVector; ASilhouette: TOSWSilhouette;
  Index: Integer): Integer;
var
  OldCount, I: Integer;
  P: PInteger;
begin
  if Index >= FVertexMemory.Count then
  begin
    OldCount := FVertexMemory.Count;
    FVertexMemory.Count := Index + 1;
    for I := OldCount to FVertexMemory.Count - 1 do
      PIntegerArray(FVertexMemory.List)^[I] := -1;
  end;
  P := @PIntegerArray(FVertexMemory.List)^[Index];
  if P^ = -1 then
    P^ := ASilhouette.FVertices.Sub_004AA1A0(FVertices.List^[Index], 1);
  Result := P^;
end;

{ 0x4C6140 }
function TConnectivity.Sub_004C6140(Index0, Index1, FaceID: Integer): Integer;
var
  I: Integer;
  E: PIntegerArray;
begin
  E := PIntegerArray(FEdgeVertices.List);
  for I := 0 to GetEdgeCount - 1 do
  begin
    if ((Index0 = E^[0]) and (Index1 = E^[1])) or ((Index1 = E^[0]) and (Index0 = E^[1])) then
    begin
      FEdgeFaces.Sub_004AA664(I * 2 + 1, FaceID);
      Result := I * 2 + 1;   { as in the game (not the edge index) }
      Exit;
    end;
    E := PIntegerArray(@E^[2]);
  end;
  FEdgeVertices.Sub_004AA598(Index0, Index1);
  FEdgeFaces.Sub_004AA598(FaceID, -1);
  Result := GetEdgeCount - 1;
end;

{ 0x4C61D8 }
function TConnectivity.Sub_004C61D8(Index0, Index1, Index2: Integer): Integer;
var
  N: TAffineVector;
  FaceID: Integer;
begin
  FFaceVertexIndex.Sub_004AA5D0(Index0, Index1, Index2);
  if FPrecomputeFaceNormal then
  begin
    Sub_004A5654(FVertices.List^[Index0], FVertices.List^[Index1], FVertices.List^[Index2], N);
    FFaceNormal.Sub_004A9C10(N);
  end;
  FaceID := FFaceVisible.Sub_004AA888(0);
  Sub_004C6140(Index0, Index1, FaceID);
  Sub_004C6140(Index1, Index2, FaceID);
  Sub_004C6140(Index2, Index0, FaceID);
  Result := FaceID;
end;

end.
