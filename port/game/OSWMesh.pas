unit OSWMesh;
{$I oc3.inc}

{ Free-form mesh scene object (native unit OSWMesh, 0x4F2B70..0x4F3343). Every routine checked against the
  disassembly of the game executable; this repository's decomp/ recovery bodies were used as hints only.
  Class layout and published properties from the native RTTI: TVertexList 0x2C (parent TOSWUpdateAbleObject),
  TOSWMesh 0xC0 (parent TOSWSceneObject; Mode, VertexMode default vmVNCT). }

interface

uses
  Classes, OSWVectorTypes, OSWGeometry, OSWOpenGL, OSWMisc, OSWContext, OSWState, OSWTexture, OSWScene;

type
  TMeshMode = (mmTriangleStrip, mmTriangleFan, mmTriangles, mmQuadStrip, mmQuads, mmPolygon);
  TVertexMode = (vmV, vmVN, vmVNC, vmVNCT, vmVNT, vmVT);

  { 0x30 bytes, the GL_T2F_C4F_N3F_V3F interleaved layout }
  TVertexData = packed record
    textCoord: TTexPoint;                        { 00 }
    color: TVector;                              { 08 }
    normal: TAffineVector;                       { 18 }
    coord: TAffineVector;                        { 24 }
  end;
  PVertexData = ^TVertexData;
  TVertexDataArray = array[0..(MaxInt shr 7)] of TVertexData;
  PVertexDataArray = ^TVertexDataArray;

  TVertexList = class(TOSWUpdateAbleObject)
  public
    FValues: PVertexDataArray;                   { 18 }
    FCount: Integer;                             { 1C }
    FCapacity: Integer;                          { 20 }
    FGrowth: Integer;                            { 24 }
    FLockedOldValues: PVertexDataArray;          { 28 }
    constructor Create(AOwner: TPersistent); override;                       { 0x4F2B70 }
    destructor Destroy; override;                                            { 0x4F2BBC }
    procedure Assign(Source: TPersistent); override;                         { 0x4F2E68 }
    procedure Sub_004F2BF4;                                                  { grow }
    function Sub_004F2C0C: Pointer;                                          { first color }
    function Sub_004F2C14: PVertexDataArray;                                 { first entry }
    function Sub_004F2C18: Pointer;                                          { first normal }
    function Sub_004F2C20: Pointer;                                          { first vertex }
    function Sub_004F2C28: PVertexDataArray;                                 { first entry (tex coords) }
    function Sub_004F2C2C: Boolean;                                          { locked }
    procedure Sub_004F2C34(Value: Boolean);                                  { set locked }
    procedure Sub_004F2CC0;                                                  { enter lock section }
    procedure Sub_004F2CF4;                                                  { leave lock section }
    procedure Sub_004F2D18(const Vertex, Normal: TAffineVector; const Color: TVector;
      const TexPoint: TTexPoint);                                            { add }
    procedure Sub_004F2D90;                                                  { clear }
    procedure Sub_004F2DAC(out Min, Max: TAffineVector);                     { extents }
    property Count: Integer read FCount;
    property Locked: Boolean read Sub_004F2C2C write Sub_004F2C34;
  end;

  TOSWMesh = class(TOSWSceneObject)
  public
    FVertices: TVertexList;                      { A8 }
    FMode: TMeshMode;                            { AC }
    FVertexMode: TVertexMode;                    { AD }
    FAxisAlignedDimensionsCache: TVector;        { B0 }
    procedure Sub_004F2FD0(Sender: TObject);                                 { vertices changed }
    procedure Sub_004F31C0(const Value: TMeshMode);                          { SetMode }
    procedure Sub_004F31D8(const Value: TVertexMode);                        { SetVertexMode }
  public
    constructor Create(AOwner: TComponent); override;                        { 0x4F2EC4 }
    destructor Destroy; override;                                            { 0x4F2FA0 }
    procedure Assign(Source: TPersistent); override;                         { 0x4F31F0 }
    procedure Sub_004C9A0C(var rci: TRenderContextInfo); override;           { 0x4F2FDC BuildList }
    function Sub_004CA690: TVector; override;                                { 0x4F3244 AxisAlignedDimensionsUnscaled }
    procedure Sub_004CB85C; override;                                        { 0x4F32FC StructureChanged }
    property Vertices: TVertexList read FVertices;
  published
    property Mode: TMeshMode read FMode write Sub_004F31C0;
    property VertexMode: TVertexMode read FVertexMode write Sub_004F31D8 default vmVNCT;
  end;

implementation

const
  { 0x8F5BDC / 0x8F5BE0 }
  cBigValue: Single = 1 / 0;
  cSmallValue: Single = -1 / 0;
  { 0x8F4A60: null texture point }
  cNullTexPoint: TTexPoint = (S: 0; T: 0);

