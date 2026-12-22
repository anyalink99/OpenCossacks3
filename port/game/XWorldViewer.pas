unit XWorldViewer;
{$I oc3.inc}

{ Debug view of the world grid (native unit XWorldViewer): draws the occupied collision cells and the topology zone
  borders/centres of the visible part of the map over the terrain. Written from the disassembly of
  decomp/game-g/cossacks.exe, checked against this repository's decomp/ recovery. }

interface

uses
  Classes, SysUtils, Types, Math, OSWVectorTypes, OSWMisc, OSWGeometry, OSWTexture, OSWOpenGL, OSWState, OSWScene,
  XMath, XViewFrustum, XWorld, XTopology, XTerrain, XTerrainData, XMap;

type
  { native VMT 0x7765A0, InstanceSize $DC }
  TXWorldViewer = class(TOSWBaseSceneObject)
  public
    FWorld: TXWorld;                             { A0 }
    FTerrain: TXTerrain;                         { A4 }
    FMap: TObject;                               { A8 the TXMap, declared TObject }
    FOffset: Single;                             { AC }
    FCollisionColor: TVector;                    { B0 }
    FViewFrustum: TXViewFrustum;                 { C0 }
    FTopOffset: Single;                          { C4 }
    FTopologyColor: TVector;                     { C8 }
    FCollisionVisible: Boolean;                  { D8 }
    FTopologyVisible: Boolean;                   { D9 }
    constructor Create(AOwner: TComponent); override;                                    { 0x776788 }
    destructor Destroy; override;                                                        { 0x776820 }
    procedure Sub_004C9A0C(var rci: TRenderContextInfo); override;                       { slot 36, 0x7775D4 }
    procedure Sub_004CBF58(var rci: TRenderContextInfo; ARenderSelf, ARenderChildren: Boolean); override; { slot 38, 0x776850 }
    function Sub_007772A8(X, Z: Single): Single;                                         { terrain height }
    function Sub_00777550(X, Z: Single): TPoint;                                         { world cell of a position }
    procedure SetWorld(Value: TXWorld);                                                  { 0x7775DC }
    procedure SetTerrain(Value: TXTerrain);                                              { 0x7775E4 }
    procedure SetMap(Value: TObject);                                                      { 0x7775EC }
    procedure SetOffset(Value: Single);                                                  { 0x7775F4 }
    procedure Sub_00777604(const Value: TVector);                                        { collision colour }
    procedure SetTopOffset(Value: Single);                                               { 0x777624 }
    procedure Sub_00777634(const Value: TVector);                                        { topology colour }
    property CollisionColor: TVector read FCollisionColor write Sub_00777604;
    property TopologyColor: TVector read FTopologyColor write Sub_00777634;
  published
    property World: TXWorld read FWorld write SetWorld;
    property Terrain: TXTerrain read FTerrain write SetTerrain;
    property Map: TObject read FMap write SetMap;
    property Offset: Single read FOffset write SetOffset;
    property TopOffset: Single read FTopOffset write SetTopOffset;
    property CollisionVisible: Boolean read FCollisionVisible write FCollisionVisible;
    property TopologyVisible: Boolean read FTopologyVisible write FTopologyVisible;
  end;

implementation

const
  GL_LINES = 1;
  GL_TRIANGLE_STRIP = 5;
  GL_CURRENT_COLOR = $0B00;
  GL_MODELVIEW_MATRIX = $0BA6;
  GL_PROJECTION_MATRIX = $0BA7;
  { the default colours (0x8F58EC, 0x8F594C) }
  G008F58EC: TVector = (0.3, 0.3, 0.3, 1);   { clrGray30 }
  G008F594C: TVector = (0, 0.5, 0, 1);       { clrGreen }

constructor TXWorldViewer.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FViewFrustum := TXViewFrustum.Create;
  FOffset := 0;
  FCollisionColor := G008F58EC;
  FTopOffset := 0.05;
  FTopologyColor := G008F594C;
  SetVisibilityCulling(vcNone);
  FCollisionVisible := False;
  FTopologyVisible := False;
end;

destructor TXWorldViewer.Destroy;
begin
  FViewFrustum.Free;
  inherited Destroy;
end;

procedure TXWorldViewer.Sub_004C9A0C(var rci: TRenderContextInfo);
begin
  inherited Sub_004C9A0C(rci);
end;

procedure TXWorldViewer.SetWorld(Value: TXWorld);
begin
  FWorld := Value;
end;

procedure TXWorldViewer.SetTerrain(Value: TXTerrain);
begin
  FTerrain := Value;
end;

procedure TXWorldViewer.SetMap(Value: TObject);
begin
  FMap := Value;
end;

procedure TXWorldViewer.SetOffset(Value: Single);
begin
  FOffset := Value;
end;

procedure TXWorldViewer.Sub_00777604(const Value: TVector);
begin
  FCollisionColor := Value;
end;

procedure TXWorldViewer.SetTopOffset(Value: Single);
begin
  FTopOffset := Value;
end;

procedure TXWorldViewer.Sub_00777634(const Value: TVector);
begin
  FTopologyColor := Value;
end;

function TXWorldViewer.Sub_00777550(X, Z: Single): TPoint;
begin
  Result.X := Sub_004A6A5C(Sqrt(TXMap(FMap).Member0046) * (TXMap(FMap).FWidth div 2 + X));
  Result.Y := Sub_004A6A5C(Sqrt(TXMap(FMap).Member0046) * (TXMap(FMap).FHeight div 2 + Z));
end;

function TXWorldViewer.Sub_007772A8(X, Z: Single): Single;
var
  IX, IZ, I, J, DX, DZ: Integer;
  FX, FZ: Single;
  A, B, C: TAffineVector;
  Pl: THmgPlane;
begin
  if FTerrain <> nil then
  begin
    IX := Sub_004A6AA0(X);
    IZ := Sub_004A6AA0(Z);
    I := FTerrain.FD4 div 2 + IX;
    J := Sub_004A6AA0(-Z) + FTerrain.FD8 div 2;
    if IZ = Z then Dec(J);
    A := Sub_004A2188(IX, FTerrain.FC8.Sub_0082EDCC(I, J), IZ + 1);
    B := Sub_004A2188(IX + 1, FTerrain.FC8.Sub_0082EDCC(I + 1, J + 1), IZ);
    if X - IX + Z - IZ > 1 then
      C := Sub_004A2188(IX + 1, FTerrain.FC8.Sub_0082EDCC(I + 1, J), IZ + 1)
    else
      C := Sub_004A2188(IX, FTerrain.FC8.Sub_0082EDCC(I, J + 1), IZ);
    Pl := Sub_004A5784(A, B, C);
    Result := -(Pl[0] * X + Pl[2] * Z + Pl[3]) / Pl[1];
    FX := FTerrain.FD4 div 2 + X;
    FZ := FTerrain.FD8 div 2 + Z;
    I := Sub_004A698C(FX);
    J := Sub_004A698C(FZ);
    if FZ - J > 0.5 then DZ := 1 else DZ := 0;
    if FX - I > 0.5 then DX := 1 else DX := 0;
    Result := Result + FTerrain.FC8.Sub_0082ED00(I, J).Heights[DX][DZ];
  end
  else
    Result := 0;
end;

procedure TXWorldViewer.Sub_004CBF58(var rci: TRenderContextInfo; ARenderSelf, ARenderChildren: Boolean);
var
  MinX, MaxX, MinZ, MaxZ, D: Single;
  P1, P2: TPoint;
  Zone, I, J, K: Integer;
  Lighting, Fog, Texture2D, Blend: Boolean;
  SrcAlpha, DstAlpha: TBlendFunction;
  Projection, ModelView: TMatrix;
  Q: TXQuadrangle;
  V: TAffineVector;
  SavedColor: TVector;

  procedure CellVertex(Y, X: Integer; H: Single);
  begin
    V := FWorld.Sub_007D93CC(Y, X);
    V[0] := V[0] - 0.25;
    V[2] := V[2] - 0.25;
    V[1] := Sub_007772A8(V[0], V[2]);
    glVertex3f(V[0], V[1] + H, V[2]);
  end;

begin
  if FVisible and (FCollisionVisible or FTopologyVisible) and (FTerrain <> nil) and (FWorld <> nil) and
    (FMap <> nil) then
  begin
    glGetFloatv(GL_PROJECTION_MATRIX, @Projection);
    glGetFloatv(GL_MODELVIEW_MATRIX, @ModelView);
    FViewFrustum.Sub_0082AC38(Projection, ModelView);
    FViewFrustum.Sub_0082B4D0(Q);
    MinX := Min(Min(Min(Q[0][0], Q[1][0]), Q[2][0]), Q[3][0]);
    MaxX := Max(Max(Max(Q[0][0], Q[1][0]), Q[2][0]), Q[3][0]);
    MinZ := Min(Min(Min(Q[0][2], Q[1][2]), Q[2][2]), Q[3][2]);
    MaxZ := Max(Max(Max(Q[0][2], Q[1][2]), Q[2][2]), Q[3][2]);
    P1 := Sub_00777550(MinX, MinZ);
    Dec(P1.X);
    Dec(P1.Y);
    P2 := Sub_00777550(MaxX, MaxZ);
    Inc(P2.X);
    Inc(P2.Y);
    if P1.X < 0 then P1.X := 0;
    if P1.X >= FWorld.FWidth then P1.X := FWorld.FWidth - 1;
    if P1.Y < 0 then P1.Y := 0;
    if P1.Y >= FWorld.FHeight then P1.Y := FWorld.FHeight - 1;
    if P2.X < 0 then P2.X := 0;
    if P2.X >= FWorld.FWidth then P2.X := FWorld.FWidth - 1;
    if P2.Y < 0 then P2.Y := 0;
    if P2.Y >= FWorld.FHeight then P2.Y := FWorld.FHeight - 1;
    Lighting := TOSWState(4) in rci.GLStates.States;
    Fog := TOSWState(8) in rci.GLStates.States;
    Texture2D := TOSWState(20) in rci.GLStates.States;
    SrcAlpha := rci.GLStates.BlendSrcAlpha;
    DstAlpha := rci.GLStates.BlendDstAlpha;
    Blend := TOSWState(2) in rci.GLStates.States;
    glGetFloatv(GL_CURRENT_COLOR, @SavedColor);
    rci.GLStates.Sub_0088EFE8(Byte(4));
    rci.GLStates.Sub_0088EFE8(Byte(8));
    rci.GLStates.Sub_0088EFE8(Byte(20));
    rci.GLStates.Sub_0088FB78(Byte(1), Byte(1));
    rci.GLStates.Sub_0088EF90(Byte(2));
    if FCollisionVisible then
    begin
      glColor4f(FCollisionColor[0], FCollisionColor[1], FCollisionColor[2], FCollisionColor[3]);
      for I := P1.X to P2.X do
        for J := P1.Y to P2.Y do
          if ((FWorld.FCells[J][I].FTag <> 1) and (FWorld.FCells[J][I].FCount > 0)) or
            (FWorld.FCells[J][I].FTag > 1) then
          begin
            glBegin(GL_TRIANGLE_STRIP);
            CellVertex(J, I, FOffset);
            CellVertex(J + 1, I, FOffset);
            CellVertex(J, I + 1, FOffset);
            CellVertex(J + 1, I + 1, FOffset);
            glEnd;
          end;
    end;
    if FTopologyVisible and (FWorld.FTopology <> nil) then
    begin
      glColor4f(FTopologyColor[0], FTopologyColor[1], FTopologyColor[2], FTopologyColor[3]);
      glBegin(GL_LINES);
      for I := P1.X to P2.X do
        for J := P1.Y to P2.Y do
        begin
          Zone := FWorld.FTopology.Sub_007DAFB8(I, J);
          if (I > 0) and (FWorld.FTopology.Sub_007DAFB8(I - 1, J) <> Zone) then
          begin
            CellVertex(J, I, FTopOffset);
            CellVertex(J + 1, I, FTopOffset);
          end;
          if (J > 0) and (FWorld.FTopology.Sub_007DAFB8(I, J - 1) <> Zone) then
          begin
            CellVertex(J, I, FTopOffset);
            CellVertex(J, I + 1, FTopOffset);
          end;
        end;
      glEnd;
      D := 0.03;
      with FWorld.FTopology do
        for K := 0 to High(FZones) do
          if InRange(FZones[K].FCenterX, MinX, MaxX) and
            InRange(FZones[K].FCenterY, MinZ, MaxZ) then
          begin
            glBegin(GL_TRIANGLE_STRIP);
            V[0] := FZones[K].FCenterX;
            V[2] := FZones[K].FCenterY;
            V[1] := Sub_007772A8(V[0], V[2]);
            glVertex3f(V[0] - D, V[1] + FTopOffset, V[2] - D);
            glVertex3f(V[0] + D, V[1] + FTopOffset, V[2] - D);
            glVertex3f(V[0] - D, V[1] + FTopOffset, V[2] + D);
            glVertex3f(V[0] + D, V[1] + FTopOffset, V[2] + D);
            glEnd;
          end;
    end;
    glColor4fv(@SavedColor);
    rci.GLStates.Sub_0088F0E0(Byte(2), Blend);
    rci.GLStates.Sub_0088FB78(SrcAlpha, DstAlpha);
    rci.GLStates.Sub_0088F0E0(Byte(20), Texture2D);
    rci.GLStates.Sub_0088F0E0(Byte(8), Fog);
    rci.GLStates.Sub_0088F0E0(Byte(4), Lighting);
    inherited Sub_004CBF58(rci, ARenderSelf, ARenderChildren);
  end;
end;

end.
