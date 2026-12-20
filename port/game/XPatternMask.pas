unit XPatternMask;
{$I oc3.inc}

{ PARTIAL port (r19): the pattern mask (grid of bytes over the map, flood fill) from this repository's decomp/
  recovery, field offsets checked against the game binary (VMT 0x764BC4, instance size $E0, parent
  TOSWBaseSceneObject; overrides slot 11 Create 0x764CC0 and slot 38 DoRender 0x7650F0).
  DoRender 0x7650F0 from the disassembly. }

interface

uses
  Classes, OSWVectorTypes, OSWGeometry, OSWTexture, OSWScene;

type
  TXPatternPoint = record
    X: Integer;   { column }
    Y: Integer;   { row }
  end;

  TXPatternMaskData = array of array of Byte;   { native dynamic array, TypeInfo 0x764B50 }

  TXPatternMask = class(TOSWBaseSceneObject)
  public
    FieldA0: Integer;                 { A0 column count }
    FieldA4: Integer;                 { A4 row count }
    FieldA8: TXPatternMaskData;       { A8 [row][column] }
    FieldAC: TAffineVector;           { AC first corner }
    FieldB8: TAffineVector;           { B8 second corner }
    FTerrain: TObject;                { C4 TXTerrain (set by XRenderer 0x5DAB28) }
    FieldC8: Single;                  { C8 = 0.01 }
    FieldCC: Single;                  { CC = 0.3 }
    FieldD0: Single;                  { D0 = 0 }
    FieldD4: Single;                  { D4 = 0 }
    FieldD8: Single;                  { D8 = 0.5 }
    FieldDC: TObject;                 { DC TXViewFrustum }
    constructor Create(AOwner: TComponent); override;                                   { 0x764CC0 }
    destructor Destroy; override;                                                       { 0x764D50 }
    procedure Sub_004CBF58(var rci: TRenderContextInfo; ARenderSelf, ARenderChildren: Boolean); override; { 0x7650F0 }
    procedure Sub_00764D9C;                                                             { Clear }
    function Sub_00764DD4(Row, Col: Integer): Byte;                                     { GetValue }
    procedure Sub_00764E04(Row, Col: Integer; Value: Byte);                             { SetValue }
    procedure Sub_00764E34(Row, Col, MinRow, MinCol, MaxRow, MaxCol: Integer);          { Flood }
    procedure Sub_00764F38(S1, S2: Single);                                             { flood at a world point }
    procedure Sub_007650B0(ARowCount, AColumnCount: Integer);                           { SetSize }
    procedure Sub_00765AF0(const V: TAffineVector; out P: TXPatternPoint);              { VectorToGrid }
    procedure Sub_00765B30(out P: TXPatternPoint; X, Z: Single);                        { WorldToGrid }
    procedure Sub_00765B74(Row, Col: Integer; var V: TAffineVector);                    { GridToVector }
  end;

function Sub_00764DD4(Mask: TXPatternMask; Row, Col: Integer): Boolean; overload;
procedure Sub_00764E04(Mask: TXPatternMask; Row, Col: Integer; Value: Boolean); overload;

implementation

uses
  Math, OSWMisc, XViewFrustum, OSWOpenGL, OSWState, XMath, XTerrain, XTerrainData;

constructor TXPatternMask.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FieldDC := TXViewFrustum.Create;
  FieldC8 := 0.01;
  FieldCC := 0.3;
  FieldD0 := 0;
  FieldD4 := 0;
  FieldD8 := 0.5;
  FVisibilityCulling := vcNone;   { 0x4CC3C0 setter, value 1 }
  FieldA8 := nil;
end;

destructor TXPatternMask.Destroy;
begin
  Sub_007650B0(0, 0);
  FieldA8 := nil;
  FieldDC.Free;
  inherited Destroy;
end;

{ 0x7650F0: the set cells inside the view frustum (additive triangle strips over the terrain) and the frame of the
  mask area (magenta line strips) }
