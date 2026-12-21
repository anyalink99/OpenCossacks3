unit XArrowBrush;
{$I oc3.inc}

{ Port of the native unit XArrowBrush (0x0059A0C8..0x0059B5C0): TXArrowBrush (VMT 0x599C78, InstanceSize 0x114,
  parent OSWScene.TOSWBaseSceneObject), the 3D arrow of the stretch (formation) brush, with its outline line and
  the arrow setup read from a parser node. Ported from the disassembly of decomp/game-g/cossacks.exe and this
  repository's decomp/ recovery; field order follows the class witness of this unit, offsets of the 32-bit game in
  braces. Overrides (VMT diff against 0x4C659C): slot 2C Create, slot 48 Sub_004C99EC (Blended) -> True,
  slot 90 Sub_004C9A0C (BuildList) -> 0x59A32C, destructor.
  The arrow renderer 0x59A32C is ported from the disassembly. }

interface

uses
  Classes, SysUtils, OSWVectorTypes, OSWGeometry, OSWMisc, OSWScene, OSWTexture, OSWObjects, OSWSerializer,
  XMaterialLibraryInterface;

type
  { height callback of the arrow points (XStretchBrush.HeightProc); 0x59B130 is the default (Value := 0) }
  TXGetLineNodeEvent = procedure(var Value: Single; X, Z: Single) of object;

  TXArrowBrush = class(TOSWBaseSceneObject)
  public
    FMaterial: TOSWLibMaterial;                  { A0 }
    FOutline: TOSWLineBase;                      { A4 }
    FOnGetHeight: TXGetLineNodeEvent;            { A8 }
    FStartPoint: TOSWCoordinates;                { B0 }
    FEndPoint: TOSWCoordinates;                  { B4 }
    FArrowWidth: Single;                         { B8 }
    FArrowHeight: Single;                        { BC }
    FArrowThickBase: Single;                     { C0 }
    FArrowThickMiddle: Single;                   { C4 }
    FArrowThickTop: Single;                      { C8 }
    FArrowMaterialWidth: Single;                 { CC }
    FArrowOffsetBase: Single;                    { D0 }
    FArrowOffsetTop: Single;                     { D4 }
    FField0240: TAffineVector;                   { D8 arrow start }
    FField0238: TAffineVector;                   { E4 arrow end }
    FField0291: Boolean;                         { F0 }
    FField0239: Single;                          { F4 }
    FField0757: TOSWCoordinates;                 { F8 }
    FField0763: TOSWCoordinates;                 { FC }
    FProcedural: Boolean;                        { 100 }
    FMaterialName: AnsiString;                   { 104 }
    FMaterialLibrary: TXMaterialLibraryInterface; { 108 }
    FField0569: Boolean;                         { 10C }
    FOpacity: Single;                            { 110 }
    constructor Create(AOwner: TComponent); override;                           { 0x59A0C8 }
    destructor Destroy; override;                                               { 0x59A2C4 }
    function Sub_004C99EC: Boolean; override;                                   { slot 48, 0x59A328 }
    procedure Sub_004C9A0C(var rci: TRenderContextInfo); override;              { slot 90, 0x59A32C }
    procedure Sub_0059B130(var Value: Single; X, Z: Single);                    { default height: 0 }
    function GetAngle: Single;                                                  { 0x59B13C }
    procedure SetProcedural(Value: Boolean);                                    { 0x59B22C }
    procedure Sub_0059B23C(const AFileName: AnsiString);                        { load the setup file }
    procedure Sub_0059B2B4(Node: TOSWParserStruct);                             { load the setup }
    procedure SetMaterialName(const Value: AnsiString);                         { 0x59B504 }
    procedure SetMaterialLibrary(Value: TXMaterialLibraryInterface);           { 0x59B554 }
  published
    property MaterialLibrary: TXMaterialLibraryInterface read FMaterialLibrary write SetMaterialLibrary;
    property MaterialName: AnsiString read FMaterialName write SetMaterialName;
    property Procedural: Boolean read FProcedural write SetProcedural;
  published
    property OnGetLineNode: TXGetLineNodeEvent read FOnGetHeight write FOnGetHeight;
    property LineStyle: TOSWLineBase read FOutline;
    property StartPosition: TOSWCoordinates read FStartPoint;
    property EndPosition: TOSWCoordinates read FEndPoint;
    property DirectionStart: TOSWCoordinates read FField0757;
    property DirectionEnd: TOSWCoordinates read FField0763;
    property Intersected: Boolean read FField0291 write FField0291;
    property ZOffset: Single read FField0239 write FField0239;
    property Angle: Single read GetAngle;
    property ArrowWidth: Single read FArrowWidth write FArrowWidth;
    property ArrowHeight: Single read FArrowHeight write FArrowHeight;
    property ArrowThickBase: Single read FArrowThickBase write FArrowThickBase;
    property ArrowThickMiddle: Single read FArrowThickMiddle write FArrowThickMiddle;
    property ArrowThickTop: Single read FArrowThickTop write FArrowThickTop;
    property ArrowOffsetBase: Single read FArrowOffsetBase write FArrowOffsetBase;
    property ArrowOffsetTop: Single read FArrowOffsetTop write FArrowOffsetTop;
    property ArrowMaterialWidth: Single read FArrowMaterialWidth write FArrowMaterialWidth;
    property BlendMode: Boolean read FField0569 write FField0569;
    property Blend: Single read FOpacity write FOpacity;
  end;

