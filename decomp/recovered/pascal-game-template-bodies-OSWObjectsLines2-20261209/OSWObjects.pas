unit OSWObjects;

{ Source revision of GB00877F38_P11 (game-template-bodies-236-20261123): TOSWLines.BuildList (0x877F38), the routine
  that renders a lines object, in the real unit OSWObjects (RTTI unit name; the OSW fork of GLScene's GLObjects) with
  the unit's classes in their native order and the lines classes' real field types.

  Classes, in the order of their VMTs: TOSWDummyCube (game 0x8739A4, parent TOSWCameraInvariantObject), TOSWPlane
  (C3 editor C:/cos-vanilla/editor.exe 0x9F34C8), TOSWSprite (0x873BD4), TOSWLinesNode (0x87447C), TOSWLinesNodes
  (0x874544), TOSWLineBase (0x8745F8), TOSWNodedLines (0x8747E4), TOSWLines (0x874A14), TOSWCube (editor 0x9F4798),
  TOSWQuadricObject (0x874BF4), TOSWSphere (0x874DF8); the game links 9 of them, the C3 editor 11 (also TOSWPlane and
  TOSWCube; the GOG 5965 editor the same). Five more classes of the unit are linked by neither and are declared from
  the sibling builds of the same unit (owner decisions Q-ANONE-1 / Q-ANONL-2: unlinked classes kept for the
  numbering), with their VMTs in the Real Warfare editor (C:/games/Real Warfare/editor.exe; the XIII Century editor
  lists the same classes in the same order): TOSWPointParameters 0x542D04 and TOSWPoints 0x542E68 (between TOSWSprite
  and TOSWLinesNode), TOSWMirror 0x543F6C, TOSWTeapot 0x544188 and TOSWDodecahedron 0x5442B0 (after TOSWSphere).
  Every class except the ones below is a member-less type stub with its native parent (owner decision Q-META6-1 A).

  Layouts:
  * TOSWPlane (C3 editor, InstanceSize $D4, InitTable 0x9F3578 with the one managed field +CC): the published
    properties' field readers XOffset +A8, YOffset +AC, XScope +B0, YScope +B4, Width +B8, Height +BC (Single),
    XTiles +C0, YTiles +C4 (Cardinal), Style +C8 (TPlaneStyles, TypeInfo 0x9F3420 names OSWObjects), NoZWrite +D0
    (Boolean); +CC the mesh, the anonymous two-level dynamic array `.3` (element 56 bytes, no managed element) /
    `.4` (TypeInfo 0x9F3438/0x9F345C names OSWObjects) that the plane's build routine (editor 0x9F59C0) sizes with
    XTiles+1 / YTiles+1 (DynArraySetLength, dimension 2) and fills. Names of GLScene's TGLPlane; NoZWrite is the
    fork's own published property.
  * TVertexRec, the mesh element (56 bytes): +00 the position (TAffineVector: the build routine stores the three
    dwords of AffineVectorMake 0x4B3278 and the vertex routine 0x9F59A8 passes its address to glVertex3fv) and +30 the
    texture coordinates (TTexPoint: two dwords of TexPointMake 0x4B3250, passed to the texture-coordinate entry point);
    +0C..+2F has no access in any build (C3 editor, GOG 5965 editor; the game and the Steam builds do not link the
    plane): FUnknown0C..FUnknown2C, no access in any build; type not evidenced; owner decision 2026-12-07 (rule for
    never-accessed spans, applied to the element record). Names: GLScene's later TGLPlane mesh record (Position,
    TexCoord); the record's name does not reach the image.
  * TOSWLinesNode: FColor +1C (TOSWColor; class-metadata-witness OSWObjects, published Color).
  * TOSWLineBase (InstanceSize $DC): the published fields LineColor +A8 (TOSWColor), LinePattern +AC (Word),
    LineWidth +B0 (Single), AntiAliased +B4 (Boolean), then the GL state that SetupLineStyle (0x877478) saves and
    RestoreLineStyle (0x877624) restores, typed by those two routines: +B8 the state cache's line width (Single,
    pushed to its line-width setter 0x88FBC0), +BC its stipple factor (dword, setter 0x88FBE8), +C0 its stipple pattern
    (Word, setter 0x88FC08), +C4 the current colour (TVector: glGetFloatv(GL_CURRENT_COLOR) and glColor4fv on its
    address), +D4/+D5 the blend source and destination (bytes, SetBlendFunc 0x88FB78), +D6..+D9 the lighting, line
    smooth, line stipple and blend states (Booleans: setne from the state set, set back by 0x88F0E0). Names
    descriptive (they do not reach the image).
  * TOSWNodedLines (InstanceSize $100; own fields from +E0, the start of the block aligned to 8 as the ancestors'
    method pointers require): the published fields Nodes +E0 (TOSWLinesNodes), NodesAspect +E4 (TLineNodesAspect),
    NodeColor +E8 (TOSWColor), NodeSize +EC (Single), and +F0 GLScene's FOldNodeColor (TVector: the constructor
    0x8779C0 copies the default colour into it with four movsd, the node-colour change handler 0x877AE0 compares and
    sets it with VectorEquals/SetVector).
  * TOSWLines (InstanceSize $114): the published fields Division +100, SplineMode +104, Options +105, and
    GLScene's FNURBSOrder +108, FNURBSTolerance +10C (the constructor 0x877DB0 writes 0 and 50.0) and FNURBSKnots +110
    (the constructor creates OSWVectorLists' TSingleList through its class cell 0x4A8E2C; BuildList reads its Count
    and List).
  The enumerations TLineNodesAspect (0x874360), TLineSplineMode (0x8743BC), TLinesOption (0x874960) and the set
  TLinesOptions (0x8749B4) are the game's TypeInfo records, all naming OSWObjects; TPlaneStyle/TPlaneStyles the C3
  editor's (0x9F33DC/0x9F3420). The render context and the state cache are borrowed views of other units (companion
  GB00877F38, round 236's); the GL and vector routines are the boundaries of companion GC00877F38.

  Anonymous TypeInfo (DCC32 numbering: one number per class declaration and per anonymous type of a field, in
  declaration order, one for the implementation section, then the routine locals in source order): TOSWDummyCube `.1`,
  TOSWPlane `.2`, its mesh `.3`/`.4`, the other 14 classes `.5`-`.18`, the implementation section `.19`, the
  unexplained ordinal `.20` (the Gap local of BuildList) and BuildList's locals nodeBuffer `.21` (array of
  TAffineVector, element 12) and colorBuffer `.22` (array of TVector, element 16), unit OSWObjects: the native records
  0x877EF4/0x877F18 (names '.12'/'.22', DCC32 writes the digits reversed). The C3 editor numbers them the same
  (0x9F3438/0x9F345C for `.3`/`.4`); the Real Warfare and XIII Century units, without the mesh field and with one
  local, number BuildList's local `.19`: the same one unexplained entity in every build. GOG 5965 and the oldest
  Steam depot 333422 have the same class lists and records (.local/wave13/ANON14 evidence notes).

  BuildList is GLScene's TGLLines.BuildList of the later GLScene versions (node and colour buffers for the Bezier
  spline and the NURBS curve, the node colours, the colour-logic XOR option) on the fork's fields; the fork saves and
  restores the colour-logic state and the logic operation around it and draws the nodes with blending. }

