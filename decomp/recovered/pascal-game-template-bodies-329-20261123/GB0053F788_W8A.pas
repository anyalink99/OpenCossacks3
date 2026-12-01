unit GB0053F788_W8A;
{ OSWSpaceText TOSWSpaceText.BuildList (0x53F830, accepted as GB0053F830 in round 109 with stub nested routines)
  with its two nested line-width functions written out:
    TextLineWidth     0x53F6E0  (ANSI text, FText)
    WideTextLineWidth 0x53F788  (wide text, FWideText)
  Both sum the advance (gmfCellIncX) of the glyph metrics of the font entry (GLScene TFontEntry, OSW layout,
  TypeInfo 'TFontEntry' size $30 at 0x53E8FC; glyphMetrics = anonymous dynamic array .2 of 24-byte
  TGlyphMetricsFloat at +24) from StartIndex to the end of the line (#13).
  Class declarations: wave5/CL3 (OSWSceneObjects.inc, OSWSpaceText.inc); TRenderContextInfo: wave5/OUT1b. }
{$A4}
interface
uses Windows, Classes, Graphics;

type
  TVector = array[0..3] of Single;
  TAffineVector = array[0..2] of Single;
  PVector = ^TVector;
  TMatrix = array[0..3] of TVector;
  PMatrix = ^TMatrix;
  TColorVector = array[0..3] of Single;
  TGLSize = record cx, cy: Integer; end;

  { OSWRenderContextInfo (GLScene TRenderContextInfo, wave5/OUT1b) }
  TRenderContextClippingInfo = record
    origin: TVector;
    clippingDirection: TVector;
    viewPortRadius: Single;
    farClippingDistance: Single;
    frustum: array[0..5] of TVector;   { planes left, top, right, bottom, near, far }
  end;
  TOSWStateCache = class(TObject)
  public
    procedure dep_0088F0F0(aState: Byte);                    { Disable }
    procedure dep_0088FB78(aSourceFactor, aDestFactor: Byte); { SetBlendFunc }
    procedure dep_0088FC8C(aFace, aMode: Integer);           { SetPolygonMode }
  end;
  PRenderContextInfo = ^TRenderContextInfo;
  TRenderContextInfo = record
    scene: TObject;                     // 00
    buffer: TObject;                    // 04
    cameraPosition: TVector;            // 08
    cameraDirection, cameraUp: TVector; // 18, 28
    modelViewMatrix: PMatrix;           // 38
    viewPortSize: TGLSize;              // 3C
    renderDPI: Integer;                 // 44
    materialLibrary: TObject;           // 48
    lightmapLibrary: TObject;           // 4C
    fogDisabledCounter: Integer;        // 50
    lightingDisabledCounter: Integer;   // 54
    drawState: Byte;                    // 58
    objectsSorting: Byte;               // 59
    visibilityCulling: Byte;            // 5A
    guiRenderIndex: Integer;            // 5C
    renderPass: Byte;                   // 60
    GLStates: TOSWStateCache;           // 64
    rcci: TRenderContextClippingInfo;   // 68
    sceneAmbientColor: TColorVector;    // F0
    bufferFaceCull: Boolean;            // 100
    proxySubObject: Boolean;            // 101
    ignoreMaterials: Boolean;           // 102
  end;

  TProgressTimes = record
    deltaTime, newTime: Double;
  end;
  TOSWObjectStyle = (osDirectDraw, osDoesTemperWithColorsOrFaceWinding, osIgnoreDepthBuffer,
    osNoVisibilityCulling);
  TOSWObjectStyles = set of TOSWObjectStyle;
  TObjectChange = (ocTransformation, ocAbsoluteMatrix, ocInvAbsoluteMatrix, ocStructure);
  TObjectChanges = set of TObjectChange;
  TOSWObjectsSorting = (osInherited, osNone, osRenderFarthestFirst, osRenderBlendedLast, osRenderNearestFirst);
  TOSWVisibilityCulling = (vcInherited, vcNone, vcObjectBased, vcHierarchical);
  TOSWProgressEvent = procedure(Sender: TObject; const deltaTime, newTime: Double) of object;

  TOSWCoordinates = class(TObject);       { OSWMisc (type reference) }
  TOSWListHandle = class(TObject);        { OSWContext (type reference) }
  TOSWVirtualHandle = class(TObject);     { _Unit100 (type reference) }
  TOSWScene = class(TComponent);          { OSWScene (type reference) }
  TOSWBehaviours = class(TObject);        { OSWScene (type reference) }
  TOSWObjectEffects = class(TObject);     { OSWScene (type reference) }
  TOSWMaterial = class(TObject)           { OSWTexture }
  public
    procedure dep_004EF810(var rci: TRenderContextInfo);    { Apply }
    procedure dep_004EFAFC(var rci: TRenderContextInfo);    { UnApply }
  end;
  TPersistentObjectList = class(TObject)  { OSWPersistentClasses }
  public
    function dep_0089DF30(Index: Integer): TObject;          { Get }
  end;

  TOSWCadenceAbleComponent = class(TComponent)
  public
    procedure DoProgress(const progressTime: TProgressTimes); virtual;
  end;

  TOSWUpdateAbleComponent = class(TOSWCadenceAbleComponent)
  public
    procedure NotifyChange(Sender: TObject); virtual;
  end;

  TOSWBaseSceneObject = class(TOSWUpdateAbleComponent)
  private
    FAbsoluteMatrix, FInvAbsoluteMatrix: PMatrix;   { 30, 34 }
    FLocalMatrix: PMatrix;                          { 38 }
    FObjectStyle: TOSWObjectStyles;                 { 3C }
    FListHandle: TOSWListHandle;                    { 40 }
    FPosition: TOSWCoordinates;                     { 44 }
    FDirection, FUp: TOSWCoordinates;               { 48, 4C }
    FScaling: TOSWCoordinates;                      { 50 }
    FChanges: TObjectChanges;                       { 54 }
    FParent: TOSWBaseSceneObject;                   { 58 }
    FScene: TOSWScene;                              { 5C }
    FChildren: TPersistentObjectList;               { 60 }
    FVisible: Boolean;                              { 64 }
    FUpdateCount: Integer;                          { 68 }
    FShowAxes: Boolean;                             { 6C }
    FRotation: TOSWCoordinates;                     { 70 }
    FIsCalculating: Boolean;                        { 74 }
    FObjectsSorting: TOSWObjectsSorting;            { 75 }
    FVisibilityCulling: TOSWVisibilityCulling;      { 76 }
    FOnProgress: TOSWProgressEvent;                 { 78 }
    FOnTransformationChanged: TNotifyEvent;         { 80 }
    FOnStructureChanged: TNotifyEvent;              { 88 }
    FGLBehaviours: TOSWBehaviours;                  { 90 }
    FGLObjectEffects: TOSWObjectEffects;            { 94 }
    FTagObject: TObject;                            { 98 }
    FTagFloat: Single;                              { 9C }
  public
    procedure SetVisible(aValue: Boolean); virtual;                 { 14  0x4CC3A4 }
    procedure dep_004CC3B0; virtual;                                { 15 }
    procedure dep_004C99A8; virtual;                                { 16 }
    procedure dep_004CAB0C; virtual;                                { 17 }
    procedure dep_004C99EC; virtual;                                { 18 }
    function GetHandle(var rci: TRenderContextInfo): Cardinal; virtual; { 19  0x4C9928 }
    procedure dep_004CA590; virtual;                                { 20 }
    procedure dep_004CA690; virtual;                                { 21 }
    procedure dep_004CA6AC; virtual;                                { 22 }
    procedure dep_004CA740; virtual;                                { 23 }
    procedure dep_004CA884; virtual;                                { 24 }
    function RayCastIntersect(const rayStart, rayVector: TVector; intersectPoint: PVector = nil;
      intersectNormal: PVector = nil): Boolean; virtual;            { 25  0x4CA8F4 }
    procedure dep_004CA980; virtual;                                { 26 }
    procedure dep_004C9EE4; virtual;                                { 27 }
    procedure dep_004C9F04; virtual;                                { 28 }
    procedure dep_004C9E8C; virtual;                                { 29 }
    procedure dep_004C9A64; virtual;                                { 30 }
    procedure dep_004CBBA0; virtual;                                { 31 }
    procedure Remove(aChild: TOSWBaseSceneObject; keepChildren: Boolean); virtual; { 32  0x4CBC20 }
    procedure dep_004CB90C; virtual;                                { 33 }
    procedure dep_004C99F0; virtual;                                { 34 }
    procedure dep_004C99F4; virtual;                                { 35 }
    procedure BuildList(var rci: TRenderContextInfo); virtual;      { 36  0x4C9A0C }
    procedure dep_004CBD30; virtual;                                { 37 }
    procedure dep_004CBF58; virtual;                                { 38 }
    procedure dep_004CBFB4; virtual;                                { 39 }
    procedure StructureChanged; virtual;                            { 40  0x4CB85C }
    procedure dep_004CB948; virtual;                                { 41 }
    procedure TransformationChanged; virtual;                       { 42  0x4CB8DC }
    procedure dep_004CC514; virtual;                                { 43 }
  end;

  TOSWCustomSceneObject = class(TOSWBaseSceneObject)
  private
    FMaterial: TOSWMaterial;                        { A0 }
    FHint: string;                                  { A4 }
  end;

  TOSWImmaterialSceneObject = class(TOSWCustomSceneObject)
  end;

  TOSWSceneObject = class(TOSWImmaterialSceneObject)
  end;

  TOSWTextHorzAdjust = (thaLeft, thaCenter, thaRight);
  TOSWTextVertAdjust = (tvaTop, tvaCenter, tvaBottom, tvaBaseline);

  TOSWTextAdjust = class(TPersistent)
  private
    FHorz: TOSWTextHorzAdjust;              { 04 }
    FVert: TOSWTextVertAdjust;              { 05 }
    FOnChange: TNotifyEvent;                { 08 }
  end;

  { OSWSpaceText.TFontEntry (record TypeInfo 'TFontEntry', size $30, 2 managed fields: Name, glyphMetrics);
    GLScene GLSpaceText TFontEntry with the OSW additions Height (+10, compared with the font height by the
    lookup 0x5405F4) and Glyphs (+28, TPersistentObjectList of glyph display lists); allocated by New in
    0x5406D8 }
  TGlyphMetricsArray = array of TGlyphMetricsFloat;
  PFontEntry = ^TFontEntry;
  TFontEntry = record
    Name: string;                           { 00 }
    FVirtualHandle: TOSWVirtualHandle;      { 04 }
    Styles: TFontStyles;                    { 08 }
    Extrusion: Single;                      { 0C }
    Height: Single;                         { 10 }
    RefCount: Integer;                      { 14 }
    allowedDeviation: Single;               { 18 }
    firstChar, lastChar: Integer;           { 1C, 20 }
    glyphMetrics: TGlyphMetricsArray;       { 24 }
    Glyphs: TPersistentObjectList;          { 28 }
    FClients: TList;                        { 2C }
  end;

  { glyph display list object (items of TFontEntry.Glyphs) }
  TOSWGlyphList = class(TObject)
  private
    FFont: TObject;                         { 04 }
    FHandle: Integer;                       { 08 }
  end;

  TOSWSpaceTextCharRange = (stcrDefault, stcrAlphaNum, stcrNumbers, stcrWide);

  TOSWSpaceText = class(TOSWSceneObject)
  private
    FFont: TFont;                           { A8 }
    FText: string;                          { AC }
    FWideText: WideString;                  { B0 }
    FExtrusion: Single;                     { B4 }
    FAllowedDeviation: Single;              { B8 }
    FCharacterRange: TOSWSpaceTextCharRange; { BC }
    FFirstChar: Integer;                    { C0 }
    FLastChar: Integer;                     { C4 }
    FAdjust: TOSWTextAdjust;                { C8 }
    FAspectRatio: Single;                   { CC }
    FRollAngle: Single;                     { D0 }
    FTextHeight: Single;                    { D4 }
    FModulateColor: TColorVector;           { D8 }
    FScreenAligned: Boolean;                { E8 }
    FFontChanged: Boolean;                  { E9 }
    FGlyphFont: PFontEntry;                 { EC }
    FCharSpacing: Single;                   { F0 }
    FLineSpacing: Single;                   { F4 }
    FOffsetY: Single;                       { F8 }
    FOffsetX: Single;                       { FC }
    function dep_0053F6B0: Integer;                  { text length }
    function dep_0053F6D4: Boolean;                  { wide text }
    function dep_0053F688(I: Integer): Single;
    function dep_0053F69C(I: Integer): Single;
    procedure dep_005400D4(var First, Last: Integer); { character range }
  public
    procedure BuildList(var rci: TRenderContextInfo); override;
  end;

  TFontManager = class(TObject)
  public
    procedure dep_00540DF0(Entry: PFontEntry; const Text: WideString);
  end;

var
  dep_008FC308: Pointer;

function dep_0053EC18: TFontManager;
function dep_004A4910(P: Pointer; const M: TMatrix): TAffineVector;
procedure dep_004AFDCC; stdcall;   { glPushMatrix }
procedure dep_004AFDBC; stdcall;   { glPopMatrix }
procedure dep_004AFDEC(X, Y, Z: Single); stdcall;     { glScalef }
procedure dep_004AFDE4(A, X, Y, Z: Single); stdcall;  { glRotatef }
procedure dep_004AFCA4(P: Pointer); stdcall;          { glColor4fv }
procedure dep_004AFE74(X, Y, Z: Single); stdcall;     { glTranslatef }
procedure dep_004AFBBC(N: Integer; P: Pointer); stdcall; { glGetFloatv }
procedure dep_004AFDD4(X, Y: Single); stdcall;        { glRasterPos2f }
procedure dep_004AFC74(W, H: Integer; X0, Y0, XM, YM: Single; B: Pointer); stdcall; { glBitmap }
procedure dep_004AFC7C(L: Integer); stdcall;          { glCallList }

implementation

function dep_0053EC18: TFontManager; begin Result := nil; end;
function dep_004A4910(P: Pointer; const M: TMatrix): TAffineVector; begin end;
procedure dep_004AFDCC; stdcall; begin end;
procedure dep_004AFDBC; stdcall; begin end;
procedure dep_004AFDEC(X, Y, Z: Single); stdcall; begin end;
procedure dep_004AFDE4(A, X, Y, Z: Single); stdcall; begin end;
procedure dep_004AFCA4(P: Pointer); stdcall; begin end;
procedure dep_004AFE74(X, Y, Z: Single); stdcall; begin end;
procedure dep_004AFBBC(N: Integer; P: Pointer); stdcall; begin end;
procedure dep_004AFDD4(X, Y: Single); stdcall; begin end;
procedure dep_004AFC74(W, H: Integer; X0, Y0, XM, YM: Single; B: Pointer); stdcall; begin end;
procedure dep_004AFC7C(L: Integer); stdcall; begin end;
procedure TOSWStateCache.dep_0088F0F0(aState: Byte); begin end;
procedure TOSWStateCache.dep_0088FB78(aSourceFactor, aDestFactor: Byte); begin end;
procedure TOSWStateCache.dep_0088FC8C(aFace, aMode: Integer); begin end;
procedure TOSWMaterial.dep_004EF810(var rci: TRenderContextInfo); begin end;
procedure TOSWMaterial.dep_004EFAFC(var rci: TRenderContextInfo); begin end;
function TPersistentObjectList.dep_0089DF30(Index: Integer): TObject; begin Result := nil; end;
procedure TFontManager.dep_00540DF0(Entry: PFontEntry; const Text: WideString); begin end;
procedure TOSWCadenceAbleComponent.DoProgress(const progressTime: TProgressTimes); begin end;
procedure TOSWUpdateAbleComponent.NotifyChange(Sender: TObject); begin end;
procedure TOSWBaseSceneObject.SetVisible(aValue: Boolean); begin end;
procedure TOSWBaseSceneObject.dep_004CC3B0; begin end;
procedure TOSWBaseSceneObject.dep_004C99A8; begin end;
procedure TOSWBaseSceneObject.dep_004CAB0C; begin end;
procedure TOSWBaseSceneObject.dep_004C99EC; begin end;
function TOSWBaseSceneObject.GetHandle(var rci: TRenderContextInfo): Cardinal; begin Result := 0; end;
procedure TOSWBaseSceneObject.dep_004CA590; begin end;
procedure TOSWBaseSceneObject.dep_004CA690; begin end;
procedure TOSWBaseSceneObject.dep_004CA6AC; begin end;
procedure TOSWBaseSceneObject.dep_004CA740; begin end;
procedure TOSWBaseSceneObject.dep_004CA884; begin end;
procedure TOSWBaseSceneObject.dep_004CA980; begin end;
procedure TOSWBaseSceneObject.dep_004C9EE4; begin end;
procedure TOSWBaseSceneObject.dep_004C9F04; begin end;
procedure TOSWBaseSceneObject.dep_004C9E8C; begin end;
procedure TOSWBaseSceneObject.dep_004C9A64; begin end;
procedure TOSWBaseSceneObject.dep_004CBBA0; begin end;
procedure TOSWBaseSceneObject.Remove(aChild: TOSWBaseSceneObject; keepChildren: Boolean); begin end;
procedure TOSWBaseSceneObject.dep_004CB90C; begin end;
procedure TOSWBaseSceneObject.dep_004C99F0; begin end;
procedure TOSWBaseSceneObject.dep_004C99F4; begin end;
procedure TOSWBaseSceneObject.BuildList(var rci: TRenderContextInfo); begin end;
procedure TOSWBaseSceneObject.dep_004CBD30; begin end;
procedure TOSWBaseSceneObject.dep_004CBF58; begin end;
procedure TOSWBaseSceneObject.dep_004CBFB4; begin end;
procedure TOSWBaseSceneObject.StructureChanged; begin end;
procedure TOSWBaseSceneObject.dep_004CB948; begin end;
procedure TOSWBaseSceneObject.TransformationChanged; begin end;
procedure TOSWBaseSceneObject.dep_004CC514; begin end;
function TOSWBaseSceneObject.RayCastIntersect(const rayStart, rayVector: TVector; intersectPoint: PVector;
  intersectNormal: PVector): Boolean; begin Result := False; end;
function TOSWSpaceText.dep_0053F6B0: Integer; begin Result := 0; end;
function TOSWSpaceText.dep_0053F6D4: Boolean; begin Result := False; end;
function TOSWSpaceText.dep_0053F688(I: Integer): Single; begin Result := 0; end;
function TOSWSpaceText.dep_0053F69C(I: Integer): Single; begin Result := 0; end;
procedure TOSWSpaceText.dep_005400D4(var First, Last: Integer); begin end;

procedure TOSWSpaceText.BuildList(var rci: TRenderContextInfo);
var
  FirstChar, LastChar: Integer;

  { width of the text line that starts at StartIndex }
  function TextLineWidth(Text: string; StartIndex: Integer): Single;
  var
    I: Integer;
    Metrics: TGlyphMetricsFloat;
  begin
    Result := 0;
    for I := StartIndex to Length(Text) do
    begin
      if Text[I] = #13 then
        Break;
      Metrics := FGlyphFont^.glyphMetrics[Ord(Text[I]) - FirstChar];
      Result := Result + Metrics.gmfCellIncX;
    end;
  end;

  { width of the wide-text line that starts at StartIndex }
  function WideTextLineWidth(Text: WideString; StartIndex: Integer): Single;
  var
    I: Integer;
    Metrics: TGlyphMetricsFloat;
  begin
    Result := 0;
    for I := StartIndex to Length(Text) do
    begin
      if Text[I] = #13 then
        Break;
      Metrics := FGlyphFont^.glyphMetrics[Ord(Text[I]) - FirstChar];
      Result := Result + Metrics.gmfCellIncX;
    end;
  end;

var
  LineWidth, RasterY, CharScale, LineHeight: Single;
  M: TMatrix;
  V: TAffineVector;
  I, C: Integer;
begin
  if dep_0053F6B0 <= 0 then Exit;
  LineHeight := FTextHeight + FLineSpacing;
  dep_004AFDCC;
  dep_005400D4(FirstChar, LastChar);
  if FAspectRatio <> 0 then dep_004AFDEC(FAspectRatio, 1, 1);
  if FRollAngle <> 0 then dep_004AFDE4(FRollAngle, 0, 0, 1);
  if (FTextHeight <> 0) and not FScreenAligned then
  begin
    CharScale := FTextHeight * 96 / 72;
    dep_004AFDEC(CharScale, CharScale, 1);
  end;
  FMaterial.dep_004EF810(rci);
  rci.GLStates.dep_0088F0F0(2);
  rci.GLStates.dep_0088F0F0(0);
  rci.GLStates.dep_0088FB78(6, 7);
  rci.GLStates.dep_0088FC8C($408, $1602);
  dep_004AFCA4(@FModulateColor);
  dep_004AFE74(FOffsetX, FOffsetY, 0);
  if FAdjust.FVert <> tvaTop then
  begin
    if dep_0053F6D4 then RasterY := dep_0053F688(0) else RasterY := dep_0053F69C(0);
    case FAdjust.FVert of
      tvaTop: dep_004AFE74(0, -FTextHeight, 0);
      tvaBottom: dep_004AFE74(0, -FTextHeight + RasterY, 0);
      tvaCenter: dep_004AFE74(0, -FTextHeight + RasterY * 0.5, 0);
    end;
  end
  else
    dep_004AFE74(0, -FTextHeight, 0);
  dep_004AFDCC;
  if dep_0053F6D4 then
  begin
    if FAdjust.FHorz <> thaLeft then
    begin
      LineWidth := WideTextLineWidth(FWideText, 1);
      case FAdjust.FHorz of
        thaCenter: dep_004AFE74(-LineWidth * 0.5, 0, 0);
        thaRight: dep_004AFE74(-LineWidth, 0, 0);
      end;
    end;
    if FScreenAligned then
    begin
      dep_004AFBBC($BA6, @M);
      V := dep_004A4910(dep_008FC308, M);
      if V[0] < 0 then
      begin
        dep_004AFDD4(-(V[0] - 1), 0);
        dep_004AFC74(0, 0, 0, 0, V[0] + 1, 0, nil);
      end
      else
        dep_004AFDD4(0, 0);
    end;
    for I := 1 to Length(FWideText) do
    begin
      C := Ord(FWideText[I]);
      if C = 13 then
      begin
        dep_004AFDBC;
        dep_004AFE74(0, -LineHeight, 0);
        dep_004AFDCC;
        if FAdjust.FHorz <> thaLeft then
        begin
          LineWidth := WideTextLineWidth(FWideText, I + 1);
          case FAdjust.FHorz of
            thaCenter: dep_004AFE74(-LineWidth * 0.5, 0, 0);
            thaRight: dep_004AFE74(-LineWidth, 0, 0);
          end;
        end;
        if FScreenAligned then
        begin
          dep_004AFBBC($BA6, @M);
          V := dep_004A4910(dep_008FC308, M);
          if V[0] < 0 then
          begin
            dep_004AFDD4(-(V[0] - 1), 0);
            dep_004AFC74(0, 0, 0, 0, V[0] + 1, 0, nil);
          end
          else
            dep_004AFDD4(0, 0);
        end;
      end
      else if C <> 10 then
      begin
        if (FGlyphFont^.Glyphs.dep_0089DF30(C - FirstChar) = nil) or
           (TOSWGlyphList(FGlyphFont^.Glyphs.dep_0089DF30(C - FirstChar)).FHandle = 0) then
          dep_0053EC18.dep_00540DF0(FGlyphFont, FWideText);
        if FCharSpacing <> 0 then dep_004AFC74(0, 0, 0, 0, FCharSpacing, 0, nil);
        dep_004AFC7C(TOSWGlyphList(FGlyphFont^.Glyphs.dep_0089DF30(C - FirstChar)).FHandle);
      end;
    end;
  end
  else
  begin
    if FAdjust.FHorz <> thaLeft then
    begin
      LineWidth := TextLineWidth(FText, 1);
      case FAdjust.FHorz of
        thaCenter: dep_004AFE74(-LineWidth * 0.5, 0, 0);
        thaRight: dep_004AFE74(-LineWidth, 0, 0);
      end;
    end;
    if FScreenAligned then
    begin
      dep_004AFBBC($BA6, @M);
      V := dep_004A4910(dep_008FC308, M);
      if V[0] < 0 then
      begin
        dep_004AFDD4(-(V[0] - 1), 0);
        dep_004AFC74(0, 0, 0, 0, V[0] + 1, 0, nil);
      end
      else
        dep_004AFDD4(0, 0);
    end;
    for I := 1 to Length(FText) do
    begin
      C := Ord(FText[I]);
      if C = 13 then
      begin
        dep_004AFDBC;
        dep_004AFE74(0, -LineHeight, 0);
        dep_004AFDCC;
        if FAdjust.FHorz <> thaLeft then
        begin
          LineWidth := TextLineWidth(FText, I + 1);
          case FAdjust.FHorz of
            thaCenter: dep_004AFE74(-LineWidth * 0.5, 0, 0);
            thaRight: dep_004AFE74(-LineWidth, 0, 0);
          end;
        end;
        if FScreenAligned then
        begin
          dep_004AFBBC($BA6, @M);
          V := dep_004A4910(dep_008FC308, M);
          if V[0] < 0 then
          begin
            dep_004AFDD4(-(V[0] - 1), 0);
            dep_004AFC74(0, 0, 0, 0, V[0] + 1, 0, nil);
          end
          else
            dep_004AFDD4(0, 0);
        end;
      end
      else if C <> 10 then
      begin
        if (FGlyphFont^.Glyphs.dep_0089DF30(C - FirstChar) = nil) or
           (TOSWGlyphList(FGlyphFont^.Glyphs.dep_0089DF30(C - FirstChar)).FHandle = 0) then
          dep_0053EC18.dep_00540DF0(FGlyphFont, FText);
        if FCharSpacing <> 0 then dep_004AFC74(0, 0, 0, 0, FCharSpacing, 0, nil);
        dep_004AFC7C(TOSWGlyphList(FGlyphFont^.Glyphs.dep_0089DF30(C - FirstChar)).FHandle);
      end;
    end;
  end;
  dep_004AFDBC;
  FMaterial.dep_004EFAFC(rci);
  dep_004AFDBC;
end;

end.
