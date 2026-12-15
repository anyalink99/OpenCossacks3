unit XDScriptDebug;

// Registration strings preserve the spelling and parameter names exposed to game scripts.
interface

uses Classes, dsUnit, Math, OSWGeometry, OSWPersistentClasses, OSWState, XTracerFX, OSWTexture;

type
  TDebugPoint = class(TObject) // @size $30
  public
    StartPoint: TAffineVector; // @offset $04
    EndPoint: TAffineVector; // @offset $10
    Color: TVector; // @offset $1C
    Name: AnsiString; // @offset $2C
  end;

  TXDebugLines = class(TXTracerParticle) // @size $4C
  public
    Lines: TPersistentObjectList; // @offset $48
    procedure Render(var RCI: TRenderContextInfo; Renderer: TXTracerFXRenderer); override; // @addr $6EBCC8 @slot $00
    constructor Create(AManager: TXTracerFXManager); override; // @addr $6EBC44 @slot $04
    destructor Destroy; override; // @addr $6EBC98
  end;

  TXDebugLinesManager = class(TXTracerFXManager) // @size $FC
  published
    FDebugLines: TXDebugLines; // @offset $F8
  public
    constructor Create(AOwner: TComponent); override; // @addr $6EBBE0 @slot $2C
  end;

function RegisterUnit(ScriptUnit: TDSUnit): Boolean; // @addr $6EB640

procedure DScriptDebugDrawClean(const name: AnsiString); stdcall; // @addr $6EBD30
procedure DScriptDebugDrawLine(const name: AnsiString; x1, y1, z1, x2, y2, z2: Single; r, g, b: Single); stdcall; // @addr $6EBDA0
procedure DScriptDebugDrawBox(const name: AnsiString; x, y, z, size, r, g, b: Single); stdcall; // @addr $6EBE80
procedure DScriptDebugDrawSphere(const name: AnsiString; x, y, z, radius: Single; slices, stacks: Integer; r, g, b: Single); stdcall; // @addr $6EC364
procedure DScriptDebugDrawAxis(const name: AnsiString; x, y, z, nx, ny, nz: Single; r, g, b: Single); stdcall; // @addr $6EC668
procedure DScriptDebugTextWrite(const id, font, text: AnsiString; x, y, z, scale, r, g, b, a: Single; align, layout: Integer); stdcall; // @addr $6EC710
procedure DScriptDebugTextClean(const id: AnsiString); stdcall; // @addr $6EC824
function DScriptDebugTextCount: Integer; stdcall; // @addr $6EC884
procedure DScriptDebugTextDelete(const index: Integer); stdcall; // @addr $6EC89C
procedure DScriptDebugTextWriteByIndex(const index: Integer; id, font, text: AnsiString; x, y, z, scale, r, g, b, a: Single; align, layout: Integer); stdcall; // @addr $6EC8D8
procedure DScriptDebugTextReadByIndex(const index: Integer; var id, font, text: AnsiString; var x, y, z, scale, r, g, b, a: Single; var align, layout: Integer); stdcall; // @addr $6ECA04
function DScriptDebugTextIndexByID(const id: AnsiString): Integer; stdcall; // @addr $6ECB20
procedure DScriptDebugOGLInfo(var iglvendor: Integer; var iglversion: Integer; var iglrenderer: Integer); stdcall; // @addr $6ECB74

procedure DebugDrawLine(const Name: AnsiString; const A, B: TAffineVector; R, G, Blue: Single); stdcall; // @addr $6EBE50 @ida "void __stdcall $name(char *Name, float *A, float *B, float R, float G, float Blue);"

implementation

uses OSWCrossPlatform, SysUtils, XDMScript, XProject, XRenderer, XGui, XFont, XResource, XParticleFX,
  OSWBitmapFont, OSWScene, OSWOpenGL, OSWMisc;

var
  DebugLineManager: TXDebugLinesManager = nil; // @addr $8FA4DC
  DebugTextRoot: TOSWBaseSceneObject = nil; // @addr $8FA4E0