implementation

uses
  OSWOpenGL, OSWXOpenGL, OSWState;

const
  { 0x59A2C0: object style [osDirectDraw, osIgnoreDepthBuffer, ordinal 3] (byte $0D) }
  cArrowObjectStyle: Byte = $0D;

constructor TXArrowBrush.Create(AOwner: TComponent);
var
  V: TVector;
begin
  inherited Create(AOwner);
  FMaterial := nil;
  FMaterialLibrary := nil;
  FMaterialName := '';
  FOutline := TOSWLineBase.Create(Self);
  FOutline.LineColor.Sub_004E9A90(clrYellow);            { 0x8FC5B0 -> 0x8F597C }
  PByte(@FOutline.FObjectStyle)^ := cArrowObjectStyle;  { outline +3C }
  FStartPoint := TOSWCoordinates.Create(nil);
  FStartPoint.Sub_00890D00(NullVector);
  FEndPoint := TOSWCoordinates.Create(nil);
  FEndPoint.Sub_00890D00(NullVector);
  FField0757 := TOSWCoordinates.Create(nil);
  FField0757.Sub_00890D00(NullVector);
  FField0763 := TOSWCoordinates.Create(nil);
  FField0763.Sub_00890D00(NullVector);
  FField0240 := NullVector;
  FField0238 := NullVector;
  FOnGetHeight := nil;
  V := Sub_004A2224(0, 0, 1);
  Direction.Sub_00890CD0(V);
  Position.Sub_00890D34(1, 0);
  PByte(@FObjectStyle)^ := cArrowObjectStyle;
  FArrowWidth := 0.1;
  FArrowHeight := 0.3;
  FArrowThickBase := 0.05;
  FArrowThickMiddle := 0.05;
  FArrowThickTop := 0.05;
  FArrowOffsetBase := 0.05;
  FArrowOffsetTop := 0.05;
  FArrowMaterialWidth := 1.0;
  SetProcedural(True);
end;

destructor TXArrowBrush.Destroy;
begin
  FStartPoint.Destroy;
  FEndPoint.Destroy;
  FOutline.Free;
  FField0757.Destroy;
  FField0763.Destroy;
  inherited Destroy;
end;

function TXArrowBrush.Sub_004C99EC: Boolean;
begin
  Result := True;
end;

{ 0x59A32C: the outline (procedural or without material) or the textured arrow body (4 x 4 strips per material pass) }
procedure TXArrowBrush.Sub_004C9A0C(var rci: TRenderContextInfo);
var
  M: TXGetLineNodeEvent;
  Dir, Up: TAffineVector;                       { 4C, 58 }
  V10, V1C, V28, V34, V40: TAffineVector;
  Q0, Q1, Q2, Q3, Q4, Q5, Q6, Q7, Q8, Q9: TAffineVector; { 64, 70, 7C, 88, 94, A0, AC, B8, C4, D0 }
  VDC, VE8: TAffineVector;
  C: TVector;                                   { F4 }
  I, J: Integer;
  Mat: TOSWMaterial;
  St: TOSWStateCache;
