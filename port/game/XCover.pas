unit XCover;
{$I oc3.inc}

{ Ground cover (native unit XCover, 0x0057490C..0x0057684B): the cover meshes with their distance LOD lists, the
  cover objects (per terrain tile material: mesh/material indices and frequencies), their libraries and the cover
  manager that loads the cover description and brackets the cover rendering of XHeightField. Every routine was
  translated from the disassembly of the game executable; this repository's decomp/ recovery bodies were used as
  hints only. Instance sizes from the native VMTs: TXLODData $1C, TXLODDataList 8, TXCoverMesh $134 (parent
  TOSWBaseMesh $DC), TXCoverMeshLibrary $14, TXCoverObj $38, TXCoverObjLibrary 8, TXCoverLibrary 8,
  TXCoverManager $AC. Nothing of this unit is streamed in binary form (the description is a parser file). }

interface

uses
  Classes, SysUtils, OSWVectorTypes, OSWGeometry, OSWPersistentClasses, OSWVectorLists, OSWMisc, OSWTexture,
  OSWContext, OSWScene, OSWSerializer, OSWVectorFileObjects;

type
  TXCoverMeshLibrary = class;

  { distance level of a cover mesh (one mesh file) }
  TXLODData = class(TObject)
  public
    FDMin: Single;                               { 04 }
    FDMax: Single;                               { 08 }
    FDMinSquared: Single;                        { 0C }
    FDMaxSquared: Single;                        { 10 }
    FIndex: Integer;                             { 14 }
    FFile: string;                               { 18 }
    procedure Sub_0057490C(Value: Single);       { SetDMin }
    procedure Sub_00574928(Value: Single);       { SetDMax }
  end;

  TXLODDataList = class(TObject)
  public
    FItems: TPersistentObjectList;               { 04 }
    constructor Create;                          { 0x574944 }
    destructor Destroy; override;                { 0x574988 }
    function Sub_005749C0: TXLODData;            { Add }
    function Sub_00574A00: Integer;              { Count }
    procedure Sub_00574A08;                      { Clean (free the items) }
    function Sub_00574A14(Index: Integer): TXLODData; { Get }
  end;

  TXCoverMesh = class(TOSWBaseMesh)
  public
    FLibrary: TXCoverMeshLibrary;                { E0 owner library (render counters) }
    FLODList: TXLODDataList;                     { E4 }
    FHandles: TPersistentObjectList;             { E8 display list handles, one per mesh object }
    FMeshIndex: Integer;                         { EC mesh object rendered }
    FDMax: Single;                               { F0 }
    FDMaxSquared: Single;                        { F4 }
    FFadeScale: Boolean;                         { F8 }
    FFadeDMin: Single;                           { FC }
    FFadeDMinSquared: Single;                    { 100 }
    FFadePower: Single;                          { 104 }
    FFadeMaxScaleX: Single;                      { 108 }
    FFadeMinScaleX: Single;                      { 10C }
    FFadeMaxScaleY: Single;                      { 110 }
    FFadeMinScaleY: Single;                      { 114 }
    FFadeMaxScaleZ: Single;                      { 118 }
    FFadeMinScaleZ: Single;                      { 11C }
    FWavingFreq: Single;                         { 120 }
    FWavingAmp: Single;                          { 124 }
    FTranslate: TAffineVector;                   { 128 }
    procedure Sub_00574BDC(Value: Single);       { SetDMax }
    procedure Sub_00574C00(Value: Single);       { SetFadeDMin }
    constructor Create(AOwner: TComponent); override;                            { 0x574C24 }
    destructor Destroy; override;                                                { 0x574D2C }
    procedure Sub_004C99A8; override;                                            { 16 DestroyHandle 0x574B7C }
    function Sub_004C9928(var rci: TRenderContextInfo): Cardinal; override;      { 19 GetHandle 0x574A28 }
    procedure Sub_004C9A0C(var rci: TRenderContextInfo); override;               { 36 BuildList 0x574D70 }
    procedure Sub_004CBF58(var rci: TRenderContextInfo; ARenderSelf, ARenderChildren: Boolean); override; { 38 DoRender 0x574DB0 }
    procedure Sub_00574E0C(Node: TOSWParserStruct);                              { load from the description }
    function Sub_005752B4(DistSquared: Single): Integer;                         { LOD index for a squared distance }
    procedure Sub_00575308(const Pos, Dir, Up: TVector);                         { immediate-mode draw }
    procedure Sub_00575478(const Pos, Dir, Up: TVector; DistSquared: Single);    { draw with distance fading }
    procedure Sub_005756B4(const Pos, Dir, Up: TVector);                         { draw with waving texcoords }
    procedure Sub_0057588C(const Pos, Dir, Up: TVector; DistSquared: Single);    { fading and waving }
    function Sub_00575B34: Integer;                                              { triangle count of the mesh object }
  end;

  TXCoverMeshLibrary = class(TObject)
  public
    FItems: TPersistentObjectList;               { 04 }
    F8: Single;                                  { 08 time (set by XHeightField each progress) }
    FC: Integer;                                 { 0C meshes rendered }
    F10: Integer;                                { 10 triangles rendered }
    constructor Create;                          { 0x575B74 }
    destructor Destroy; override;                { 0x575BC8 }
    function Sub_00575C00: TXCoverMesh;          { Add }
    procedure Sub_00575C2C;                      { Clean }
    function Sub_00575C38(Index: Integer): TXCoverMesh; { Get }
    procedure Sub_00575C4C(Node: TOSWParserStruct); { load 'meshes' }
  end;

  { one cover kind of a tile material }
  TXCoverObj = class(TObject)
  public
    F4: TIntegerList;                            { 04 meshindices }
    F8: TSingleList;                             { 08 meshfreqs }
    FC: TIntegerList;                            { 0C materialindices }
    F10: Single;                                 { 10 MaxFreq }
    F14: Single;                                 { 14 AverageFreq }
    F18: Single;                                 { 18 MinFreq }
    F1C: Single;                                 { 1C LerpPower }
    F20: Single;                                 { 20 Depth }
    F24: Single;                                 { 24 AverageDist }
    F28: Single;                                 { 28 Rand }
    F2C: Integer;                                { 2C Season }
    F30: Integer;                                { 30 NumCells }
    F34: Single;                                 { 34 sum of the mesh frequencies (1 if ~0) }
    constructor Create;                          { 0x575CB8 }
    destructor Destroy; override;                { 0x575D54 }
    procedure Sub_00575D94(Node: TOSWParserStruct); { load }
  end;

  TXCoverObjLibrary = class(TObject)
  public
    FItems: TPersistentObjectList;               { 04 }
    constructor Create;                          { 0x57607C }
    destructor Destroy; override;                { 0x5760C0 }
    function Sub_005760F8: TXCoverObj;           { Add }
    function Sub_0057611C: Integer;              { Count }
    procedure Sub_00576124;                      { Clean }
    function Sub_00576130(Index: Integer): TXCoverObj; { Get }
    procedure Sub_00576144(Node: TOSWParserStruct); { load 'objects' }
  end;

  TXCoverLibrary = class(TObject)
  public
    FItems: TPersistentObjectList;               { 04 }
    constructor Create;                          { 0x5761B0 }
    destructor Destroy; override;                { 0x5761F4 }
    function Sub_0057622C: TXCoverObjLibrary;    { Add }
    function Sub_00576250: Integer;              { Count }
    procedure Sub_00576258;                      { Clean }
    function Sub_00576264(Index: Integer): TXCoverObjLibrary; { Get }
    procedure Sub_00576278(Node: TOSWParserStruct); { load 'tiles' }
  end;

  TXCoverManager = class(TObject)
  public
    Materials: TOSWMaterialLibrary; { 04 }
    FMatLibFile: String; { 08 }
    FDepthMax: Single; { 0C }
    DepthMaxSquared: Single; { 10 }
    Covers: TXCoverLibrary; { 14 }
    Meshes: TXCoverMeshLibrary; { 18 }
    Member0002: TOSWLibMaterial; { 1C material of the cover pass (item 0) }
    Member0705: TVector; { 20 saved front ambient }
    Member0706: TVector; { 30 saved front diffuse }
    Member0707: TVector; { 40 saved front emission }
    Member0710: TVector; { 50 saved front specular }
    Member0019: TVector; { 60 saved back ambient }
    Member0020: TVector; { 70 saved back diffuse }
    Member0021: TVector; { 80 saved back emission }
    Member0023: TVector; { 90 saved back specular }
    FTwoSideLightLerp: Boolean; { A0 }
    Member1231: Single; { A4 front/back light lerp factor }
    FAdvanceMode: Boolean; { A8 }
    procedure SetDepthMax(Value: Single);        { 0x5765B8 }
    constructor Create;                          { 0x5765D4 }
    destructor Destroy; override;                { 0x576660 }
    procedure Sub_005762E4(var rci: TRenderContextInfo); { begin the cover pass }
    procedure Sub_005764F0(var rci: TRenderContextInfo); { end the cover pass }
    procedure Sub_005766A0(const FileName: String); { load the description file }
    procedure Sub_005766F8(Node: TOSWParserStruct); { load from the description }
  end;

  { compatibility accessor: XHeightField reads the item count of the cover object lists as F8 (TBaseList.FCount
    at +8) }
  TXCoverBaseListHelper = class helper for TBaseList
  public
    function GetF8: Integer; inline;
    property F8: Integer read GetF8;
  end;