procedure TXPatternMask.Sub_004CBF58(var rci: TRenderContextInfo; ARenderSelf, ARenderChildren: Boolean);
var
  MatP, MatM: TMatrix;                          { -80 projection, -C0 modelview }
  Q, Box: TXQuadrangle;                         { -F0, -150 }
  MinX, MaxX, MinZ, MaxZ: Single;               { -C, -10, -14, -18 }
  R1, R2: TXPatternPoint;                       { -20, -28 }
  NX, NZ: Integer;                              { -2C, -30 }
  SBlendSrc, SBlendDst: TBlendFunction;
  SCull, SLighting, STexture, SBlend: Boolean;
  Col: TVector;                                 { -184 }
  V, Lo, Hi: TAffineVector;                     { -15C, -168, -174 }
  I, J: Integer;
  St: TOSWStateCache;
  TD: TXTerrainData;
begin
  if FVisible and (FTerrain <> nil) and (FieldA0 > 0) and (FieldA4 > 0) then
  begin
    glGetFloatv(GL_PROJECTION_MATRIX, @MatP);
    glGetFloatv(GL_MODELVIEW_MATRIX, @MatM);
    TXViewFrustum(FieldDC).Sub_0082AC38(MatP, MatM);
    TXViewFrustum(FieldDC).Sub_0082B4D0(Q);
    Box := Q;
    MinX := Math.Min(Math.Min(Math.Min(Box[0][0], Box[1][0]), Box[2][0]), Box[3][0]);
    MaxX := Math.Max(Math.Max(Math.Max(Box[0][0], Box[1][0]), Box[2][0]), Box[3][0]);
    MinZ := Math.Min(Math.Min(Math.Min(Box[0][2], Box[1][2]), Box[2][2]), Box[3][2]);
    MaxZ := Math.Max(Math.Max(Math.Max(Box[0][2], Box[1][2]), Box[2][2]), Box[3][2]);
    Sub_00765B30(R1, MinX, MinZ);
    Dec(R1.X);
    Dec(R1.Y);
    Sub_00765B30(R2, MaxX, MaxZ);
    Inc(R2.X);
    Inc(R2.Y);
    if R1.X < 0 then R1.X := 0;
    if R1.X >= FieldA0 then R1.X := FieldA0 - 1;
    if R1.Y < 0 then R1.Y := 0;
    if R1.Y >= FieldA4 then R1.Y := FieldA4 - 1;
    if R2.X < 0 then R2.X := 0;
    if R2.X >= FieldA0 then R2.X := FieldA0 - 1;
    if R2.Y < 0 then R2.Y := 0;
    if R2.Y >= FieldA4 then R2.Y := FieldA4 - 1;
    St := rci.GLStates;
    SCull := stCullFace in St.States;
    SLighting := stLighting in St.States;
    STexture := stTexture2D in St.States;
    SBlendSrc := St.BlendSrcAlpha;                      { bytes 0x131 / 0x133 }
    SBlendDst := St.BlendDstAlpha;
    SBlend := stBlend in St.States;
    glGetFloatv(GL_CURRENT_COLOR, @Col);
    St.Sub_0088EFE8(stCullFace);
    St.Sub_0088EFE8(stLighting);
    St.Sub_0088EFE8(stTexture2D);
    St.Sub_0088FB78(bfOne, bfOne);
    St.Sub_0088EF90(stBlend);
    glColor4f(FieldCC, FieldD0, FieldD4, FieldD8);
    TD := TXTerrain(FTerrain).FC8;
    for I := R1.X to R2.X do
      for J := R1.Y to R2.Y do
        if FieldA8[J][I] <> 0 then
        begin
          glBegin(GL_TRIANGLE_STRIP);
          Sub_00765B74(J, I, V);
          V[1] := TD.Sub_0082EDCC(I, FieldA4 - J);
          glVertex3f(V[0], V[1] + FieldC8, V[2]);
          Sub_00765B74(J + 1, I, V);
          V[1] := TD.Sub_0082EDCC(I, FieldA4 - J - 1);
          glVertex3f(V[0], V[1] + FieldC8, V[2]);
          Sub_00765B74(J, I + 1, V);
          V[1] := TD.Sub_0082EDCC(I + 1, FieldA4 - J);
          glVertex3f(V[0], V[1] + FieldC8, V[2]);
          Sub_00765B74(J + 1, I + 1, V);
          V[1] := TD.Sub_0082EDCC(I + 1, FieldA4 - J - 1);
          glVertex3f(V[0], V[1] + FieldC8, V[2]);
          glEnd;
        end;
    Lo := FieldAC;
    Lo[2] := -Lo[2];
    Hi := FieldB8;
    Hi[2] := -Hi[2];
    if Lo[0] > Hi[0] then
    begin
      Lo[0] := Lo[0] + Hi[0];
      Hi[0] := Lo[0] - Hi[0];
      Lo[0] := Lo[0] - Hi[0];
    end;
    if Lo[2] > Hi[2] then
    begin
      Lo[2] := Lo[2] + Hi[2];
      Hi[2] := Lo[2] - Hi[2];
      Lo[2] := Lo[2] - Hi[2];
    end;
    Lo[0] := Sub_004A6AA0(Lo[0]);
    Hi[0] := Sub_004A6AA0(Hi[0]) + 1;
    Lo[2] := Sub_004A6AA0(Lo[2]);
    Hi[2] := Sub_004A6AA0(Hi[2]) + 1;
    NX := Sub_004A6A5C(Hi[0] - Lo[0]) + 1;
    NZ := Sub_004A6A5C(Hi[2] - Lo[2]) + 1;
    glColor4f(1, 0, 1, 1);
    glBegin(GL_LINE_STRIP);
    for J := 0 to NX - 1 do
    begin
      V[0] := J + Lo[0];
      V[2] := Lo[2];
      V[1] := TD.Sub_0082EDCC(Sub_004A6A5C(TD.FWidth / 2 + V[0]), Sub_004A6A5C(-V[2] + TD.FHeight / 2));
      glVertex3f(V[0], V[1], V[2]);
    end;
    glEnd;
    glBegin(GL_LINE_STRIP);
    for J := 0 to NX - 1 do
    begin
      V[0] := J + Lo[0];
      V[2] := Hi[2];
      V[1] := TD.Sub_0082EDCC(Sub_004A6A5C(TD.FWidth / 2 + V[0]), Sub_004A6A5C(-V[2] + TD.FHeight / 2));
      glVertex3f(V[0], V[1], V[2]);
    end;
    glEnd;
    glBegin(GL_LINE_STRIP);
    for I := 0 to NZ - 1 do
    begin
      V[0] := Lo[0];
      V[2] := I + Lo[2];
      V[1] := TD.Sub_0082EDCC(Sub_004A6A5C(TD.FWidth / 2 + V[0]), Sub_004A6A5C(-V[2] + TD.FHeight / 2));
      glVertex3f(V[0], V[1], V[2]);
    end;
    glEnd;
    glBegin(GL_LINE_STRIP);
    for I := 0 to NZ - 1 do
    begin
      V[0] := Hi[0];
      V[2] := I + Lo[2];
      V[1] := TD.Sub_0082EDCC(Sub_004A6A5C(TD.FWidth / 2 + V[0]), Sub_004A6A5C(-V[2] + TD.FHeight / 2));
      glVertex3f(V[0], V[1], V[2]);
    end;
    glEnd;
    glColor4fv(@Col);
    St.Sub_0088F0E0(stBlend, SBlend);
    St.Sub_0088FB78(SBlendSrc, SBlendDst);
    St.Sub_0088F0E0(stTexture2D, STexture);
    St.Sub_0088F0E0(stLighting, SLighting);
    St.Sub_0088F0E0(stCullFace, SCull);
    inherited Sub_004CBF58(rci, ARenderSelf, ARenderChildren);
  end;