{ @routine $6EB640 RegisterUnit }
function RegisterUnit(ScriptUnit: TDSUnit): Boolean;
begin
  Result := False;
  ScriptUnit.CreateFunction('procedure DebugDrawClean(const name: string)', @DScriptDebugDrawClean);
  ScriptUnit.CreateFunction('procedure DebugDrawLine(const name: string; x1, y1, z1, x2, y2, z2: Float; r, g, b: Float)', @DScriptDebugDrawLine);
  ScriptUnit.CreateFunction('procedure DebugDrawBox(const name: string; x, y, z, size, r, g, b: Float)', @DScriptDebugDrawBox);
  ScriptUnit.CreateFunction('procedure DebugDrawSphere(const name: string; x, y, z, radius: Float; slices, stacks: Integer; r, g, b: Float)', @DScriptDebugDrawSphere);
  ScriptUnit.CreateFunction('procedure DebugDrawAxis(const name: string; x, y, z, nx, ny, nz: Float; r, g, b: Float)', @DScriptDebugDrawAxis);
  ScriptUnit.CreateFunction('procedure DebugTextWrite(const id, font, text: string; x, y, z, scale, r, g, b, a: Float; align, layout: Integer)', @DScriptDebugTextWrite);
  ScriptUnit.CreateFunction('procedure DebugTextClean(const id: string)', @DScriptDebugTextClean);
  ScriptUnit.CreateFunction(' function DebugTextCount: Integer', @DScriptDebugTextCount);
  ScriptUnit.CreateFunction('procedure DebugTextDelete(const index: Integer)', @DScriptDebugTextDelete);
  ScriptUnit.CreateFunction('procedure DebugTextWriteByIndex(const index: Integer; id, font, text: string; x, y, z, scale, r, g, b, a: Float; align, layout: Integer)', @DScriptDebugTextWriteByIndex);
  ScriptUnit.CreateFunction('procedure DebugTextReadByIndex(const index: Integer; var id, font, text: string; var x, y, z, scale, r, g, b, a: Float; var align, layout: Integer)', @DScriptDebugTextReadByIndex);
  ScriptUnit.CreateFunction(' function DebugTextIndexByID(const id: String): Integer', @DScriptDebugTextIndexByID);
  ScriptUnit.CreateFunction('procedure DebugOGLInfo(var iglvendor: Integer; var iglversion: Integer; var iglrenderer: Integer)', @DScriptDebugOGLInfo);
  Result := True;
end;
{ @end $6EB640 }

{ @routine $6EBBE0 TXDebugLinesManager_Create }
constructor TXDebugLinesManager.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FXRenderMode := tfxLineMode;
  FDebugLines := TXDebugLines.Create(Self);
  Particles.Add(FDebugLines);
end;
{ @end $6EBBE0 }

{ @routine $6EBC44 TXDebugLines_Create }
constructor TXDebugLines.Create(AManager: TXTracerFXManager);
begin
  inherited Create(AManager);
  Lines := TPersistentObjectList.Create;
  Lines.ReleaseStorageOnClear := False;
end;
{ @end $6EBC44 }

{ @routine $6EBC98 TXDebugLines_Destroy }
destructor TXDebugLines.Destroy;
begin
  Lines.CleanFree;
  inherited Destroy;
end;
{ @end $6EBC98 }

{ @routine $6EBCC8 TXDebugLines_Render }
procedure TXDebugLines.Render(var RCI: TRenderContextInfo; Renderer: TXTracerFXRenderer);
var
  PreviousColor: TVector;
  Index: Integer;
  Item: TDebugPoint;
begin
  glGetFloatv($0B00, @PreviousColor);
  glBegin(1);
  for Index := Lines.Count - 1 downto 0 do
  begin
    Item := TDebugPoint(Lines.Get(Index));
    glColor4fv(@Item.Color);
    glVertex3fv(@Item.StartPoint);
    glVertex3fv(@Item.EndPoint);
  end;
  glEnd;
  glColor4fv(@PreviousColor);
end;
{ @end $6EBCC8 }

{ @routine $6EBD30 DScriptDebugDrawClean }
procedure DScriptDebugDrawClean(const name: AnsiString); stdcall;
var
  Index: Integer;
begin
  if DebugLineManager <> nil then
    for Index := DebugLineManager.FDebugLines.Lines.Count - 1 downto 0 do
      if (name = '') or SameText(TDebugPoint(DebugLineManager.FDebugLines.Lines.Get(Index)).Name, name) then
        DebugLineManager.FDebugLines.Lines.DeleteAndFree(Index);
end;
{ @end $6EBD30 }