begin
  if rci.ignoreMaterials then Exit;
  if Assigned(FOnGetHeight) then
    M := FOnGetHeight
  else
    M := Sub_0059B130;
  Dir := Sub_004A2504(FEndPoint.Sub_00890D28, FStartPoint.Sub_00890D28);
  FField0240 := FStartPoint.Sub_00890D28;
  FField0238 := FEndPoint.Sub_00890D28;
  if Sub_004A31FC(Dir) > 1E-5 then
    Dir := Sub_004A3308(Dir)
  else
  begin
    Dir := Sub_004A3308(Sub_004A2504(FField0763.Sub_00890D28, FField0757.Sub_00890D28));
    FField0240 := FField0757.Sub_00890D28;
    FField0238 := FField0763.Sub_00890D28;
    if Sub_004A31FC(Dir) < 1E-5 then
    begin
      Sub_004A2188(Dir, 0, 0, 1);
      Sub_004A2188(FField0238, 0, 0, 1);
      Sub_004A2188(FField0240, 0, 0, 0);
    end;
  end;
  Dir[1] := 0;
  Up := Dir;
  Up := Sub_004A3C30(Up, -Pi / 2);
  Sub_004A328C(Dir);
  Sub_004A328C(Up);
  if FProcedural or (FMaterial = nil) then
  begin
    V10 := Sub_004A368C(Dir, FArrowOffsetTop);
    V1C := Sub_004A368C(Dir, FArrowOffsetBase);
    V28 := Sub_004A368C(Up, FArrowThickTop);
    V34 := Sub_004A368C(Up, FArrowThickBase);
    V40 := Sub_004A368C(Up, FArrowThickMiddle);
    Up := Sub_004A368C(Up, FArrowWidth);
    Dir := Sub_004A368C(Dir, FArrowHeight);
    Q0 := Sub_004A2338(FStartPoint.Sub_00890D28, V34);
    Q2 := Sub_004A2338(FEndPoint.Sub_00890D28, V28);
    Q3 := Sub_004A2338(FEndPoint.Sub_00890D28, Up);
    Q3 := Sub_004A2504(Q3, V10);
    Q4 := Sub_004A2338(FEndPoint.Sub_00890D28, Dir);
    Q5 := Sub_004A2504(FEndPoint.Sub_00890D28, Up);
    Q5 := Sub_004A2504(Q5, V10);
    Q6 := Sub_004A2504(FEndPoint.Sub_00890D28, V28);
    Q8 := Sub_004A2504(FStartPoint.Sub_00890D28, V34);
    Q9 := Sub_004A2338(FStartPoint.Sub_00890D28, V1C);
    Q1 := Sub_004A2C00(FStartPoint.Sub_00890D28, FEndPoint.Sub_00890D28, 0.5);
    Q7 := Q1;
    Q1 := Sub_004A2338(Q1, V40);
    Q7 := Sub_004A2504(Q7, V40);
    FOutline.Sub_00877478(rci);
    glBegin(GL_LINE_STRIP);
    if FField0291 then
    begin
      Q9[1] := FField0239; glVertex3fv(@Q9);
      Q0[1] := FField0239; glVertex3fv(@Q0);
      Q1[1] := FField0239; glVertex3fv(@Q1);
      Q2[1] := FField0239; glVertex3fv(@Q2);
      Q3[1] := FField0239; glVertex3fv(@Q3);
      Q4[1] := FField0239; glVertex3fv(@Q4);
      Q5[1] := FField0239; glVertex3fv(@Q5);
      Q6[1] := FField0239; glVertex3fv(@Q6);
      Q7[1] := FField0239; glVertex3fv(@Q7);
      Q8[1] := FField0239; glVertex3fv(@Q8);
    end
    else
    begin
      M(Q9[1], Q9[0], -Q9[2]); glVertex3fv(@Q9);
      M(Q0[1], Q0[0], -Q0[2]); glVertex3fv(@Q0);
      M(Q1[1], Q1[0], -Q1[2]); glVertex3fv(@Q1);
      M(Q2[1], Q2[0], -Q2[2]); glVertex3fv(@Q2);
      M(Q3[1], Q3[0], -Q3[2]); glVertex3fv(@Q3);
      M(Q4[1], Q4[0], -Q4[2]); glVertex3fv(@Q4);
      M(Q5[1], Q5[0], -Q5[2]); glVertex3fv(@Q5);
      M(Q6[1], Q6[0], -Q6[2]); glVertex3fv(@Q6);
      M(Q7[1], Q7[0], -Q7[2]); glVertex3fv(@Q7);
      M(Q8[1], Q8[0], -Q8[2]); glVertex3fv(@Q8);
    end;
    glVertex3fv(@Q9);
    glEnd;
    FOutline.Sub_00877624(rci);
  end
  else
  begin
    VDC := Sub_004A368C(Up, FArrowMaterialWidth / 2);
    VE8 := Sub_004A368C(Dir, Sub_004A3910(FEndPoint.Sub_00890D28, FStartPoint.Sub_00890D28));
    FMaterial.FMaterial.Sub_004EF810(rci);
    if FField0569 then
    begin
      St := rci.GLStates;
      St.Sub_0088F0F0(stBlend);
      St.Sub_0088F0F0(stAlphaTest);
      St.Sub_0088FB78(bfSrcAlpha, bfOneMinusSrcAlpha);
      St.Sub_0088FC8C(GL_FRONT_AND_BACK, GL_AMBIENT_AND_DIFFUSE);
      Mat := FMaterial.FMaterial;
      if Mat.FLibMaterial <> nil then
        C := Mat.FLibMaterial.FMaterial.FFrontProperties.FDiffuse.FColor
      else
        C := Mat.FFrontProperties.FDiffuse.FColor;
      C[3] := C[3] * FOpacity;
      glColor4fv(@C);
    end;
    repeat
      for I := 0 to 3 do
      begin
        Q0 := Sub_004A2504(FField0240, VDC);
        Q0 := Sub_004A2338(Q0, Sub_004A368C(VDC, (I * 2) / 4));
        Q1 := Sub_004A2338(Q0, Sub_004A368C(VDC, 0.5));
        if FField0291 then
        begin
          Q0[1] := FField0239;
          Q1[1] := FField0239;
        end
        else
        begin
          M(Q0[1], Q0[0], -Q0[2]);
          M(Q1[1], Q1[0], -Q1[2]);
        end;
        glBegin(GL_TRIANGLE_STRIP);
        glNormal3fv(@YVector);
        xglTexCoord2f((I + 1) / 4, 0);
        glVertex3fv(@Q1);
        xglTexCoord2f(I / 4, 0);
        glVertex3fv(@Q0);
        for J := 0 to 3 do
        begin
          Q2 := Sub_004A2338(Q1, Sub_004A368C(VE8, 0.25));
          Q3 := Sub_004A2338(Q0, Sub_004A368C(VE8, 0.25));
          if FField0291 then
          begin
            Q2[1] := FField0239;
            Q3[1] := FField0239;
          end
          else
          begin
            M(Q2[1], Q2[0], -Q2[2]);
            M(Q3[1], Q3[0], -Q3[2]);
          end;
          xglTexCoord2f((I + 1) / 4, (J + 1) / 4);
          glVertex3fv(@Q2);
          xglTexCoord2f(I / 4, (J + 1) / 4);
          glVertex3fv(@Q3);
          Q0 := Q3;
          Q1 := Q2;
        end;
        glEnd;
      end;
    until not FMaterial.FMaterial.Sub_004EFAFC(rci);
  end;