{ TVertexList }

constructor TVertexList.Create(AOwner: TPersistent);
begin
  inherited Create(AOwner);
  FValues := nil;
  FCount := 0;
  FCapacity := 0;
  FGrowth := 256;
end;

destructor TVertexList.Destroy;
begin
  Sub_004F2C34(False);
  FreeMem(FValues);
  inherited Destroy;
end;

procedure TVertexList.Sub_004F2BF4;
begin
  Inc(FCapacity, FGrowth);
  ReallocMem(FValues, FCapacity * SizeOf(TVertexData));
end;

function TVertexList.Sub_004F2C0C: Pointer;
begin
  Result := PAnsiChar(FValues) + 8;
end;

function TVertexList.Sub_004F2C14: PVertexDataArray;
begin
  Result := FValues;
end;

function TVertexList.Sub_004F2C18: Pointer;
begin
  Result := PAnsiChar(FValues) + $18;
end;

function TVertexList.Sub_004F2C20: Pointer;
begin
  Result := PAnsiChar(FValues) + $24;
end;

function TVertexList.Sub_004F2C28: PVertexDataArray;
begin
  Result := FValues;
end;

function TVertexList.Sub_004F2C2C: Boolean;
begin
  Result := FLockedOldValues <> nil;
end;

procedure TVertexList.Sub_004F2C34(Value: Boolean);
var
  Size: Integer;
begin
  if Value <> Sub_004F2C2C then
    if GL_NV_vertex_array_range and (OSWContext.Sub_004BFA1C <> nil) then
    begin
      Size := FCount * SizeOf(TVertexData);
      if Value then
      begin
        FLockedOldValues := FValues;
        FValues := wglAllocateMemoryNV(Size, 0, 0, 0.5);
        if FValues = nil then
        begin
          FValues := FLockedOldValues;
          FLockedOldValues := nil;
        end
        else
          Move(FLockedOldValues^, FValues^, Size);
      end
      else
      begin
        wglFreeMemoryNV(FValues);
        FValues := FLockedOldValues;
        FLockedOldValues := nil;
      end;
    end;
end;

procedure TVertexList.Sub_004F2CC0;
begin
  if Sub_004F2C2C then
  begin
    glVertexArrayRangeNV(FCount * SizeOf(TVertexData), FValues);
    glEnableClientState($851D);                  // GL_VERTEX_ARRAY_RANGE_NV
  end;
end;

procedure TVertexList.Sub_004F2CF4;
begin
  if Sub_004F2C2C then
  begin
    glDisableClientState($851D);
    glFlushVertexArrayRangeNV;
  end;
end;

procedure TVertexList.Sub_004F2D18(const Vertex, Normal: TAffineVector; const Color: TVector;
  const TexPoint: TTexPoint);
begin
  if FCount = FCapacity then
    Sub_004F2BF4;
  FValues^[FCount].textCoord := TexPoint;
  FValues^[FCount].color := Color;
  FValues^[FCount].normal := Normal;
  FValues^[FCount].coord := Vertex;
  Inc(FCount);
end;

procedure TVertexList.Sub_004F2D90;
begin
  FreeMem(FValues);
  FCount := 0;
  FCapacity := 0;
  FValues := nil;
end;

procedure TVertexList.Sub_004F2DAC(out Min, Max: TAffineVector);
var
  I, K: Integer;
  F: Single;
  P: PVertexData;
begin
  Sub_004A2188(Min, cBigValue, cBigValue, cBigValue);
  Sub_004A2188(Max, cSmallValue, cSmallValue, cSmallValue);
  for I := 0 to FCount - 1 do
  begin
    P := @FValues^[I];
    for K := 0 to 2 do
    begin
      F := P^.coord[K];
      if F < Min[K] then
        Min[K] := F;
      if F > Max[K] then
        Max[K] := F;
    end;
  end;
end;

procedure TVertexList.Assign(Source: TPersistent);
begin
  if (Source <> nil) and (Source is TVertexList) then
  begin
    FCount := TVertexList(Source).FCount;
    FCapacity := FCount;
    ReallocMem(FValues, FCount * SizeOf(TVertexData));
    Move(TVertexList(Source).FValues^, FValues^, FCount * SizeOf(TVertexData));
  end
  else
    inherited Assign(Source);
end;

{ TOSWMesh }

constructor TOSWMesh.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FVertices := TVertexList.Create(Self);
  FVertices.Sub_004F2D18(XVector, ZVector, NullHmgVector, cNullTexPoint);
  FVertices.Sub_004F2D18(YVector, ZVector, NullHmgVector, cNullTexPoint);
  FVertices.Sub_004F2D18(ZVector, ZVector, NullHmgVector, cNullTexPoint);
  FVertices.OnNotifyChange := Sub_004F2FD0;
  FAxisAlignedDimensionsCache[0] := -1;
  FVertexMode := vmVNCT;