implementation

uses
  D7Compare, OSWOpenGL, OSWXOpenGL, OSWState, OSWApplicationFileIO;

const
  { PORT: the Single at 0x008F6180 (initial value 1.0) is reached only through the pointer slot 0x008FC250 and
    only by this unit; no code of the image writes it, so it is constant 1.0. The products are kept. }
  G008F6180: Single = 1.0;

{ TXCoverBaseListHelper }

function TXCoverBaseListHelper.GetF8: Integer;
begin
  Result := FCount;
end;

{ TXLODData }

procedure TXLODData.Sub_0057490C(Value: Single);
begin
  FDMin := Value;
  FDMinSquared := FDMin * FDMin;
end;

procedure TXLODData.Sub_00574928(Value: Single);
begin
  FDMax := Value;
  FDMaxSquared := FDMax * FDMax;
end;

{ TXLODDataList }

constructor TXLODDataList.Create;
begin
  inherited Create;
  FItems := TPersistentObjectList.Create;
end;

destructor TXLODDataList.Destroy;
begin
  Sub_00574A08;
  FItems.Free;
  inherited Destroy;
end;

function TXLODDataList.Sub_005749C0: TXLODData;
begin
  Result := TXLODData.Create;
  Result.Sub_0057490C(0);
  Result.Sub_00574928(0);
  Result.FIndex := 0;
  Result.FFile := '';
  FItems.Sub_0089DD90(Result);