{ @routine $6EBDA0 DScriptDebugDrawLine }
procedure DScriptDebugDrawLine(const name: AnsiString; x1, y1, z1, x2, y2, z2: Single; r, g, b: Single); stdcall;
var
  Item: TDebugPoint;
begin
  if DebugLineManager = nil then
  begin
    DebugLineManager := TXDebugLinesManager.Create(nil);
    DebugLineManager.SetRenderer(DMScript.FProject.Resources.FParticleFX.TracerFXRenderer);
  end;
  Item := TDebugPoint.Create;
  Item.Name := name;
  Item.StartPoint[0] := x1;
  Item.StartPoint[1] := y1;
  Item.StartPoint[2] := z1;
  Item.EndPoint[0] := x2;
  Item.EndPoint[1] := y2;
  Item.EndPoint[2] := z2;
  Item.Color[0] := r;
  Item.Color[1] := g;
  Item.Color[2] := b;
  Item.Color[3] := 1;
  DebugLineManager.FDebugLines.Lines.Add(Item);
end;
{ @end $6EBDA0 }

{ @routine $6EBE50 DebugDrawLine }
procedure DebugDrawLine(const Name: AnsiString; const A, B: TAffineVector; R, G, Blue: Single); stdcall;
begin
  DScriptDebugDrawLine(Name, A[0], A[1], A[2], B[0], B[1], B[2], R, G, Blue);
end;
{ @end $6EBE50 }

{ @routine $6EBE80 DScriptDebugDrawBox }
procedure DScriptDebugDrawBox(const name: AnsiString; x, y, z, size, r, g, b: Single); stdcall;
var
  Center: TAffineVector;
begin
  Center[0] := x;
  Center[1] := y;
  Center[2] := z;
  DebugDrawLine(name,
    VectorCombine(Center, AffineVectorMake(-1, -1, -1), size),
    VectorCombine(Center, AffineVectorMake(1, -1, -1), size), r, g, b);
  DebugDrawLine(name,
    VectorCombine(Center, AffineVectorMake(-1, -1, 1), size),
    VectorCombine(Center, AffineVectorMake(1, -1, 1), size), r, g, b);
  DebugDrawLine(name,
    VectorCombine(Center, AffineVectorMake(-1, 1, -1), size),
    VectorCombine(Center, AffineVectorMake(1, 1, -1), size), r, g, b);
  DebugDrawLine(name,
    VectorCombine(Center, AffineVectorMake(-1, 1, 1), size),
    VectorCombine(Center, AffineVectorMake(1, 1, 1), size), r, g, b);
  DebugDrawLine(name,
    VectorCombine(Center, AffineVectorMake(-1, -1, -1), size),
    VectorCombine(Center, AffineVectorMake(-1, 1, -1), size), r, g, b);
  DebugDrawLine(name,
    VectorCombine(Center, AffineVectorMake(1, -1, -1), size),
    VectorCombine(Center, AffineVectorMake(1, 1, -1), size), r, g, b);
  DebugDrawLine(name,
    VectorCombine(Center, AffineVectorMake(-1, -1, 1), size),
    VectorCombine(Center, AffineVectorMake(-1, 1, 1), size), r, g, b);
  DebugDrawLine(name,
    VectorCombine(Center, AffineVectorMake(1, -1, 1), size),
    VectorCombine(Center, AffineVectorMake(1, 1, 1), size), r, g, b);
  DebugDrawLine(name,
    VectorCombine(Center, AffineVectorMake(-1, -1, -1), size),
    VectorCombine(Center, AffineVectorMake(-1, -1, 1), size), r, g, b);
  DebugDrawLine(name,
    VectorCombine(Center, AffineVectorMake(-1, 1, -1), size),
    VectorCombine(Center, AffineVectorMake(-1, 1, 1), size), r, g, b);
  DebugDrawLine(name,
    VectorCombine(Center, AffineVectorMake(1, -1, -1), size),
    VectorCombine(Center, AffineVectorMake(1, -1, 1), size), r, g, b);
  DebugDrawLine(name,
    VectorCombine(Center, AffineVectorMake(1, 1, -1), size),
    VectorCombine(Center, AffineVectorMake(1, 1, 1), size), r, g, b);
end;
{ @end $6EBE80 }

