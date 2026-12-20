unit XArmiesViewer;
{$I oc3.inc}

{ Debug scene object that outlines the army rectangles of the AI-controlled players (native unit XArmiesViewer,
  code 0x765D90..0x766453, VMT 0x765C3C, parent TOSWBaseSceneObject, InstanceSize $B0): own armies red, enemy
  armies blue, a point at the middle of the first edge. Published properties from the RTTI: Terrain ($A0),
  Offset ($A4), Players ($A8). Bodies from the game disassembly. }

interface

uses Classes, OSWVectorTypes, OSWMisc, OSWScene, OSWTexture, XTerrain, XPlayer;

type
  TXArmiesViewer = class(TOSWBaseSceneObject)
  public
    FTerrain: TXTerrain;                        { A0 }
    FOffset: Single;                            { A4 not used by the native code }
    FPlayers: TXPlayers;                        { A8 }
    FFieldAC: Integer;                          { AC }
    constructor Create(AOwner: TComponent); override;   { 0x765D90 slot 11 }
    destructor Destroy; override;                       { 0x765DD0 }
    procedure Sub_004C9A0C(var rci: TRenderContextInfo); override;  { 0x765DF8 slot 36 BuildList }
    procedure Sub_004CBF58(var rci: TRenderContextInfo; ARenderSelf, ARenderChildren: Boolean); override; { 0x765F90 slot 38 DoRender }
    procedure Sub_00765E00(var rci: TRenderContextInfo; Armies: TXArmies);   { outline every army }
    function Sub_00766174(X, Z: Single): Single;        { terrain height at (X, Z) }
  published
    property Terrain: TXTerrain read FTerrain write FTerrain;
    property Offset: Single read FOffset write FOffset;
    property Players: TXPlayers read FPlayers write FPlayers;
  end;

implementation

uses OSWOpenGL, OSWState, OSWGeometry, XTerrainData;

{ 0x765D90 }
constructor TXArmiesViewer.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  SetVisibilityCulling(TOSWVisibilityCulling(1));
end;

{ 0x765DD0 }
destructor TXArmiesViewer.Destroy;
begin
  inherited Destroy;
end;

{ 0x765DF8 }
procedure TXArmiesViewer.Sub_004C9A0C(var rci: TRenderContextInfo);
begin
  inherited Sub_004C9A0C(rci);
end;

{ 0x765E00 }
procedure TXArmiesViewer.Sub_00765E00(var rci: TRenderContextInfo; Armies: TXArmies);
var
  I: Integer;
  A: TXArmy;
  V: array[0..3] of TAffineVector;
  Mid: TAffineVector;
  SavedSize: Single;
begin
  if Armies = nil then
    Exit;
  for I := 0 to Armies.Sub_0078A374 - 1 do
  begin
    glBegin(GL_LINE_LOOP);
    A := Armies.Sub_0078A03C(I);
    V[0][0] := A.FCorners[0][0];
    A := Armies.Sub_0078A03C(I);
    V[0][2] := A.FCorners[0][2];
    A := Armies.Sub_0078A03C(I);
    V[1][0] := A.FCorners[1][0];
    A := Armies.Sub_0078A03C(I);
    V[1][2] := A.FCorners[1][2];
    A := Armies.Sub_0078A03C(I);
    V[2][0] := A.FCorners[2][0];
    A := Armies.Sub_0078A03C(I);
    V[2][2] := A.FCorners[2][2];
    A := Armies.Sub_0078A03C(I);
    V[3][0] := A.FCorners[3][0];
    A := Armies.Sub_0078A03C(I);
    V[3][2] := A.FCorners[3][2];
    V[0][1] := Sub_00766174(V[0][0], V[0][2]);
    V[1][1] := Sub_00766174(V[1][0], V[1][2]);
    V[2][1] := Sub_00766174(V[2][0], V[2][2]);
    V[3][1] := Sub_00766174(V[3][0], V[3][2]);
    glVertex3fv(@V[0]);
    glVertex3fv(@V[1]);
    glVertex3fv(@V[2]);
    glVertex3fv(@V[3]);
    glEnd;
    SavedSize := rci.GLStates.PointSize;
    rci.GLStates.Sub_0088FCEC(4);
    glBegin(GL_POINTS);
    Mid := Sub_004A2C00(V[0], V[1], 0.5);
    glVertex3fv(@Mid);
    glEnd;
    rci.GLStates.Sub_0088FCEC(SavedSize);
  end;