end;

function TXLODDataList.Sub_00574A00: Integer;
begin
  Result := FItems.FCount;
end;

procedure TXLODDataList.Sub_00574A08;
begin
  FItems.Clean;
end;

function TXLODDataList.Sub_00574A14(Index: Integer): TXLODData;
begin
  Result := TXLODData(FItems.Sub_0089DF30(Index));
end;

{ TXCoverMesh }

procedure TXCoverMesh.Sub_00574BDC(Value: Single);
begin
  FDMax := Value;
  FDMaxSquared := FDMax * FDMax;
end;

procedure TXCoverMesh.Sub_00574C00(Value: Single);
begin
  FFadeDMin := Value;
  FFadeDMinSquared := FFadeDMin * FFadeDMin;
end;

constructor TXCoverMesh.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FObjectStyle := FObjectStyle + [osDirectDraw];   { set constant 0x574D28 = 1 }
  SetVisible(False);
  FHandles := nil;
  FMeshIndex := 0;
  FLODList := TXLODDataList.Create;
  FDMax := 0;
  FDMaxSquared := 0;
  FFadeScale := False;
  FFadeDMin := 0;
  FFadeDMinSquared := 0;
  FFadePower := 2.0;
  FFadeMaxScaleX := 1.3;
  FFadeMinScaleX := 0;
  FFadeMaxScaleY := 1.3;
  FFadeMinScaleY := 0;
  FFadeMaxScaleZ := 2.0;
  FFadeMinScaleZ := 0;
  FWavingFreq := 0;
  FWavingAmp := 0;
  FTranslate := NullVector;
end;

destructor TXCoverMesh.Destroy;
begin
  FLODList.Free;
  Sub_004C99A8;
  FHandles.Free;
  inherited Destroy;
end;

procedure TXCoverMesh.Sub_004C99A8;
var
  I: Integer;
begin
  if FHandles <> nil then
    for I := 0 to FHandles.FCount - 1 do
      if FHandles.Sub_0089DF30(I) <> nil then
      begin
        FHandles.Sub_0089DF30(I).Free;
        FHandles.Sub_0089E030(I, nil);
      end;
  inherited Sub_004C99A8;   { 0x509A80 }
end;

