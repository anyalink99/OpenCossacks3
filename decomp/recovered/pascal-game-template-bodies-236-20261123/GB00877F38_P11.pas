//sym TOSWLines.BuildList
//bind Classes.TCollection.GetCount 425DDC
//bind System.TObject.Free 404574
unit GB00877F38_P11;
{ OSWObjects: TOSWLines.BuildList draws the line nodes as lines, segments, a loop, a cubic
  spline, a Bezier spline (GL evaluators) or a NURBS curve (GLU), as GLScene's
  TGLLines.BuildList does, saving and restoring the depth and blending states it changes,
  and then draws the nodes with the nodes aspect. }
interface
uses Classes;
type
  TAffineVector = array[0..2] of Single;
  TVector = array[0..3] of Single;
  PGLUNurbs = Pointer;
  TOSWGLStateCache = class(TObject)
  public
    F4: array[$4..$8B] of Byte;
    FStates: set of 0..63;
    F94: array[$94..$130] of Byte;
    FBlendFuncSource: Byte;
    F132: Byte;
    FBlendFuncDest: Byte;
    F134: array[$134..$16B] of Byte;
    FDepthFunc: Byte;
    procedure dep_0088EF80(Mask: Cardinal);                 { PushAttrib }
    procedure dep_0088EF88;                                 { PopAttrib }
    procedure dep_0088EF90(State: Byte);                    { Enable }
    procedure dep_0088EFE8(State: Byte);                    { Disable }
    procedure dep_0088F0E0(State: Byte; Value: Boolean);    { sets a state }
    procedure dep_0088FB78(Source, Dest: Byte);             { SetBlendFunc }
    procedure dep_0088FD14(Value: Byte);                    { SetDepthFunc }
  end;
  TRenderContextInfo = record
    F0: array[$0..$63] of Byte;
    GLStates: TOSWGLStateCache;
    F68: array[$68..$102] of Byte;
    IgnoreBlendingRequests: Boolean;
  end;
  TOSWColor = class(TPersistent)
  public
    F4: array[$4..$17] of Byte;
    FColor: TVector;
    function dep_004E9BEC: Pointer;                         { AsAddress }
  end;
  TOSWNode = class(TCollectionItem)
  public
    FCoords: TVector;
    function dep_00890E88: TAffineVector;                   { AsAffineVector }
  end;
  TOSWLinesNode = class(TOSWNode)
  public
    FColor: TOSWColor;
  end;
  TOSWCubicSpline = class(TObject)
  public
    procedure dep_004AFA44(t: Single; var X, Y, Z: Single);  { SplineXYZ }
  end;
  TOSWNodes = class(TCollection)
  public
    F1C: array[$1C..$1F] of Byte;
    function dep_00890F2C(Index: Integer): TOSWNode;        { GetItems }
    function dep_00891004: TOSWCubicSpline;                 { CreateNewCubicSpline }
    property Items[Index: Integer]: TOSWNode read dep_00890F2C; default;
  end;
  TOSWSingleList = class(TObject)
  public
    F4: array[$4..$7] of Byte;
    FCount: Integer;
    FC: array[$C..$23] of Byte;
    FList: PSingle;
  end;
  TOSWLines = class(TObject)
  public
    F4: array[$4..$DF] of Byte;
    FNodes: TOSWNodes;
    FNodesAspect: Byte;
    FE5: array[$E5..$FF] of Byte;
    FDivision: Integer;
    FSplineMode: Byte;
    FOptions: set of 0..7;
    F106: array[$106..$107] of Byte;
    FNURBSOrder: Integer;
    FNURBSTolerance: Single;
    FNURBSKnots: TOSWSingleList;
    procedure dep_00877478(var rci: TRenderContextInfo);    { SetupLineStyle }
    procedure dep_00877624(var rci: TRenderContextInfo);    { RestoreLineStyle }
    procedure dep_00877C28(var rci: TRenderContextInfo; X, Y, Z: Single; Color: TOSWColor);  { DrawNode }
    procedure BuildList(var rci: TRenderContextInfo);
  end;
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
  lsmLines = 0;
  lsmCubicSpline = 1;
  lsmBezierSpline = 2;
  lsmNURBSCurve = 3;
  lsmSegments = 4;
  lsmLoop = 5;