end;

destructor TOSWMesh.Destroy;
begin
  FVertices.Free;
  inherited Destroy;
end;

procedure TOSWMesh.Sub_004F2FD0(Sender: TObject);
begin
  Sub_004CB85C;
end;

procedure TOSWMesh.Sub_004C9A0C(var rci: TRenderContextInfo);
var
  CMFace, CMMode: LongWord;
  CMOn: Boolean;
begin
  inherited Sub_004C9A0C(rci);
  if osDirectDraw in ObjectStyle then
    FVertices.Sub_004F2CC0;
  case FVertexMode of
    vmV: glInterleavedArrays(GL_V3F, SizeOf(TVertexData), FVertices.Sub_004F2C20);
    vmVN: glInterleavedArrays(GL_N3F_V3F, SizeOf(TVertexData), FVertices.Sub_004F2C18);
    vmVNC: glInterleavedArrays(GL_C4F_N3F_V3F, SizeOf(TVertexData), FVertices.Sub_004F2C0C);
    vmVNCT, vmVNT: glInterleavedArrays(GL_T2F_C4F_N3F_V3F, 0, FVertices.Sub_004F2C14);
    vmVT: glInterleavedArrays(GL_T2F_V3F, 0, FVertices.Sub_004F2C14);   // stride 0 as in the original
  end;
  CMFace := 0;
  CMMode := 0;
  CMOn := False;
  if FVertexMode in [vmVNC, vmVNCT] then
  begin
    CMFace := rci.GLStates.ColorMaterialFace;
    CMMode := rci.GLStates.ColorMaterialMode;
    CMOn := stColorMaterial in rci.GLStates.States;
    rci.GLStates.Sub_0088EF90(stColorMaterial);
    rci.GLStates.Sub_0088FC8C(GL_FRONT_AND_BACK, GL_AMBIENT_AND_DIFFUSE);
    rci.GLStates.Sub_0088F7BC;
  end;
  case FMode of
    mmTriangleStrip: glDrawArrays(GL_TRIANGLE_STRIP, 0, FVertices.FCount);
    mmTriangleFan: glDrawArrays(GL_TRIANGLE_FAN, 0, FVertices.FCount);
    mmTriangles: glDrawArrays(GL_TRIANGLES, 0, FVertices.FCount);
    mmQuadStrip: glDrawArrays(GL_QUAD_STRIP, 0, FVertices.FCount);
    mmQuads: glDrawArrays(GL_QUADS, 0, FVertices.FCount);
    mmPolygon: glDrawArrays(GL_POLYGON, 0, FVertices.FCount);
  end;
  if FVertexMode in [vmVNC, vmVNCT] then
  begin
    rci.GLStates.Sub_0088F0E0(stColorMaterial, CMOn);
    rci.GLStates.Sub_0088FC8C(CMFace, CMMode);
    rci.GLStates.Sub_0088F7BC;
  end;
  if osDirectDraw in ObjectStyle then
    FVertices.Sub_004F2CF4;
end;

procedure TOSWMesh.Sub_004F31C0(const Value: TMeshMode);
begin
  if Value <> FMode then
  begin
    FMode := Value;
    Sub_004CB85C;
  end;
end;

procedure TOSWMesh.Sub_004F31D8(const Value: TVertexMode);
begin
  if Value <> FVertexMode then
  begin
    FVertexMode := Value;
    Sub_004CB85C;
  end;
end;

procedure TOSWMesh.Assign(Source: TPersistent);
begin
  if Source is TOSWMesh then
  begin
    FVertices.Assign(TOSWMesh(Source).FVertices);
    FMode := TOSWMesh(Source).FMode;
    FVertexMode := TOSWMesh(Source).FVertexMode;
  end
  else
    inherited Assign(Source);
end;

function TOSWMesh.Sub_004CA690: TVector;
var
  Min, Max: TAffineVector;
begin
  if FAxisAlignedDimensionsCache[0] < 0 then
  begin
    FVertices.Sub_004F2DAC(Min, Max);
    FAxisAlignedDimensionsCache[0] := Sub_004A6C14(Abs(Min[0]), Abs(Max[0]));
    FAxisAlignedDimensionsCache[1] := Sub_004A6C14(Abs(Min[1]), Abs(Max[1]));
    FAxisAlignedDimensionsCache[2] := Sub_004A6C14(Abs(Min[2]), Abs(Max[2]));
  end;
  Sub_004A229C(Result, FAxisAlignedDimensionsCache);
end;

procedure TOSWMesh.Sub_004CB85C;
begin
  FAxisAlignedDimensionsCache[0] := -1;
  inherited Sub_004CB85C;
end;

end.