function TXCoverMesh.Sub_004C9928(var rci: TRenderContextInfo): Cardinal;
begin
  if FHandles = nil then
    FHandles := TPersistentObjectList.Create;
  if Sub_00509C98.FCount > FHandles.FCount then
    FHandles.Sub_0089E0F0(Sub_00509C98.FCount);
  if FHandles.Sub_0089DF30(FMeshIndex) = nil then
    FHandles.Sub_0089E030(FMeshIndex, TOSWListHandle.Create);
  if TOSWListHandle(FHandles.Sub_0089DF30(FMeshIndex)).Handle = 0 then
  begin
    TOSWListHandle(FHandles.Sub_0089DF30(FMeshIndex)).Sub_004C06C0;
    glNewList(TOSWListHandle(FHandles.Sub_0089DF30(FMeshIndex)).Handle, GL_COMPILE);
    try
      Sub_004C9A0C(rci);
    finally
      glEndList;
    end;
  end;
  Result := TOSWListHandle(FHandles.Sub_0089DF30(FMeshIndex)).Handle;
end;

procedure TXCoverMesh.Sub_004C9A0C(var rci: TRenderContextInfo);
begin
  if (FMeshIndex >= 0) and (FMeshIndex < Sub_00509C98.FCount) then
    Sub_00509C98.Sub_004FB2F0(FMeshIndex).Sub_004FA860(rci);   { mesh object slot $6C BuildList }
end;

procedure TXCoverMesh.Sub_004CBF58(var rci: TRenderContextInfo; ARenderSelf, ARenderChildren: Boolean);
var
  Lib: TXCoverMeshLibrary;
begin
  if ARenderSelf then
  begin
    if Ord(FNormalsOrientation) = 1 then
      rci.GLStates.Sub_0088F970;
    glCallList(Sub_004C9928(rci));
    if Ord(FNormalsOrientation) <> 0 then
      rci.GLStates.Sub_0088F970;
    Lib := FLibrary;
    Inc(Lib.FC);
    Inc(Lib.F10, Sub_00575B34);
  end;
end;

procedure TXCoverMesh.Sub_00574E0C(Node: TOSWParserStruct);
var
  Files, Child: TOSWParserStruct;
  I: Integer;
  D: TXLODData;
  S: String;
begin
  FLODList.Sub_00574A08;
  Sub_00509C98.Clear;
  Sub_004C99A8;
  FScaling.Sub_00890D00(Node.Sub_008974F4('Scale', XYZVector, 3));
  FDirection.Sub_00890CD0(Node.Sub_00896CD4('Direction', XHmgVector, 4));
  FUp.Sub_00890CD0(Node.Sub_00896CD4('Up', YHmgVector, 4));
  Sub_00574BDC(Node.Sub_00896B1C('DMax', 0) * G008F6180);
  Files := Node.Sub_008959F8('Files');
  if Files <> nil then
    for I := 0 to Files.Sub_008959B0 - 1 do
    begin
      Child := Files.Sub_00895D5C(I);
      D := FLODList.Sub_005749C0;
      D.Sub_0057490C(Child.Sub_00896B1C('DMin', 0) * G008F6180);
      D.Sub_00574928(Child.Sub_00896B1C('DMax', 0) * G008F6180);
      D.FIndex := FLODList.Sub_00574A00 - 1;
      S := Child.Sub_00896BAC('file', '');
      D.FFile := S;
      if OSWApplicationFileIO.Sub_004C3618(S) then
        Sub_00509648(S);                                    { slot $DC AddDataFromFile }
    end;
  FFadeScale := Node.Sub_008967B4('FadeScale', False);
  Sub_00574C00(Node.Sub_00896B1C('FadeDMin', 0));
  FFadePower := Node.Sub_00896B1C('FadePower', 2.0);
  FFadeMaxScaleX := Node.Sub_00896B1C('FadeMaxScaleX', 1.3);
  FFadeMinScaleX := Node.Sub_00896B1C('FadeMinScaleX', 0);
  FFadeMaxScaleY := Node.Sub_00896B1C('FadeMaxScaleY', 1.3);
  FFadeMinScaleY := Node.Sub_00896B1C('FadeMinScaleY', 0);
  FFadeMaxScaleZ := Node.Sub_00896B1C('FadeMaxScaleZ', 2.0);
  FFadeMinScaleZ := Node.Sub_00896B1C('FadeMinScaleZ', 0);
  FWavingFreq := Node.Sub_00896B1C('WavingFreq', 0);
  FWavingAmp := Node.Sub_00896B1C('WavingAmp', 0);
  FTranslate := Node.Sub_008974F4('Translate', NullVector, 3);
  if not OSWGeometry.Sub_004A3858(FTranslate, NullVector) then
    FMeshObjects.Sub_004FB3C4(FTranslate);
end;

function TXCoverMesh.Sub_005752B4(DistSquared: Single): Integer;
var
  I: Integer;