end;

{ 0x765F90 }
procedure TXArmiesViewer.Sub_004CBF58(var rci: TRenderContextInfo; ARenderSelf, ARenderChildren: Boolean);
var
  GS: TOSWStateCache;
  bCull, bLight, bTex, bDepth, bBlend: Boolean;
  PM1, PM2: Byte;
  Col: array[0..3] of Single;
  I: Integer;
  P: TXPlayer;
begin
  if FPlayers <> nil then
  begin
    GS := TOSWStateCache(rci.GLStates);
    bCull := TOSWState(4) in GS.States;
    bLight := TOSWState(8) in GS.States;
    bTex := TOSWState($14) in GS.States;
    bDepth := TOSWState(5) in GS.States;
    PM1 := Byte(GS.BlendSrcAlpha);
    PM2 := Byte(GS.BlendDstAlpha);
    bBlend := TOSWState(2) in GS.States;
    glGetFloatv(GL_CURRENT_COLOR, @Col);
    GS.Sub_0088EFE8(Byte(4));
    GS.Sub_0088EFE8(Byte(8));
    GS.Sub_0088EFE8(Byte($14));
    GS.Sub_0088EFE8(Byte(5));
    GS.Sub_0088FB78(Byte(1), Byte(1));
    GS.Sub_0088EFE8(Byte(2));
    glColor4f(1, 0, 0, 1);
    for I := 0 to FPlayers.FItems.FCount - 1 do
    begin
      P := TXPlayer(FPlayers.FItems.Sub_0089DF30(I));
      if P.FControlMode = 1 then
      begin
        glColor4f(1, 0, 0, 1);
        Sub_00765E00(rci, TXPlayer(FPlayers.FItems.Sub_0089DF30(I)).FArmies);
        glColor4f(0, 0, 1, 1);
        Sub_00765E00(rci, TXPlayer(FPlayers.FItems.Sub_0089DF30(I)).FEnemyArmies);
      end;
    end;
    glColor4fv(@Col);
    GS.Sub_0088F0E0(Byte(2), bBlend);
    GS.Sub_0088FB78(PM1, PM2);
    GS.Sub_0088F0E0(Byte(5), bDepth);
    GS.Sub_0088F0E0(Byte($14), bTex);
    GS.Sub_0088F0E0(Byte(8), bLight);
    GS.Sub_0088F0E0(Byte(4), bCull);
  end;
  inherited Sub_004CBF58(rci, ARenderSelf, ARenderChildren);
end;

{ 0x766174 }
function TXArmiesViewer.Sub_00766174(X, Z: Single): Single;
var
  IX, IZ, CX, CY, GX, GY, XF, YF: Integer;
  P1, P2, P3: TAffineVector;
  Plane: THmgPlane;
  R, FX, FY: Single;
  Cell: TCell;
begin
  if FTerrain = nil then
  begin
    Result := 0;
    Exit;
  end;
  IX := Sub_004A6AA0(X);
  IZ := Sub_004A6AA0(Z);
  CX := FTerrain.FD4 div 2 + IX;
  CY := Sub_004A6AA0(-Z) + FTerrain.FD8 div 2;
  if IZ = Z then
    Dec(CY);
  P1 := Sub_004A2188(IX, FTerrain.FC8.Sub_0082EDCC(CX, CY), IZ + 1);
  P2 := Sub_004A2188(IX + 1, FTerrain.FC8.Sub_0082EDCC(CX + 1, CY + 1), IZ);
  if (X - IX) + Z - IZ > 1.0 then
    P3 := Sub_004A2188(IX + 1, FTerrain.FC8.Sub_0082EDCC(CX + 1, CY), IZ + 1)
  else
    P3 := Sub_004A2188(IX, FTerrain.FC8.Sub_0082EDCC(CX, CY + 1), IZ);
  Plane := Sub_004A5784(P1, P2, P3);
  R := -(Plane[0] * X + Plane[2] * Z + Plane[3]) / Plane[1];
  FX := FTerrain.FD4 div 2 + X;
  FY := FTerrain.FD8 div 2 + Z;
  GX := Sub_004A698C(FX);
  GY := Sub_004A698C(FY);
  if FY - GY > 0.5 then YF := 1 else YF := 0;
  if FX - GX > 0.5 then XF := 1 else XF := 0;
  Cell := FTerrain.FC8.Sub_0082ED00(GX, GY);
  R := R + Cell.Heights[XF, YF];
  Result := R;
end;

end.