{ @routine $6EC364 DScriptDebugDrawSphere }
procedure DScriptDebugDrawSphere(const name: AnsiString; x, y, z, radius: Single; slices, stacks: Integer; r, g, b: Single); stdcall;
var
  P, Q, Previous: TAffineVector;
  North, South, West, East, LatitudeStep, LongitudeStep, SinUpper, CosUpper, SinLower, CosLower, SinLong, CosLong: Extended;
  I, J: Integer;
  Upper, Lower, Longitude: Extended;
begin
  North := Math.DegToRad(90);
  South := Math.DegToRad(-90);
  West := Math.DegToRad(0);
  East := Math.DegToRad(360);
  LongitudeStep := (East - West) / slices;
  LatitudeStep := (North - South) / stacks;
  Upper := North;
  Lower := Upper - LatitudeStep;
  for I := 0 to stacks - 1 do
  begin
    Longitude := West;
    Math.SinCos(Upper, SinUpper, CosUpper);
    Math.SinCos(Lower, SinLower, CosLower);
    Math.SinCos(Longitude, SinLong, CosLong);
    P[0] := CosUpper * SinLong * radius + x;
    P[1] := SinUpper * radius + y;
    P[2] := CosUpper * CosLong * radius + z;
    Q[1] := SinLower * radius + y;
    Previous := P;
    for J := 0 to slices do
    begin
      Math.SinCos(Longitude, SinLong, CosLong);
      P[0] := CosUpper * SinLong * radius + x;
      P[2] := CosUpper * CosLong * radius + z;
      Q[0] := CosLower * SinLong * radius + x;
      Q[2] := CosLower * CosLong * radius + z;
      Longitude := Longitude + LongitudeStep;
      DebugDrawLine(name, Previous, P, r, g, b);
      DebugDrawLine(name, P, Q, r, g, b);
      Previous := Q;
    end;
    Upper := Lower;
    Lower := Lower - LatitudeStep;
  end;
end;
{ @end $6EC364 }

{ @routine $6EC668 DScriptDebugDrawAxis }
procedure DScriptDebugDrawAxis(const name: AnsiString; x, y, z, nx, ny, nz: Single; r, g, b: Single); stdcall;
var
  Direction: TAffineVector;
begin
  Direction := AffineVectorMake(nx, ny, nz);
  if VectorLength(Direction) > 1E-6 then
  begin
    NormalizeVector(Direction);
    DScriptDebugDrawBox(name, x, y, z, 0.005, r, g, b);
    DScriptDebugDrawLine(name, x, y, z, x + Direction[0], y + Direction[1],
      z + Direction[2], r, g, b);
  end;
end;
{ @end $6EC668 }

{ @routine $6EC710 DScriptDebugTextWrite }
procedure DScriptDebugTextWrite(const id, font, text: AnsiString; x, y, z, scale, r, g, b, a: Single; align, layout: Integer); stdcall;
var
  Item: TOSWFlatText;
  BitmapFont: TOSWCustomBitmapFont;
begin
  if DebugTextRoot = nil then
  begin
    DebugTextRoot := DMScript.FProject.RenderTree.FOverlayRoot.AddNewChild(TOSWBaseSceneObject);
    DebugTextRoot.SetObjectsSorting(osNone);
    DebugTextRoot.SetVisibilityCulling(vcObjectBased);
    DebugTextRoot.ObjectStyle := DebugTextRoot.ObjectStyle + [osNoVisibilityCulling];
  end;
  BitmapFont := DMScript.FProject.GetGuiBaseControl.FFonts.GetFontByName(font);
  if BitmapFont <> nil then
  begin
    Item := TOSWFlatText(DebugTextRoot.AddNewChild(TOSWFlatText));
    Item.ObjectStyle := Item.ObjectStyle - [osNoVisibilityCulling];
    Item.Name := id;
    Item.Text := text;
    Item.BitmapFont := BitmapFont;
    Item.FPosition.SetPoint(x, y, z);
    Item.FScale.Scale(scale);
    Item.ModulateColor.SetColor(r, g, b, a);
    Item.Alignment := TAlignment(align);
    Item.Layout := TOSWTextLayout(layout);
  end;
end;
{ @end $6EC710 }

{ @routine $6EC824 DScriptDebugTextClean }
procedure DScriptDebugTextClean(const id: AnsiString); stdcall;
var
  I: Integer;
begin
  if DebugTextRoot <> nil then
    for I := DebugTextRoot.GetCount - 1 downto 0 do
      if (id = '') or SameText(DebugTextRoot.Get(I).Name, id) then
        DebugTextRoot.Get(I).Destroy;