begin
  Result := FLODList.Sub_00574A00 - 1;
  for I := FLODList.Sub_00574A00 - 1 downto 0 do
    if NotTrue(FLODList.Sub_00574A14(I).FDMinSquared > DistSquared) then
    begin
      Result := I;
      Break;
    end;
end;

{ the vertex and normal matrices of a cover instance: M = (Up x Dir * Sx, Up * Sy, Dir * Sz, Pos),
  N = M with the translation row replaced by WHmgVector }
procedure CoverMatrices(const S: TVector; const Pos, Dir, Up: TVector; var M, N: TMatrix);
begin
  OSWGeometry.Sub_004A36F8(OSWGeometry.Sub_004A2A94(Up, Dir), S[0], M[0]);
  OSWGeometry.Sub_004A36F8(Up, S[1], M[1]);
  OSWGeometry.Sub_004A36F8(Dir, S[2], M[2]);
  OSWGeometry.Sub_004A229C(M[3], Pos);
  N := M;
  N[3] := WHmgVector;
end;

{ the fade of the scale with the (clamped) squared distance }
procedure CoverFade(Mesh: TXCoverMesh; DistSquared: Single; var S: TVector);
var
  T: Single;
begin
  with Mesh do
  begin
    if DistSquared > FDMaxSquared then
      DistSquared := FDMaxSquared;
    if DistSquared < FFadeDMinSquared then
      DistSquared := FFadeDMinSquared;
    T := OSWGeometry.Sub_004A6410((DistSquared - FFadeDMinSquared) / (FDMaxSquared - FFadeDMinSquared), FFadePower);
    S[0] := OSWGeometry.Sub_004A2B6C(FFadeMaxScaleX, FFadeMinScaleX, T) * S[0];
    S[1] := OSWGeometry.Sub_004A2B6C(FFadeMaxScaleY, FFadeMinScaleY, T) * S[1];
    S[2] := OSWGeometry.Sub_004A2B6C(FFadeMaxScaleZ, FFadeMinScaleZ, T) * S[2];
  end;
end;

{ immediate-mode triangles of face group 0 of the mesh object; Base >= 0 adds the waving texture coordinates
  (unit 1: amplitude, frequency, phase, vertex index + Base) }
procedure CoverEmit(Mesh: TXCoverMesh; MO: TMeshObject; const M, N: TMatrix; Waving: Boolean; Base: Integer;
  W: Single);
var
  Verts, Norms, Tex: OSWVectorLists.PAffineVectorArray;
  Ind: PIntegerArray;
  FG: TFGIndexTexCoordList;
  I, J: Integer;
  Nrm, Vtx: TAffineVector;
begin
  Verts := MO.FVertices.FList;
  Norms := MO.FNormals.FList;
  FG := TFGIndexTexCoordList(MO.FFaceGroups.Sub_00509074(0));
  Tex := FG.FTexCoords.FList;
  Ind := PIntegerArray(FG.FVertexIndices.FList);
  for I := 0 to FG.FVertexIndices.FCount - 1 do
  begin
    xglTexCoord2fv(PGLfloat(@Tex^[I]));
    J := Ind^[I];
    if Waving then
      glMultiTexCoord4fARB(GL_TEXTURE1_ARB, Mesh.FWavingAmp, Mesh.FWavingFreq, W, Base + J);
    OSWGeometry.Sub_004A4A04(Nrm, Norms^[J], N);
    OSWGeometry.Sub_004A4964(Vtx, Verts^[J], M);
    glNormal3fv(@Nrm);
    glVertex3fv(@Vtx);
  end;
end;

procedure TXCoverMesh.Sub_00575308(const Pos, Dir, Up: TVector);
var
  S: TVector;
  M, N: TMatrix;
  MO: TMeshObject;
  Lib: TXCoverMeshLibrary;
begin
  S := FScaling.FCoords;
  CoverMatrices(S, Pos, Dir, Up, M, N);
  MO := Sub_00509C98.Sub_004FB2F0(FMeshIndex);
  CoverEmit(Self, MO, M, N, False, 0, 0);
  Lib := FLibrary;
  Inc(Lib.FC);
  Inc(Lib.F10, MO.Sub_004FB5E0);   { slot $64 TriangleCount (0x4F9280) }
end;

procedure TXCoverMesh.Sub_00575478(const Pos, Dir, Up: TVector; DistSquared: Single);
var
  S: TVector;
  M, N: TMatrix;
  MO: TMeshObject;
  Lib: TXCoverMeshLibrary;