procedure dep_004AFB8C(cap: Cardinal); stdcall;                                        { glEnable }
procedure dep_004AFC6C(mode: Cardinal); stdcall;                                       { glBegin }
procedure dep_004AFCA4(v: Pointer); stdcall;                                           { glColor4fv }
procedure dep_004AFCD4; stdcall;                                                       { glEnd }
procedure dep_004AFCE4(u: Single); stdcall;                                            { glEvalCoord1f }
procedure dep_004AFD5C(target: Cardinal; u1, u2: Single; stride, order: Integer; points: Pointer); stdcall;  { glMap1f }
procedure dep_004AFE94(x, y, z: Single); stdcall;                                      { glVertex3f }
function dep_004AFF0C: PGLUNurbs; stdcall;                                             { gluNewNurbsRenderer }
procedure dep_004AFF14(nobj: PGLUNurbs); stdcall;                                      { gluDeleteNurbsRenderer }
procedure dep_004AFF1C(nobj: PGLUNurbs); stdcall;                                      { gluBeginCurve }
procedure dep_004AFF24(nobj: PGLUNurbs); stdcall;                                      { gluEndCurve }
procedure dep_004AFF2C(nobj: PGLUNurbs; nknots: Integer; knot: PSingle; stride: Integer;
  ctlarray: Pointer; order: Integer; atype: Cardinal); stdcall;                         { gluNurbsCurve }
procedure dep_004AFF34(nobj: PGLUNurbs; aproperty: Cardinal; value: Single); stdcall;  { gluNurbsProperty }
procedure dep_004A2DF4(const V1, V2: TVector; t: Single; var vr: TVector);             { VectorLerp }
procedure dep_004A229C(var V: TVector; const Src: TVector);                            { SetVector }
implementation
procedure TOSWGLStateCache.dep_0088EF80(Mask: Cardinal); begin end;
procedure TOSWGLStateCache.dep_0088EF88; begin end;
procedure TOSWGLStateCache.dep_0088EF90(State: Byte); begin end;
procedure TOSWGLStateCache.dep_0088EFE8(State: Byte); begin end;
procedure TOSWGLStateCache.dep_0088F0E0(State: Byte; Value: Boolean); begin end;
procedure TOSWGLStateCache.dep_0088FB78(Source, Dest: Byte); begin end;
procedure TOSWGLStateCache.dep_0088FD14(Value: Byte); begin end;
function TOSWColor.dep_004E9BEC: Pointer; begin Result := nil; end;
function TOSWNode.dep_00890E88: TAffineVector; begin end;
procedure TOSWCubicSpline.dep_004AFA44(t: Single; var X, Y, Z: Single); begin end;
function TOSWNodes.dep_00890F2C(Index: Integer): TOSWNode; begin Result := nil; end;
function TOSWNodes.dep_00891004: TOSWCubicSpline; begin Result := nil; end;
procedure TOSWLines.dep_00877478(var rci: TRenderContextInfo); begin end;
procedure TOSWLines.dep_00877624(var rci: TRenderContextInfo); begin end;
procedure TOSWLines.dep_00877C28(var rci: TRenderContextInfo; X, Y, Z: Single; Color: TOSWColor); begin end;
procedure dep_004AFB8C(cap: Cardinal); begin end;
procedure dep_004AFC6C(mode: Cardinal); begin end;
procedure dep_004AFCA4(v: Pointer); begin end;
procedure dep_004AFCD4; begin end;
procedure dep_004AFCE4(u: Single); begin end;
procedure dep_004AFD5C(target: Cardinal; u1, u2: Single; stride, order: Integer; points: Pointer); begin end;
procedure dep_004AFE94(x, y, z: Single); begin end;
function dep_004AFF0C: PGLUNurbs; begin Result := nil; end;
procedure dep_004AFF14(nobj: PGLUNurbs); begin end;
procedure dep_004AFF1C(nobj: PGLUNurbs); begin end;
procedure dep_004AFF24(nobj: PGLUNurbs); begin end;
procedure dep_004AFF2C(nobj: PGLUNurbs; nknots: Integer; knot: PSingle; stride: Integer;
  ctlarray: Pointer; order: Integer; atype: Cardinal); begin end;