end;

procedure TXPatternMask.Sub_00764D9C;
var
  Row, Col: Integer;
begin
  for Row := 0 to FieldA4 - 1 do
    for Col := 0 to FieldA0 - 1 do
      FieldA8[Row][Col] := 0;
end;

function TXPatternMask.Sub_00764DD4(Row, Col: Integer): Byte;
begin
  Result := 0;
  if (Row >= 0) and (Row < FieldA4) and (Col >= 0) and (Col < FieldA0) then
    Result := FieldA8[Row][Col];
end;

procedure TXPatternMask.Sub_00764E04(Row, Col: Integer; Value: Byte);
begin
  if (Row >= 0) and (Row < FieldA4) and (Col >= 0) and (Col < FieldA0) then
    FieldA8[Row][Col] := Value;
end;

procedure TXPatternMask.Sub_00764E34(Row, Col, MinRow, MinCol, MaxRow, MaxCol: Integer);
begin
  FieldA8[Row][Col] := 1;
  if (Row > MinRow) and (Row > 0) and (FieldA8[Row - 1][Col] = 0) then
    Sub_00764E34(Row - 1, Col, MinRow, MinCol, MaxRow, MaxCol);
  if (Row < MaxRow) and (Row < FieldA4 - 1) and (FieldA8[Row + 1][Col] = 0) then
    Sub_00764E34(Row + 1, Col, MinRow, MinCol, MaxRow, MaxCol);
  if (Col > MinCol) and (Col > 0) and (FieldA8[Row][Col - 1] = 0) then
    Sub_00764E34(Row, Col - 1, MinRow, MinCol, MaxRow, MaxCol);
  if (Col < MaxCol) and (Col < FieldA0 - 1) and (FieldA8[Row][Col + 1] = 0) then
    Sub_00764E34(Row, Col + 1, MinRow, MinCol, MaxRow, MaxCol);