begin
  S := FScaling.FCoords;
  if FFadeScale then
    CoverFade(Self, DistSquared, S);
  CoverMatrices(S, Pos, Dir, Up, M, N);
  MO := Sub_00509C98.Sub_004FB2F0(FMeshIndex);
  CoverEmit(Self, MO, M, N, False, 0, 0);
  Lib := FLibrary;
  Inc(Lib.FC);
  Inc(Lib.F10, MO.Sub_004FB5E0);
end;

procedure TXCoverMesh.Sub_005756B4(const Pos, Dir, Up: TVector);
var
  W: Single;
  S: TVector;
  M, N: TMatrix;
  MO: TMeshObject;
  Lib: TXCoverMeshLibrary;
  Base: Integer;
begin
  W := FLibrary.F8 * 2.0 * Pi;
  S := FScaling.FCoords;
  CoverMatrices(S, Pos, Dir, Up, M, N);
  MO := Sub_00509C98.Sub_004FB2F0(FMeshIndex);
  Lib := FLibrary;
  Base := Lib.FC;
  Inc(Lib.FC);
  Inc(Lib.F10, MO.Sub_004FB5E0);
  CoverEmit(Self, MO, M, N, True, Base, W);
end;

procedure TXCoverMesh.Sub_0057588C(const Pos, Dir, Up: TVector; DistSquared: Single);
var
  W: Single;
  S: TVector;
  M, N: TMatrix;
  MO: TMeshObject;
  Lib: TXCoverMeshLibrary;
  Base: Integer;
begin
  W := FLibrary.F8 * 2.0 * Pi;
  S := FScaling.FCoords;
  if FFadeScale then
    CoverFade(Self, DistSquared, S);
  CoverMatrices(S, Pos, Dir, Up, M, N);
  MO := Sub_00509C98.Sub_004FB2F0(FMeshIndex);
  Lib := FLibrary;
  Base := Lib.FC;
  Inc(Lib.FC);
  Inc(Lib.F10, MO.Sub_004FB5E0);
  CoverEmit(Self, MO, M, N, True, Base, W);
end;

function TXCoverMesh.Sub_00575B34: Integer;
begin
  if (FMeshIndex >= 0) and (FMeshIndex < Sub_00509C98.FCount) then
    Result := Sub_00509C98.Sub_004FB2F0(FMeshIndex).Sub_004FB5E0
  else
    Result := 0;
end;

{ TXCoverMeshLibrary }

constructor TXCoverMeshLibrary.Create;
begin
  inherited Create;
  FItems := TPersistentObjectList.Create;
  F8 := 0;
  FC := 0;
  F10 := 0;
end;

destructor TXCoverMeshLibrary.Destroy;
begin
  Sub_00575C2C;
  FItems.Free;
  inherited Destroy;
end;

function TXCoverMeshLibrary.Sub_00575C00: TXCoverMesh;
begin
  Result := TXCoverMesh.Create(nil);
  FItems.Sub_0089DD90(Result);
  Result.FLibrary := Self;
end;

procedure TXCoverMeshLibrary.Sub_00575C2C;
begin
  FItems.Clean;
end;

function TXCoverMeshLibrary.Sub_00575C38(Index: Integer): TXCoverMesh;
begin
  Result := TXCoverMesh(FItems.Sub_0089DF30(Index));
end;

procedure TXCoverMeshLibrary.Sub_00575C4C(Node: TOSWParserStruct);
var
  L: TOSWParserStruct;
  I: Integer;
begin
  Sub_00575C2C;
  L := Node.Sub_008959F8('meshes');
  if L <> nil then
    for I := 0 to L.Sub_008959B0 - 1 do
      Sub_00575C00.Sub_00574E0C(L.Sub_00895D5C(I));
end;

{ TXCoverObj }

constructor TXCoverObj.Create;
begin
  inherited Create;
  F4 := TIntegerList.Create;
  F8 := TSingleList.Create;
  FC := TIntegerList.Create;
  F10 := 0;
  F14 := 0;
  F18 := 0;
  F1C := 1.0;
  F20 := 0;
  F24 := 0;
  F28 := 1.0;
  F2C := 0;
  F30 := 1;
  F34 := 1.0;
end;

destructor TXCoverObj.Destroy;
begin
  F4.Free;
  F8.Free;
  FC.Free;
  inherited Destroy;
end;

procedure TXCoverObj.Sub_00575D94(Node: TOSWParserStruct);
var
  L: TOSWParserStruct;
  Item: TOSWParserStruct;
  I: Integer;