end;

procedure TXArrowBrush.Sub_0059B130(var Value: Single; X, Z: Single);
begin
  PInteger(@Value)^ := 0;
end;

function TXArrowBrush.GetAngle: Single;
var
  L: Single;
  A, D, C: TAffineVector;
begin
  Sub_004A2188(A, 0, 0, 1);
  Sub_004A2504(FField0240, FField0238, D);
  D[1] := 0;
  L := Sub_004A3264(D);
  if 1E-5 < L then
  begin
    Result := Sub_004A6520(Sub_004A67B8(Sub_004A3528(A, Sub_004A368C(D, 1 / Sqrt(L)))));
    Sub_004A2A60(D, A, C);
    if C[1] >= 0 then
      Result := 360 - Result;
  end
  else
    Result := 0;
end;

procedure TXArrowBrush.SetProcedural(Value: Boolean);
begin
  if Value <> FProcedural then
    FProcedural := Value;
end;

procedure TXArrowBrush.Sub_0059B23C(const AFileName: AnsiString);
var
  P: TOSWParserEx;
begin
  P := TOSWParserEx.Create;
  if P.Sub_008990CC(AFileName) then
    Sub_0059B2B4(P.Sub_008990A4(0));
  P.Free;
end;

procedure TXArrowBrush.Sub_0059B2B4(Node: TOSWParserStruct);
begin
  if Node = nil then Exit;
  FArrowWidth := Node.Sub_00896B1C('ArrowWidth', 0.1);
  FArrowHeight := Node.Sub_00896B1C('ArrowHeight', 0.3);
  FArrowThickBase := Node.Sub_00896B1C('ArrowThickBase', 0.05);
  FArrowThickMiddle := Node.Sub_00896B1C('ArrowThickMiddle', 0.05);
  FArrowThickTop := Node.Sub_00896B1C('ArrowThickTop', 0.05);
  FArrowMaterialWidth := Node.Sub_00896B1C('ArrowMaterialWidth', 1.0);
  FArrowOffsetBase := Node.Sub_00896B1C('ArrowOffsetBase', 0.05);
  FArrowOffsetTop := Node.Sub_00896B1C('ArrowOffsetTop', 0.05);
  SetProcedural(Node.Sub_008967B4('Procedural', True));
  SetMaterialName(Node.Sub_00896BAC('MaterialName', ''));
  FOutline.Sub_008776B8(Node.Sub_008959F8('LineSetup'));
end;

procedure TXArrowBrush.SetMaterialName(const Value: AnsiString);
begin
  if not SameText(FMaterialName, Value) then
  begin
    FMaterialName := Value;
    if FMaterialLibrary <> nil then
      FMaterial := FMaterialLibrary.Sub_00870B20(FMaterialName)
    else
      FMaterial := nil;
  end;
end;

procedure TXArrowBrush.SetMaterialLibrary(Value: TXMaterialLibraryInterface);
begin
  FMaterialLibrary := Value;
  if FMaterialLibrary <> nil then
  begin
    FMaterial := FMaterialLibrary.Sub_00870B20(FMaterialName);
    Exit;
  end;
  FMaterial := nil;
end;

end.