end;
{ @end $6EC824 }

{ @routine $6EC884 DScriptDebugTextCount }
function DScriptDebugTextCount: Integer; stdcall;
begin
  if DebugTextRoot <> nil then Result := DebugTextRoot.GetCount else Result := 0;
end;
{ @end $6EC884 }

{ @routine $6EC89C DScriptDebugTextDelete }
procedure DScriptDebugTextDelete(const index: Integer); stdcall;
begin
  if (DebugTextRoot <> nil) and (index >= 0) and (index < DebugTextRoot.GetCount) then
    DebugTextRoot.Get(index).Destroy;
end;
{ @end $6EC89C }

{ @routine $6EC8D8 DScriptDebugTextWriteByIndex }
procedure DScriptDebugTextWriteByIndex(const index: Integer; id, font, text: AnsiString; x, y, z, scale, r, g, b, a: Single; align, layout: Integer); stdcall;
var
  Item: TOSWFlatText;
  BitmapFont: TOSWCustomBitmapFont;
begin
  if (DebugTextRoot <> nil) and (index >= 0) and (index < DebugTextRoot.GetCount) and
    (DebugTextRoot.Get(index) is TOSWFlatText) then
  begin
    Item := TOSWFlatText(DebugTextRoot.Get(index));
    Item.Name := id;
    BitmapFont := DMScript.FProject.GetGuiBaseControl.FFonts.GetFontByName(font);
    if BitmapFont <> nil then Item.BitmapFont := BitmapFont;
    Item.Text := text;
    Item.FPosition.SetPoint(x, y, z);
    Item.FScale.Scale(scale);
    Item.ModulateColor.SetColor(r, g, b, a);
    Item.Alignment := TAlignment(align);
    Item.Layout := TOSWTextLayout(layout);
  end;
end;
{ @end $6EC8D8 }

{ @routine $6ECA04 DScriptDebugTextReadByIndex }
procedure DScriptDebugTextReadByIndex(const index: Integer; var id, font, text: AnsiString; var x, y, z, scale, r, g, b, a: Single; var align, layout: Integer); stdcall;
var
  Item: TOSWFlatText;
  FontItem: TXFontItem;
begin
  if (DebugTextRoot <> nil) and (index >= 0) and (index < DebugTextRoot.GetCount) and
    (DebugTextRoot.Get(index) is TOSWFlatText) then
  begin
    Item := TOSWFlatText(DebugTextRoot.Get(index));
    id := Item.Name;
    FontItem := DMScript.FProject.GetGuiBaseControl.FFonts.GetItemByFont(TOSWBitmapFont(Item.BitmapFont));
    if FontItem <> nil then font := FontItem.FName else font := '';
    text := Item.Text;
    x := Item.FPosition.FCoords[0];
    y := Item.FPosition.FCoords[1];
    z := Item.FPosition.FCoords[2];
    scale := Item.FScale.FCoords[0];
    r := Item.ModulateColor.Channels[0];
    g := Item.ModulateColor.Channels[1];
    b := Item.ModulateColor.Channels[2];
    a := Item.ModulateColor.Channels[3];
    align := Ord(Item.Alignment);
    layout := Ord(Item.Layout);
  end;
end;
{ @end $6ECA04 }

{ @routine $6ECB20 DScriptDebugTextIndexByID }
function DScriptDebugTextIndexByID(const id: AnsiString): Integer; stdcall;
var
  I: Integer;
begin
  Result := -1;
  if DebugTextRoot <> nil then
    for I := DebugTextRoot.GetCount - 1 downto 0 do
      if SameText(DebugTextRoot.Get(I).Name, id) then
      begin
        Result := I;
        Break;
      end;
end;
{ @end $6ECB20 }

{ @routine $6ECB74 DScriptDebugOGLInfo }
procedure DScriptDebugOGLInfo(var iglvendor: Integer; var iglversion: Integer; var iglrenderer: Integer); stdcall;
begin
  iglvendor := Ord(GLVendor);
  iglversion := GLVersion;
  iglrenderer := GLRenderer;
end;
{ @end $6ECB74 }

// @unit-initialization $6ECBE0
// @unit-finalization $6ECB9C
initialization

finalization
  if DebugLineManager <> nil then
    OSWCrossPlatform.FreeAndNil(DebugLineManager);

end.