begin
  F4.Sub_004A96C4;
  F8.Sub_004A96C4;
  FC.Sub_004A96C4;
  F10 := Node.Sub_00896B1C('MaxFreq', 0);
  F14 := Node.Sub_00896B1C('AverageFreq', 0);
  F18 := Node.Sub_00896B1C('MinFreq', 0);
  F1C := Node.Sub_00896B1C('LerpPower', 1.0);
  F20 := Node.Sub_00896B1C('Depth', 0) * G008F6180;
  F24 := Node.Sub_00896B1C('AverageDist', 0) * G008F6180;
  F28 := Node.Sub_00896B1C('Rand', 1.0);
  F30 := Node.Sub_00896A8C('NumCells', 1);
  F2C := Node.Sub_00896A8C('Season', 0);
  L := Node.Sub_008959F8('meshindices');
  if L <> nil then
    for I := 0 to L.Sub_008959B0 - 1 do
      F4.Sub_004AA56C(L.Sub_00895D5C(I).Sub_00895594);
  F34 := 0;
  L := Node.Sub_008959F8('meshfreqs');
  if L <> nil then
    for I := 0 to L.Sub_008959B0 - 1 do
    begin
      Item := L.Sub_00895D5C(I);
      F8.Sub_004AA7AC(Item.Sub_008955A0);
      F34 := Item.Sub_008955A0 + F34;
    end;
  if F34 < EPSILON then
    F34 := 1.0;
  L := Node.Sub_008959F8('materialindices');
  if L <> nil then
    for I := 0 to L.Sub_008959B0 - 1 do
      FC.Sub_004AA56C(L.Sub_00895D5C(I).Sub_00895594);
end;

{ TXCoverObjLibrary }

constructor TXCoverObjLibrary.Create;
begin
  inherited Create;
  FItems := TPersistentObjectList.Create;
end;

destructor TXCoverObjLibrary.Destroy;
begin
  Sub_00576124;
  FItems.Free;
  inherited Destroy;
end;

function TXCoverObjLibrary.Sub_005760F8: TXCoverObj;
begin
  Result := TXCoverObj.Create;
  FItems.Sub_0089DD90(Result);
end;

function TXCoverObjLibrary.Sub_0057611C: Integer;
begin
  Result := FItems.FCount;
end;

procedure TXCoverObjLibrary.Sub_00576124;
begin
  FItems.Clean;
end;

function TXCoverObjLibrary.Sub_00576130(Index: Integer): TXCoverObj;
begin
  Result := TXCoverObj(FItems.Sub_0089DF30(Index));
end;

procedure TXCoverObjLibrary.Sub_00576144(Node: TOSWParserStruct);
var
  L: TOSWParserStruct;
  I: Integer;
begin
  Sub_00576124;
  L := Node.Sub_008959F8('objects');
  if L <> nil then
    for I := 0 to L.Sub_008959B0 - 1 do
      Sub_005760F8.Sub_00575D94(L.Sub_00895D5C(I));
end;

{ TXCoverLibrary }

constructor TXCoverLibrary.Create;
begin
  inherited Create;
  FItems := TPersistentObjectList.Create;
end;

destructor TXCoverLibrary.Destroy;
begin
  Sub_00576258;
  FItems.Free;
  inherited Destroy;
end;

function TXCoverLibrary.Sub_0057622C: TXCoverObjLibrary;
begin
  Result := TXCoverObjLibrary.Create;
  FItems.Sub_0089DD90(Result);
end;

function TXCoverLibrary.Sub_00576250: Integer;
begin
  Result := FItems.FCount;
end;

procedure TXCoverLibrary.Sub_00576258;
begin
  FItems.Clean;
end;

function TXCoverLibrary.Sub_00576264(Index: Integer): TXCoverObjLibrary;
begin
  Result := TXCoverObjLibrary(FItems.Sub_0089DF30(Index));
end;

procedure TXCoverLibrary.Sub_00576278(Node: TOSWParserStruct);
var
  L: TOSWParserStruct;
  I: Integer;
begin
  Sub_00576258;
  L := Node.Sub_008959F8('tiles');
  if L <> nil then
    for I := 0 to L.Sub_008959B0 - 1 do
      Sub_0057622C.Sub_00576144(L.Sub_00895D5C(I));
end;

{ TXCoverManager }

procedure TXCoverManager.SetDepthMax(Value: Single);
begin
  FDepthMax := Value;
  DepthMaxSquared := FDepthMax * FDepthMax;
end;

constructor TXCoverManager.Create;
begin
  inherited Create;
  Materials := TOSWMaterialLibrary.Create(nil);
  FMatLibFile := '';
  FDepthMax := 0;
  DepthMaxSquared := 0;
  Covers := TXCoverLibrary.Create;
  Meshes := TXCoverMeshLibrary.Create;
  FTwoSideLightLerp := False;
  Member1231 := 0;
  FAdvanceMode := False;