procedure dep_004AFF34(nobj: PGLUNurbs; aproperty: Cardinal; value: Single); begin end;
procedure dep_004A2DF4(const V1, V2: TVector; t: Single; var vr: TVector); begin end;
procedure dep_004A229C(var V: TVector; const Src: TVector); begin end;
procedure TOSWLines.BuildList(var rci: TRenderContextInfo);
var
  i, n: Integer;
  a, b, c: Single;
  f: Single;
  spline: TOSWCubicSpline;
  nodeBuffer: array of TAffineVector;
  colorBuffer: array of TVector;
  nurbsRenderer: PGLUNurbs;
  oldBlend: Boolean;
  oldDepthTest: Boolean;
  oldDepthFunc: Byte;
  oldBlendSource: Byte;
  oldBlendDest: Byte;
  vertexColor: TVector;
begin
  if FNodes.Count > 1 then
  begin
    dep_00877478(rci);
    oldDepthTest := 12 in rci.GLStates.FStates;
    oldDepthFunc := rci.GLStates.FDepthFunc;
    if 1 in FOptions then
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
          colorBuffer[i] := FColor.FColor;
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
      if (FNURBSOrder > 0) and (FNURBSKnots.FCount > 0) then
      begin
        nurbsRenderer := dep_004AFF0C;
        try
          dep_004AFF34(nurbsRenderer, GLU_SAMPLING_TOLERANCE, FNURBSTolerance);
          dep_004AFF34(nurbsRenderer, GLU_DISPLAY_MODE, GLU_FILL);
          dep_004AFF1C(nurbsRenderer);
          dep_004AFF2C(nurbsRenderer, FNURBSKnots.FCount, FNURBSKnots.FList, 3, @nodeBuffer[0],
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
        if 0 in FOptions then
        begin
          for i := 0 to FNodes.Count - 1 do
            with TOSWLinesNode(FNodes[i]) do
            begin
              dep_004AFCA4(FColor.dep_004E9BEC);
              dep_004AFE94(FCoords[0], FCoords[1], FCoords[2]);
            end;
        end
        else
        begin
          for i := 0 to FNodes.Count - 1 do
            with FNodes[i] do
              dep_004AFE94(FCoords[0], FCoords[1], FCoords[2]);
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
            if 0 in FOptions then
            begin
              n := i div FDivision;
              if n < FNodes.Count - 1 then
                dep_004A2DF4(TOSWLinesNode(FNodes[n]).FColor.FColor,
                  TOSWLinesNode(FNodes[n + 1]).FColor.FColor, (i mod FDivision) * f, vertexColor)
              else
                with FNodes do
                  dep_004A229C(vertexColor, TOSWLinesNode(Items[Count - 1]).FColor.FColor);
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
    rci.GLStates.dep_0088F0E0(12, oldDepthTest);
    rci.GLStates.dep_0088FD14(oldDepthFunc);
    dep_00877624(rci);
    if FNodesAspect <> 0 then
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
          dep_00877C28(rci, FCoords[0], FCoords[1], FCoords[2], FColor);
      rci.GLStates.dep_0088F0E0(2, oldBlend);
      rci.GLStates.dep_0088FB78(oldBlendSource, oldBlendDest);
    end;
  end;
end;
end.
