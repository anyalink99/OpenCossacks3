unit XDScriptDebug;
{$I oc3.inc}

{ Script API "debug" of the game (native unit XDScriptDebug): debug lines (drawn by a tracer FX manager whose only
  particle renders GL lines), boxes, spheres and axes made of lines, 3D debug texts (flat texts under the render
  tree's out-shader node) and the OpenGL driver info. Sub_006EB640 registers the 13 stdcall handlers with a script
  unit (TDSUnit slot $30). Written from the disassembly of decomp/game-g/cossacks.exe, checked against this
  repository's decomp/ recovery (script carriers). }

interface

uses
  Classes, SysUtils, Math, OSWVectorTypes, OSWMisc, OSWGeometry, OSWTexture, OSWPersistentClasses, OSWScene,
  OSWOpenGL, OSWBitmapFont, OSWCrossPlatform, dsUnit, XTracerFX;

type
  { native VMT 0x6EB4D4, InstanceSize $30: one debug line }
  TDebugPoint = class(TObject)
  public
    FLineStart: TAffineVector;                   { 04 }
    FLineEnd: TAffineVector;                     { 10 }
    FColor: TVector;                             { 1C }
    FName: string;                               { 2C }
  end;

  { native VMT 0x6EB540, InstanceSize $4C: the particle that renders all debug lines }
  TXDebugLines = class(TXTracerParticle)
  public
    FDebugPoints: TPersistentObjectList;         { 48 TDebugPoint }
    procedure Sub_008820E4(var rci: TRenderContextInfo; Renderer: TXTracerFXRenderer); override; { slot 0, 0x6EBCC8 }
    constructor Create(AManager: TXTracerFXManager); override;                                 { slot 1, 0x6EBC44 }
    destructor Destroy; override;                                                              { 0x6EBC98 }
  end;

  { native VMT 0x6EB5A4, InstanceSize $FC }
  TXDebugLinesManager = class(TXTracerFXManager)
  public
    FLines: TXDebugLines;                        { F8 }
    constructor Create(AOwner: TComponent); override;                                          { 0x6EBBE0 }
  end;

var
  G008FA4DC: TXDebugLinesManager;   { the debug lines (created by the first DebugDrawLine) }
  G008FA4E0: TOSWBaseSceneObject;   { parent of the debug texts (created by the first DebugTextWrite) }

function Sub_006EB640(AUnit: TDSUnit): Boolean;   { register the script functions }

{ script handlers }
procedure Sub_006EBD30(const name: AnsiString); stdcall;
procedure Sub_006EBDA0(const name: AnsiString; x1, y1, z1, x2, y2, z2: Single; r, g, b: Single); stdcall;
procedure Sub_006EBE50(const name: AnsiString; const PStart, PEnd: TAffineVector; r, g, b: Single); stdcall;
procedure Sub_006EBE80(const name: AnsiString; x, y, z, size, r, g, b: Single); stdcall;
procedure Sub_006EC364(const name: AnsiString; x, y, z, radius: Single; slices, stacks: Integer;
  r, g, b: Single); stdcall;
procedure Sub_006EC668(const name: AnsiString; x, y, z, nx, ny, nz: Single; r, g, b: Single); stdcall;
procedure Sub_006EC710(const id, font, text: AnsiString; x, y, z, scale, r, g, b, a: Single;
  align, layout: Integer); stdcall;
procedure Sub_006EC824(const id: AnsiString); stdcall;
function Sub_006EC884: Integer; stdcall;
procedure Sub_006EC89C(const index: Integer); stdcall;
procedure Sub_006EC8D8(const index: Integer; id, font, text: AnsiString; x, y, z, scale, r, g, b, a: Single;
  align, layout: Integer); stdcall;
procedure Sub_006ECA04(const index: Integer; var id, font, text: AnsiString; var x, y, z, scale, r, g, b, a: Single;
  var align, layout: Integer); stdcall;
function Sub_006ECB20(const id: AnsiString): Integer; stdcall;
procedure Sub_006ECB74(var iglvendor: Integer; var iglversion: Integer; var iglrenderer: Integer); stdcall;

implementation

uses
  XDMScript, XProject, XRenderer, XGui, XGuiLayer, XFont, XResource, XParticleFX;

const
  GL_LINES = 1;
  GL_CURRENT_COLOR = $0B00;

{ ---------------------------------------------------------------- TXDebugLines }

constructor TXDebugLines.Create(AManager: TXTracerFXManager);
begin
  inherited Create(AManager);
  FDebugPoints := TPersistentObjectList.Create;
  FDebugPoints.FOwnsItems := False;
end;

destructor TXDebugLines.Destroy;
begin
  FDebugPoints.Sub_0089E1B4;
  inherited Destroy;
end;

procedure TXDebugLines.Sub_008820E4(var rci: TRenderContextInfo; Renderer: TXTracerFXRenderer);
var
  I: Integer;
  P: TDebugPoint;
  Saved: TVector;
begin
  glGetFloatv(GL_CURRENT_COLOR, @Saved);
  glBegin(GL_LINES);
  for I := FDebugPoints.FCount - 1 downto 0 do
  begin
    P := TDebugPoint(FDebugPoints.Sub_0089DF30(I));
    glColor4fv(@P.FColor);
    glVertex3fv(@P.FLineStart);
    glVertex3fv(@P.FLineEnd);
  end;
  glEnd;
  glColor4fv(@Saved);
end;

{ ---------------------------------------------------------------- TXDebugLinesManager }

constructor TXDebugLinesManager.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FRenderMode := tfxLineMode;
  FLines := TXDebugLines.Create(Self);
  FParticles.Sub_0089DD90(FLines);
end;

{ ---------------------------------------------------------------- lines }

procedure Sub_006EBD30(const name: AnsiString); stdcall;
var
  I: Integer;
begin
  if G008FA4DC <> nil then
    for I := G008FA4DC.FLines.FDebugPoints.FCount - 1 downto 0 do
      if (name = '') or SameText(TDebugPoint(G008FA4DC.FLines.FDebugPoints.Sub_0089DF30(I)).FName, name) then
        G008FA4DC.FLines.FDebugPoints.Sub_0089E128(I);
end;

procedure Sub_006EBDA0(const name: AnsiString; x1, y1, z1, x2, y2, z2: Single; r, g, b: Single); stdcall;
var
  P: TDebugPoint;
begin
  if G008FA4DC = nil then
  begin
    G008FA4DC := TXDebugLinesManager.Create(nil);
    G008FA4DC.Sub_00883154(XDMScript.Sub_00705944.F4C.FResource.FPFXCollection.TracerFXRenderer);
  end;
  P := TDebugPoint.Create;
  P.FName := name;
  P.FLineStart[0] := x1;
  P.FLineStart[1] := y1;
  P.FLineStart[2] := z1;
  P.FLineEnd[0] := x2;
  P.FLineEnd[1] := y2;
  P.FLineEnd[2] := z2;
  P.FColor[0] := r;
  P.FColor[1] := g;
  P.FColor[2] := b;
  P.FColor[3] := 1.0;
  G008FA4DC.FLines.FDebugPoints.Sub_0089DD90(P);
end;

procedure Sub_006EBE50(const name: AnsiString; const PStart, PEnd: TAffineVector; r, g, b: Single); stdcall;
begin
  Sub_006EBDA0(name, PStart[0], PStart[1], PStart[2], PEnd[0], PEnd[1], PEnd[2], r, g, b);
end;

procedure Sub_006EBE80(const name: AnsiString; x, y, z, size, r, g, b: Single); stdcall;
var
  C: TAffineVector;

  procedure Edge(AX, AY, AZ, BX, BY, BZ: Single);
  var
    PA, PB: TAffineVector;
  begin
    PB := Sub_004A27A4(C, Sub_004A2144(BX, BY, BZ), size);
    PA := Sub_004A27A4(C, Sub_004A2144(AX, AY, AZ), size);
    Sub_006EBE50(name, PA, PB, r, g, b);
  end;

begin
  C[0] := x;
  C[1] := y;
  C[2] := z;
  Edge(-1, -1, -1, 1, -1, -1);
  Edge(-1, -1, 1, 1, -1, 1);
  Edge(-1, 1, -1, 1, 1, -1);
  Edge(-1, 1, 1, 1, 1, 1);
  Edge(-1, -1, -1, -1, 1, -1);
  Edge(1, -1, -1, 1, 1, -1);
  Edge(-1, -1, 1, -1, 1, 1);
  Edge(1, -1, 1, 1, 1, 1);
  Edge(-1, -1, -1, -1, -1, 1);
  Edge(-1, 1, -1, -1, 1, 1);
  Edge(1, -1, -1, 1, -1, 1);
  Edge(1, 1, -1, 1, 1, 1);
end;

procedure Sub_006EC364(const name: AnsiString; x, y, z, radius: Single; slices, stacks: Integer;
  r, g, b: Single); stdcall;
const
  C90: Extended = 90; CM90: Extended = -90; C0: Extended = 0; C360: Extended = 360;
var
  Top, Bottom, StartLon, EndLon, LatStep, LonStep: Extended;
  SinTop, CosTop, SinBottom, CosBottom, SinLon, CosLon: Extended;
  Lat, NextLat, Lon: Extended;
  Stack, Slice: Integer;
  Upper, Lower, Prev: TAffineVector;
begin
  Top := DegToRad(C90);
  Bottom := DegToRad(CM90);
  StartLon := DegToRad(C0);
  EndLon := DegToRad(C360);
  LonStep := (EndLon - StartLon) / slices;
  LatStep := (Top - Bottom) / stacks;
  Lat := Top;
  NextLat := Lat - LatStep;
  for Stack := 0 to stacks - 1 do
  begin
    Lon := StartLon;
    SinCos(Lat, SinTop, CosTop);
    SinCos(NextLat, SinBottom, CosBottom);
    SinCos(Lon, SinLon, CosLon);
    Upper[0] := CosTop * SinLon * radius + x;
    Upper[1] := SinTop * radius + y;
    Upper[2] := CosTop * CosLon * radius + z;
    Lower[1] := SinBottom * radius + y;
    Prev := Upper;
    for Slice := 0 to slices do
    begin
      SinCos(Lon, SinLon, CosLon);
      Upper[0] := CosTop * SinLon * radius + x;
      Upper[2] := CosTop * CosLon * radius + z;
      Lower[0] := CosBottom * SinLon * radius + x;
      Lower[2] := CosBottom * CosLon * radius + z;
      Lon := Lon + LonStep;
      Sub_006EBE50(name, Prev, Upper, r, g, b);
      Sub_006EBE50(name, Upper, Lower, r, g, b);
      Prev := Lower;
    end;
    Lat := NextLat;
    NextLat := NextLat - LatStep;
  end;
end;

procedure Sub_006EC668(const name: AnsiString; x, y, z, nx, ny, nz: Single; r, g, b: Single); stdcall;
var
  Axis: TAffineVector;
begin
  Sub_004A2144(Axis, nx, ny, nz);
  if Sub_004A31FC(Axis) > 1E-6 then
  begin
    Sub_004A328C(Axis);
    Sub_006EBE80(name, x, y, z, 0.005, r, g, b);
    Sub_006EBDA0(name, x, y, z, x + Axis[0], y + Axis[1], z + Axis[2], r, g, b);
  end;
end;

{ ---------------------------------------------------------------- texts }

procedure Sub_006EC710(const id, font, text: AnsiString; x, y, z, scale, r, g, b, a: Single;
  align, layout: Integer); stdcall;
var
  F: TOSWBitmapFont;
  T: TOSWFlatText;
begin
  if G008FA4E0 = nil then
  begin
    G008FA4E0 := XDMScript.Sub_00705944.F4C.GetRenderTree.FOutShaderRender.Sub_004C9EE4(TOSWBaseSceneObject);
    G008FA4E0.SetObjectsSorting(osNone);
    G008FA4E0.SetVisibilityCulling(vcObjectBased);
    G008FA4E0.FObjectStyle := G008FA4E0.FObjectStyle + [osNoVisibilityCulling];
  end;
  F := XDMScript.Sub_00705944.F4C.GetGuiBaseControl.Fonts.Sub_005A47C0(font);
  if F <> nil then
  begin
    T := TOSWFlatText(G008FA4E0.Sub_004C9EE4(TOSWFlatText));
    T.FObjectStyle := T.FObjectStyle - [osNoVisibilityCulling];
    T.Name := id;
    T.SetText(text);
    T.SetBitmapFont(F);
    T.FPosition.Sub_00890CA4(x, y, z);
    T.FScaling.Sub_00890BBC(scale);
    T.ModulateColor.Sub_004E9BF0(r, g, b, a);
    T.SetAlignment(TAlignment(Byte(align)));
    T.SetLayout(TOSWTextLayout(Byte(layout)));
  end;
end;

procedure Sub_006EC824(const id: AnsiString); stdcall;
var
  I: Integer;
begin
  if G008FA4E0 = nil then Exit;
  for I := G008FA4E0.Sub_004C9D90 - 1 downto 0 do
    if (id = '') or SameText(G008FA4E0.Sub_004C9D70(I).Name, id) then
      G008FA4E0.Sub_004C9D70(I).Free;
end;

function Sub_006EC884: Integer; stdcall;
begin
  if G008FA4E0 <> nil then
  begin
    Result := G008FA4E0.Sub_004C9D90;
    Exit;
  end;
  Result := 0;
end;

procedure Sub_006EC89C(const index: Integer); stdcall;
begin
  if G008FA4E0 = nil then Exit;
  if index < 0 then Exit;
  if index >= G008FA4E0.Sub_004C9D90 then Exit;
  G008FA4E0.Sub_004C9D70(index).Free;
end;

procedure Sub_006EC8D8(const index: Integer; id, font, text: AnsiString; x, y, z, scale, r, g, b, a: Single;
  align, layout: Integer); stdcall;
var
  F: TOSWBitmapFont;
  T: TOSWFlatText;
begin
  if (G008FA4E0 <> nil) and (index >= 0) and (index < G008FA4E0.Sub_004C9D90) and
    (G008FA4E0.Sub_004C9D70(index) is TOSWFlatText) then
  begin
    T := TOSWFlatText(G008FA4E0.Sub_004C9D70(index));
    T.Name := id;
    F := XDMScript.Sub_00705944.F4C.GetGuiBaseControl.Fonts.Sub_005A47C0(font);
    if F <> nil then T.SetBitmapFont(F);
    T.SetText(text);
    T.FPosition.Sub_00890CA4(x, y, z);
    T.FScaling.Sub_00890BBC(scale);
    T.ModulateColor.Sub_004E9BF0(r, g, b, a);
    T.SetAlignment(TAlignment(Byte(align)));
    T.SetLayout(TOSWTextLayout(Byte(layout)));
  end;
end;

procedure Sub_006ECA04(const index: Integer; var id, font, text: AnsiString; var x, y, z, scale, r, g, b, a: Single;
  var align, layout: Integer); stdcall;
var
  T: TOSWFlatText;
  Item: TXFontItem;
begin
  if (G008FA4E0 <> nil) and (index >= 0) and (index < G008FA4E0.Sub_004C9D90) and
    (G008FA4E0.Sub_004C9D70(index) is TOSWFlatText) then
  begin
    T := TOSWFlatText(G008FA4E0.Sub_004C9D70(index));
    id := T.Name;
    Item := XDMScript.Sub_00705944.F4C.GetGuiBaseControl.Fonts.Sub_005A4818(TOSWBitmapFont(T.BitmapFont));
    if Item <> nil then
      font := Item.FName
    else
      font := '';
    text := T.Text;
    x := T.FPosition.FCoords[0];
    y := T.FPosition.FCoords[1];
    z := T.FPosition.FCoords[2];
    scale := T.FScaling.FCoords[0];
    r := T.ModulateColor.FColor[0];
    g := T.ModulateColor.FColor[1];
    b := T.ModulateColor.FColor[2];
    a := T.ModulateColor.FColor[3];
    align := Ord(T.Alignment);
    layout := Ord(T.Layout);
  end;
end;

function Sub_006ECB20(const id: AnsiString): Integer; stdcall;
var
  I: Integer;
begin
  Result := -1;
  if G008FA4E0 <> nil then
    for I := G008FA4E0.Sub_004C9D90 - 1 downto 0 do
      if SameText(G008FA4E0.Sub_004C9D70(I).Name, id) then
      begin
        Result := I;
        Exit;
      end;
end;

procedure Sub_006ECB74(var iglvendor: Integer; var iglversion: Integer; var iglrenderer: Integer); stdcall;
begin
  iglvendor := Ord(Sub_004B004C) and $7F;
  iglversion := Sub_004B016C;
  iglrenderer := Sub_004B0234;
end;

{ ---------------------------------------------------------------- registration }

function Sub_006EB640(AUnit: TDSUnit): Boolean;
begin
  AUnit.Sub_0051A78C('procedure DebugDrawClean(const name: string)', @Sub_006EBD30);
  AUnit.Sub_0051A78C('procedure DebugDrawLine(const name: string; x1, y1, z1, x2, y2, z2: Float; r, g, b: Float)', @Sub_006EBDA0);
  AUnit.Sub_0051A78C('procedure DebugDrawBox(const name: string; x, y, z, size, r, g, b: Float)', @Sub_006EBE80);
  AUnit.Sub_0051A78C('procedure DebugDrawSphere(const name: string; x, y, z, radius: Float; slices, stacks: Integer; r, g, b: Float)', @Sub_006EC364);
  AUnit.Sub_0051A78C('procedure DebugDrawAxis(const name: string; x, y, z, nx, ny, nz: Float; r, g, b: Float)', @Sub_006EC668);
  AUnit.Sub_0051A78C('procedure DebugTextWrite(const id, font, text: string; x, y, z, scale, r, g, b, a: Float; align, layout: Integer)', @Sub_006EC710);
  AUnit.Sub_0051A78C('procedure DebugTextClean(const id: string)', @Sub_006EC824);
  AUnit.Sub_0051A78C(' function DebugTextCount: Integer', @Sub_006EC884);
  AUnit.Sub_0051A78C('procedure DebugTextDelete(const index: Integer)', @Sub_006EC89C);
  AUnit.Sub_0051A78C('procedure DebugTextWriteByIndex(const index: Integer; id, font, text: string; x, y, z, scale, r, g, b, a: Float; align, layout: Integer)', @Sub_006EC8D8);
  AUnit.Sub_0051A78C('procedure DebugTextReadByIndex(const index: Integer; var id, font, text: string; var x, y, z, scale, r, g, b, a: Float; var align, layout: Integer)', @Sub_006ECA04);
  AUnit.Sub_0051A78C(' function DebugTextIndexByID(const id: String): Integer', @Sub_006ECB20);
  AUnit.Sub_0051A78C('procedure DebugOGLInfo(var iglvendor: Integer; var iglversion: Integer; var iglrenderer: Integer)', @Sub_006ECB74);
  Result := True;
end;

initialization

finalization
  if G008FA4DC <> nil then
    Sub_0089151C(G008FA4DC);

end.