end;

destructor TXCoverManager.Destroy;
begin
  inherited Destroy;   { the original calls TObject.Destroy first }
  Materials.Free;
  Covers.Free;
  Meshes.Free;
end;

procedure TXCoverManager.Sub_005762E4(var rci: TRenderContextInfo);
var
  Mat: TOSWMaterial;
  FP, BP: TOSWFaceProperties;
begin
  Meshes.FC := 0;
  Meshes.F10 := 0;
  Member0002 := Materials.FMaterials.Sub_004F0BE4(0);
  if FTwoSideLightLerp then
  begin
    Mat := Member0002.FMaterial;
    Member0705 := Mat.FFrontProperties.FAmbient.FColor;
    Member0706 := Mat.FFrontProperties.FDiffuse.FColor;
    Member0707 := Mat.FFrontProperties.FEmission.FColor;
    Member0710 := Mat.FFrontProperties.FSpecular.FColor;
    Member0019 := Mat.dep_004EF108.FAmbient.FColor;
    Member0020 := Mat.dep_004EF108.FDiffuse.FColor;
    Member0021 := Mat.dep_004EF108.FEmission.FColor;
    Member0023 := Mat.dep_004EF108.FSpecular.FColor;
    Mat.FFrontProperties.FAmbient.FColor := OSWGeometry.Sub_004A2DB0(Member0019, Member0705, Member1231);
    Mat.FFrontProperties.FDiffuse.FColor := OSWGeometry.Sub_004A2DB0(Member0020, Member0706, Member1231);
    Mat.FFrontProperties.FEmission.FColor := OSWGeometry.Sub_004A2DB0(Member0021, Member0707, Member1231);
    FP := Mat.FFrontProperties;
    FP.FSpecular.FColor := OSWGeometry.Sub_004A2DB0(Member0023, Member0710, Member1231);
    BP := Mat.dep_004EF108;
    BP.FAmbient.FColor := FP.FAmbient.FColor;
    Mat.dep_004EF108.FDiffuse.FColor := Mat.FFrontProperties.FDiffuse.FColor;
    Mat.dep_004EF108.FEmission.FColor := Mat.FFrontProperties.FEmission.FColor;
    Mat.dep_004EF108.FSpecular.FColor := Mat.FFrontProperties.FSpecular.FColor;
  end;
  Member0002.Sub_004F00DC(rci);
  glBegin(GL_TRIANGLES);
end;

procedure TXCoverManager.Sub_005764F0(var rci: TRenderContextInfo);
var
  Mat: TOSWMaterial;
  FP: TOSWFaceProperties;
begin
  glEnd;
  Member0002.Sub_004F025C(rci);
  if FTwoSideLightLerp then
  begin
    Mat := Member0002.FMaterial;
    FP := Mat.FFrontProperties;
    FP.FAmbient.FColor := Member0705;
    FP.FDiffuse.FColor := Member0706;
    FP.FEmission.FColor := Member0707;
    FP.FSpecular.FColor := Member0710;
    Mat.dep_004EF108.FAmbient.FColor := Member0019;
    Mat.dep_004EF108.FDiffuse.FColor := Member0020;
    Mat.dep_004EF108.FEmission.FColor := Member0021;
    Mat.dep_004EF108.FSpecular.FColor := Member0023;
  end;
end;

procedure TXCoverManager.Sub_005766A0(const FileName: String);
var
  P: TOSWParserEx;
begin
  if OSWApplicationFileIO.Sub_004C3618(FileName) then
  begin
    P := TOSWParserEx.Create;
    P.Sub_008990CC(FileName);
    if P.Sub_008990A4(0) <> nil then
      Sub_005766F8(P.Sub_008990A4(0));
    P.Free;
  end;
end;

procedure TXCoverManager.Sub_005766F8(Node: TOSWParserStruct);
begin
  Meshes.Sub_00575C4C(Node);
  Covers.Sub_00576278(Node);
  FMatLibFile := Node.Sub_00896BAC('MatLibFile', '');
  SetDepthMax(Node.Sub_00896B1C('DepthMax', 0) * G008F6180);
  Materials.Sub_004F1A78(FMatLibFile);
  FTwoSideLightLerp := Node.Sub_008967B4('TwoSideLightLerp', False);
  FAdvanceMode := Node.Sub_008967B4('AdvanceMode', False);
end;

end.