end;

procedure TXPatternMask.Sub_00764F38(S1, S2: Single);
var
  Pt, Q1, Q2: TXPatternPoint;
  A, B: TAffineVector;
begin
  A[0] := FieldAC[0];
  A[1] := FieldAC[1];
  A[2] := FieldAC[2];
  A[2] := -A[2];
  B[0] := FieldB8[0];
  B[1] := FieldB8[1];
  B[2] := FieldB8[2];
  B[2] := -B[2];
  if A[0] > B[0] then
  begin
    A[0] := A[0] + B[0];
    B[0] := A[0] - B[0];
    A[0] := A[0] - B[0];
  end;
  if A[2] > B[2] then
  begin
    A[2] := A[2] + B[2];
    B[2] := A[2] - B[2];
    A[2] := A[2] - B[2];
  end;
  A[0] := Sub_004A6AA0(A[0]);
  B[0] := Sub_004A6AA0(B[0]);
  A[2] := Sub_004A6AA0(A[2]);
  B[2] := Sub_004A6AA0(B[2]);
  Sub_00765B30(Pt, S1, S2);
  Sub_00765AF0(A, Q1);
  Sub_00765AF0(B, Q2);
  if (Pt.X >= 0) and (Pt.X < FieldA0) then
    if (Pt.Y >= 0) and (Pt.Y < FieldA4) then
      if (Pt.X >= Q1.X) and (Pt.X <= Q2.X) then
        if (Pt.Y >= Q1.Y) and (Pt.Y <= Q2.Y) then
          if FieldA8[Pt.Y][Pt.X] = 0 then
            Sub_00764E34(Pt.Y, Pt.X, Q1.Y, Q1.X, Q2.Y, Q2.X);
end;

procedure TXPatternMask.Sub_007650B0(ARowCount, AColumnCount: Integer);
begin
  FieldA0 := AColumnCount;
  FieldA4 := ARowCount;
  SetLength(FieldA8, FieldA4, FieldA0);
  Sub_00764D9C;
end;

procedure TXPatternMask.Sub_00765AF0(const V: TAffineVector; out P: TXPatternPoint);
begin
  P.X := Sub_004A6AA0(V[0]) + FieldA0 div 2;
  P.Y := Sub_004A6AA0(V[2]) + FieldA4 div 2;
end;

procedure TXPatternMask.Sub_00765B30(out P: TXPatternPoint; X, Z: Single);
begin
  P.X := Sub_004A6AA0(X) + FieldA0 div 2;
  P.Y := Sub_004A6AA0(Z) + FieldA4 div 2;
end;

procedure TXPatternMask.Sub_00765B74(Row, Col: Integer; var V: TAffineVector);
begin
  V[0] := Col - FieldA0 div 2;
  V[2] := Row - FieldA4 div 2;
end;

function Sub_00764DD4(Mask: TXPatternMask; Row, Col: Integer): Boolean;
begin
  Result := Mask.Sub_00764DD4(Row, Col) <> 0;
end;

procedure Sub_00764E04(Mask: TXPatternMask; Row, Col: Integer; Value: Boolean);
begin
  Mask.Sub_00764E04(Row, Col, Byte(Value));
end;

end.