interface

uses
  Classes, OSWVectorTypes, OSWMisc, OSWScene, OSWTexture, OSWVectorLists, OSWSpline, GB00877F38, GC00877F38;

type
  TOSWDummyCube = class(TOSWCameraInvariantObject)
  end;

  TPlaneStyle = (psSingleQuad, psTileTexture);
  TPlaneStyles = set of TPlaneStyle;

  TVertexRec = record
    Position: TAffineVector;
    { +0C..+2F: no access in any build; type not evidenced; owner decision 2026-12-07 }
    FUnknown0C: Integer;
    FUnknown10: Integer;
    FUnknown14: Integer;
    FUnknown18: Integer;
    FUnknown1C: Integer;
    FUnknown20: Integer;
    FUnknown24: Integer;
    FUnknown28: Integer;
    FUnknown2C: Integer;
    TexCoord: TTexPoint;
  end;

  TOSWPlane = class(TOSWCustomSceneObject)
  private
    FXOffset, FYOffset: Single;
    FXScope, FYScope: Single;
    FWidth, FHeight: Single;
    FXTiles, FYTiles: Cardinal;
    FStyle: TPlaneStyles;
    FMesh: array of array of TVertexRec;
    FNoZWrite: Boolean;
  end;

  TOSWSprite = class(TOSWCustomSceneObject)
  end;

  TOSWPointParameters = class(TOSWUpdateAbleObject)
  end;

  TOSWPoints = class(TOSWImmaterialSceneObject)
  end;

  TOSWLinesNode = class(TOSWNode)
  private
    FColor: TOSWColor;
  end;

  TOSWLinesNodes = class(TOSWNodes)
  end;

  TOSWLineBase = class(TOSWImmaterialSceneObject)
  private
    FLineColor: TOSWColor;
    FLinePattern: Word;
    FLineWidth: Single;
    FAntiAliased: Boolean;
    FSavedLineWidth: Single;
    FSavedStippleFactor: Integer;
    FSavedStipplePattern: Word;
    FSavedColor: TVector;
    FSavedBlendSource: Byte;
    FSavedBlendDest: Byte;
    FSavedLighting: Boolean;
    FSavedLineSmooth: Boolean;
    FSavedLineStipple: Boolean;
    FSavedBlend: Boolean;
    { ANON20 (source revision v2, wave 14): the writers and stored functions of the published properties below,
      boundaries of the installed bodies (dep_<VA>, as the class witness routes declare them). }
    procedure dep_00877384(Value: TOSWColor);       { the LineColor writer }
    procedure dep_008773A4(Value: Word);            { the LinePattern writer }
    procedure dep_008773C0(Value: Single);          { the LineWidth writer }
    function dep_008773EC: Boolean;                 { the LineWidth stored function }
    procedure dep_00877408(Value: Boolean);         { the AntiAliased writer }
  public
    procedure dep_00877478(var rci: TRenderContextInfo);    { SetupLineStyle }
    procedure dep_00877624(var rci: TRenderContextInfo);    { RestoreLineStyle }
  published
    property AntiAliased: Boolean read FAntiAliased write dep_00877408 default False;
    property LineColor: TOSWColor read FLineColor write dep_00877384;
    property LinePattern: Word read FLinePattern write dep_008773A4 default $FFFF;
    property LineWidth: Single read FLineWidth write dep_008773C0 stored dep_008773EC;
    property Visible;
  end;

  TLineNodesAspect = (lnaInvisible, lnaAxes, lnaCube, lnaDodecahedron);

  TOSWNodedLines = class(TOSWLineBase)
  private
    FNodes: TOSWLinesNodes;
    FNodesAspect: TLineNodesAspect;
    FNodeColor: TOSWColor;
    FNodeSize: Single;
    FOldNodeColor: TVector;
    { ANON20 (source revision v2, wave 14): the writers and stored functions of the published properties below,
      boundaries of the installed bodies (dep_<VA>, as the class witness routes declare them). }
    procedure dep_00877AA8(Value: TLineNodesAspect);{ the NodesAspect writer }
    procedure dep_00877AC0(Value: TOSWColor);       { the NodeColor writer }
    procedure dep_00877B54(Value: TOSWLinesNodes);  { the Nodes writer }
    procedure dep_00877B70(Value: Single);          { the NodeSize writer }
    function dep_00877BAC: Boolean;                 { the NodeSize stored function }
  public
    procedure dep_00877C28(var rci: TRenderContextInfo; X, Y, Z: Single; Color: TOSWColor);  { DrawNode }
  published
    property Nodes: TOSWLinesNodes read FNodes write dep_00877B54;
    property NodeColor: TOSWColor read FNodeColor write dep_00877AC0;
    property NodesAspect: TLineNodesAspect read FNodesAspect write dep_00877AA8 default lnaAxes;
    property NodeSize: Single read FNodeSize write dep_00877B70 stored dep_00877BAC;
  end;

  TLineSplineMode = (lsmLines, lsmCubicSpline, lsmBezierSpline, lsmNURBSCurve, lsmSegments, lsmLoop);
  TLinesOption = (loUseNodeColorForLines, loColorLogicXor);
  TLinesOptions = set of TLinesOption;

  TOSWLines = class(TOSWNodedLines)
  private
    FDivision: Integer;
    FSplineMode: TLineSplineMode;
    FOptions: TLinesOptions;
    FNURBSOrder: Integer;
    FNURBSTolerance: Single;
    FNURBSKnots: TSingleList;
    { ANON20 (source revision v2, wave 14): the writers and stored functions of the published properties below,
      boundaries of the installed bodies (dep_<VA>, as the class witness routes declare them). }
    procedure dep_00877E4C(Value: Integer);         { the Division writer }
    procedure dep_00877E74(Value: TLinesOptions);   { the Options writer }
    procedure dep_00877E8C(Value: TLineSplineMode); { the SplineMode writer }
  public
    { the override of TOSWBaseSceneObject's virtual slot 36 (VMT +$90) in the native class; declared static here,
      as in round 236, because the companion's slot is a placeholder without the render context parameter }
    procedure BuildList(var rci: TRenderContextInfo);
  published
    property Division: Integer read FDivision write dep_00877E4C default 10;
    property SplineMode: TLineSplineMode read FSplineMode write dep_00877E8C default lsmLines;
    property Options: TLinesOptions read FOptions write dep_00877E74;
  end;

  TOSWCube = class(TOSWCustomSceneObject)
  end;

  TOSWQuadricObject = class(TOSWCustomSceneObject)
  end;

  TOSWSphere = class(TOSWQuadricObject)
  end;

  TOSWMirror = class(TOSWCustomSceneObject)
  end;

  TOSWTeapot = class(TOSWCustomSceneObject)
  end;

  TOSWDodecahedron = class(TOSWCustomSceneObject)
  end;

implementation

procedure TOSWLineBase.dep_00877384(Value: TOSWColor); begin end;
procedure TOSWLineBase.dep_008773A4(Value: Word); begin end;
procedure TOSWLineBase.dep_008773C0(Value: Single); begin end;
function TOSWLineBase.dep_008773EC: Boolean; begin Result := False; end;
procedure TOSWLineBase.dep_00877408(Value: Boolean); begin end;
procedure TOSWNodedLines.dep_00877AA8(Value: TLineNodesAspect); begin end;
procedure TOSWNodedLines.dep_00877AC0(Value: TOSWColor); begin end;
procedure TOSWNodedLines.dep_00877B54(Value: TOSWLinesNodes); begin end;
procedure TOSWNodedLines.dep_00877B70(Value: Single); begin end;
function TOSWNodedLines.dep_00877BAC: Boolean; begin Result := False; end;
procedure TOSWLines.dep_00877E4C(Value: Integer); begin end;
procedure TOSWLines.dep_00877E74(Value: TLinesOptions); begin end;
procedure TOSWLines.dep_00877E8C(Value: TLineSplineMode); begin end;

const
  GL_LINES = 1;
  GL_LINE_LOOP = 2;
  GL_LINE_STRIP = 3;
  GL_MAP1_COLOR_4 = $0D90;
  GL_MAP1_VERTEX_3 = $0D97;
  GL_EVAL_BIT = $00010000;
  GLU_FILL = 100012;
  GLU_SAMPLING_TOLERANCE = 100203;
  GLU_DISPLAY_MODE = 100204;

procedure TOSWLineBase.dep_00877478(var rci: TRenderContextInfo); begin end;
procedure TOSWLineBase.dep_00877624(var rci: TRenderContextInfo); begin end;
procedure TOSWNodedLines.dep_00877C28(var rci: TRenderContextInfo; X, Y, Z: Single; Color: TOSWColor); begin end;

procedure TOSWLines.BuildList(var rci: TRenderContextInfo);
var
  Gap: record end;   // the unexplained anonymous ordinal .20; no build shows a trace (owner decision 2026-12-07)
  i, n: Integer;
  a, b, c: Single;
  f: Single;
  spline: TCubicSpline;
  nodeBuffer: array of TAffineVector;
  colorBuffer: array of TVector;
  nurbsRenderer: PGLUNurbs;
  oldBlend: Boolean;
  oldColorLogicOp: Boolean;
  oldLogicOp: Byte;
  oldBlendSource: Byte;
  oldBlendDest: Byte;
  vertexColor: TVector;
begin
  if FNodes.Count > 1 then
  begin
    dep_00877478(rci);
    oldColorLogicOp := 12 in rci.GLStates.FStates;
    oldLogicOp := rci.GLStates.FDepthFunc;
    if loColorLogicXor in FOptions then
    begin
      rci.GLStates.dep_0088EF90(12);
      rci.GLStates.dep_0088FD14(6);
    end;
    if (FSplineMode = lsmBezierSpline) or (FSplineMode = lsmNURBSCurve) then
    begin
      SetLength(nodeBuffer, FNodes.Count);
      SetLength(colorBuffer, FNodes.Count);
      for i := 0 to FNodes.Count - 1 do
        with TOSWLinesNode(FNodes[i]) do
        begin
          nodeBuffer[i] := dep_00890E88;
          colorBuffer[i] := FColor.Color;
        end;
    end;
    if FSplineMode = lsmBezierSpline then
    begin
      rci.GLStates.dep_0088EF80(GL_EVAL_BIT);
      dep_004AFB8C(GL_MAP1_VERTEX_3);
      dep_004AFB8C(GL_MAP1_COLOR_4);
      dep_004AFD5C(GL_MAP1_VERTEX_3, 0, 1, 3, FNodes.Count, @nodeBuffer[0]);
      dep_004AFD5C(GL_MAP1_COLOR_4, 0, 1, 4, FNodes.Count, @colorBuffer[0]);
    end;
    if (FSplineMode = lsmNURBSCurve) and (FDivision >= 2) then
    begin
      if (FNURBSOrder > 0) and (FNURBSKnots.Count > 0) then
      begin
        nurbsRenderer := dep_004AFF0C;
        try
          dep_004AFF34(nurbsRenderer, GLU_SAMPLING_TOLERANCE, FNURBSTolerance);
          dep_004AFF34(nurbsRenderer, GLU_DISPLAY_MODE, GLU_FILL);
          dep_004AFF1C(nurbsRenderer);
          dep_004AFF2C(nurbsRenderer, FNURBSKnots.Count, @FNURBSKnots.List[0], 3, @nodeBuffer[0],
            FNURBSOrder, GL_MAP1_VERTEX_3);
          dep_004AFF24(nurbsRenderer);
        finally
          dep_004AFF14(nurbsRenderer);
        end;
      end;
    end
    else
    begin
      if FSplineMode = lsmSegments then
        dep_004AFC6C(GL_LINES)
      else if FSplineMode = lsmLoop then
        dep_004AFC6C(GL_LINE_LOOP)
      else
        dep_004AFC6C(GL_LINE_STRIP);
      if (FDivision < 2) or (FSplineMode in [lsmLines, lsmSegments, lsmLoop]) then
      begin
        if loUseNodeColorForLines in FOptions then
        begin
          for i := 0 to FNodes.Count - 1 do
            with TOSWLinesNode(FNodes[i]) do
            begin
              dep_004AFCA4(FColor.dep_004E9BEC);
              dep_004AFE94(X, Y, Z);
            end;
        end
        else
        begin
          for i := 0 to FNodes.Count - 1 do
            with FNodes[i] do
              dep_004AFE94(X, Y, Z);
        end;
      end
      else if FSplineMode = lsmCubicSpline then
      begin
        spline := FNodes.dep_00891004;
        try
          f := 1 / FDivision;
          for i := 0 to (FNodes.Count - 1) * FDivision do
          begin
            spline.dep_004AFA44(i * f, a, b, c);
            if loUseNodeColorForLines in FOptions then
            begin
              n := i div FDivision;
              if n < FNodes.Count - 1 then
                dep_004A2DF4(TOSWLinesNode(FNodes[n]).FColor.Color,
                  TOSWLinesNode(FNodes[n + 1]).FColor.Color, (i mod FDivision) * f, vertexColor)
              else
                with FNodes do
                  dep_004A229C(vertexColor, TOSWLinesNode(Items[Count - 1]).FColor.Color);
              dep_004AFCA4(@vertexColor);
            end;
            dep_004AFE94(a, b, c);
          end;
        finally
          spline.Free;
        end;
      end
      else if FSplineMode = lsmBezierSpline then
      begin
        f := 1 / FDivision;
        for i := 0 to FDivision do
          dep_004AFCE4(i * f);
      end;
      dep_004AFCD4;
    end;
    rci.GLStates.dep_0088EFE8(12);
    if FSplineMode = lsmBezierSpline then
      rci.GLStates.dep_0088EF88;
    if Length(nodeBuffer) > 0 then
    begin
      SetLength(nodeBuffer, 0);
      SetLength(colorBuffer, 0);
    end;
    rci.GLStates.dep_0088F0E0(12, oldColorLogicOp);
    rci.GLStates.dep_0088FD14(oldLogicOp);
    dep_00877624(rci);
    if FNodesAspect <> lnaInvisible then
    begin
      oldBlend := 2 in rci.GLStates.FStates;
      oldBlendSource := rci.GLStates.FBlendFuncSource;
      oldBlendDest := rci.GLStates.FBlendFuncDest;
      if not rci.IgnoreBlendingRequests then
      begin
        rci.GLStates.dep_0088EF90(2);
        rci.GLStates.dep_0088FB78(6, 7);
      end;
      for i := 0 to FNodes.Count - 1 do
        with TOSWLinesNode(FNodes[i]) do
          dep_00877C28(rci, X, Y, Z, FColor);
      rci.GLStates.dep_0088F0E0(2, oldBlend);
      rci.GLStates.dep_0088FB78(oldBlendSource, oldBlendDest);
    end;
  end;
end;

end.
