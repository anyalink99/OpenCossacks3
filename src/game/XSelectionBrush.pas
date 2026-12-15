unit XSelectionBrush;

interface

uses OSWVectorTypes, Classes, OSWGeometry, OSWScene, OSWState, OSWObjects, OSWSerializer, OSWTexture, XMath;

type
  TXGetLineNodeEvent = procedure(const x, y: Single; var z: Single) of object;

  TXSelectionBrush = class(TOSWBaseSceneObject) // @size $DC
  public
    Outline: TOSWLines; // @offset $A0
    OnGetHeight: TXGetLineNodeEvent; // @offset $A8
    TopLeft: TVector2f; // @offset $B0
    TopRight: TVector2f; // @offset $B8
    BottomLeft: TVector2f; // @offset $C0
    BottomRight: TVector2f; // @offset $C8
    FSelectionUseStep: Boolean; // @offset $D0
    LineStep: Single; // @offset $D4
    DrawInScreenSpace: Boolean; // @offset $D8
    constructor Create(AOwner: TComponent); override; // @addr $51100C @slot $2C
    destructor Destroy; override; // @addr $5110E8
    procedure Assign(Source: TPersistent); override; // @addr $511114 @slot $08
    procedure BuildList(var RCI: TRenderContextInfo); override; // @addr $511358 @slot $90
    procedure DefaultGetLineNode(const X, Y: Single; var Height: Single); // @addr $511554
    function Blended: Boolean; override; // @addr $511110 @slot $48
    procedure DoRenderBrush(var RCI: TRenderContextInfo); // @addr $51111C
    procedure DoRender(var RCI: TRenderContextInfo; RenderSelf, RenderChildren: Boolean); override; // @addr $511174 @slot $98
    procedure SetByMinMax3D(Left, Top, Right, Bottom: Single); // @addr $511560
    procedure SetRectangle3D(X1, Y1, X2, Y2, X3, Y3, X4, Y4: Single); // @addr $5115B8
    procedure SetByMinMax2D(Left, Top, Right, Bottom: Single); // @addr $511610
    procedure Reset; // @addr $511668
    procedure DoRender2D(var RCI: TRenderContextInfo; RenderSelf, RenderChildren: Boolean); // @addr $5116D8
    procedure SaveToFile(FileName: AnsiString); // @unbound
    procedure SaveToStruct(Node: TOSWParserStruct); // @unbound
    procedure LoadFromFile(FileName: AnsiString); // @addr $51186C
    procedure LoadFromStruct(Node: TOSWParserStruct); // @addr $5118E4
  end;

implementation

uses Math, OSWOpenGL, OSWXOpenGL, OSWMisc;

{ @routine $51100C TXSelectionBrush_Create }
constructor TXSelectionBrush.Create(AOwner: TComponent);
const
  OutlineStyle = [osDirectDraw, osIgnoreDepthBuffer, osNoVisibilityCulling];
begin
  inherited Create(AOwner);
  Outline := TOSWLines(AddNewChild(TOSWLines));
  Outline.ObjectStyle := OutlineStyle;
  Outline.SetNodesAspect(lnaInvisible);
  Outline.LineColor.SetColorVector(clrYellow);
  LineStep := 0;
  OnGetHeight := nil;
  FDirection.SetAsVector(PointMake(0, 1, 0));
  FPosition.SetCoordinate(1, 0);
  ObjectStyle := OutlineStyle;
  FSelectionUseStep := True;
  Reset;
end;
{ @end $51100C }

{ @routine $5110E8 TXSelectionBrush_Destroy }
destructor TXSelectionBrush.Destroy;
begin
  inherited Destroy;
end;
{ @end $5110E8 }

{ @routine $511110 TXSelectionBrush_Blended }
function TXSelectionBrush.Blended: Boolean;
begin
  Result := True;
end;
{ @end $511110 }

{ @routine $511114 TXSelectionBrush_Assign }
procedure TXSelectionBrush.Assign(Source: TPersistent);
begin
  inherited Assign(Source);
end;
{ @end $511114 }

{ @routine $51111C TXSelectionBrush_DoRenderBrush }
procedure TXSelectionBrush.DoRenderBrush(var RCI: TRenderContextInfo);
begin
  if DrawInScreenSpace then
    DoRender2D(RCI, True, True)
  else
  begin
    BuildList(RCI);
    glPushMatrix;
    glMultMatrixf(FMatrix);
    RenderChildren(0, GetCount - 1, RCI);
    glPopMatrix;
  end;
end;
{ @end $51111C }

{ @routine $511174 TXSelectionBrush_DoRender }
procedure TXSelectionBrush.DoRender(var RCI: TRenderContextInfo; RenderSelf, RenderChildren: Boolean);
begin
  if DrawInScreenSpace then
    DoRender2D(RCI, RenderSelf, RenderChildren)
  else
    inherited DoRender(RCI, RenderSelf, RenderChildren);
end;
{ @end $511174 }

{ @routine $511358 TXSelectionBrush_BuildList }
procedure TXSelectionBrush.BuildList(var RCI: TRenderContextInfo);
var
  Height: Single;
  Node: TOSWNode;
  GetHeight: TXGetLineNodeEvent;

  // @nested $5111A0 DrawLine
  procedure DrawLine(const StartPoint, EndPoint: TVector2f); // @addr $5111A0
  var
    Delta, Point: TVector2f;
    Step, Distance, Progress: Single;
  begin
    Delta := Vector2fSubtract(EndPoint, StartPoint);
    Distance := Vector2fNorm(Delta);
    if Distance > 0.00001 then
    begin
      Distance := Sqrt(Distance);
      Delta := Vector2fScale(Delta, 1 / Distance);
      if LineStep > OSWGeometry.EPSILON then
        Step := LineStep
      else
        Step := Distance;
      Point := StartPoint;
      Progress := 0;
      while Progress < Distance do
      begin
        GetHeight(Point[0], Point[1], Height);
        Node := Outline.Nodes.Add;
        Node.SetCoordinate(0, Point[0]);
        Node.SetCoordinate(1, Point[1]);
        Node.SetCoordinate(2, Height);
        Progress := Progress + Step;
        Point := Vector2fAdd(StartPoint, Vector2fScale(Delta, Progress));
      end;
    end
    else
    begin
      GetHeight(StartPoint[0], StartPoint[1], Height);
      Node := Outline.Nodes.Add;
      Node.SetCoordinate(0, StartPoint[0]);
      Node.SetCoordinate(1, StartPoint[1]);
      Node.SetCoordinate(2, Height);
    end;
  end;

begin
  if Assigned(OnGetHeight) then
    GetHeight := OnGetHeight
  else
    GetHeight := DefaultGetLineNode;
  Outline.Nodes.Clear;
  if not FSelectionUseStep then
  begin
    GetHeight(BottomRight[0], BottomRight[1], Height);
    Outline.Nodes.AddNode(TopLeft[0], TopLeft[1], Height);
    Outline.Nodes.AddNode(TopRight[0], TopRight[1], Height);
    Outline.Nodes.AddNode(BottomRight[0], BottomRight[1], Height);
    Outline.Nodes.AddNode(BottomLeft[0], BottomLeft[1], Height);
    Outline.Nodes.AddNode(TopLeft[0], TopLeft[1], Height);
  end
  else
  begin
    DrawLine(TopLeft, TopRight);
    DrawLine(TopRight, BottomRight);
    DrawLine(BottomRight, BottomLeft);
    DrawLine(BottomLeft, TopLeft);
    Node := Outline.Nodes.Add;
    Node.SetCoordinate(0, TopLeft[0]);
    Node.SetCoordinate(1, TopLeft[1]);
    GetHeight(TopLeft[0], TopLeft[1], Height);
    Node.SetCoordinate(2, Height);
  end;
end;
{ @end $511358 }

{ @routine $511554 TXSelectionBrush_DefaultGetLineNode }
procedure TXSelectionBrush.DefaultGetLineNode(const X, Y: Single; var Height: Single);
begin
  Height := 0;
end;
{ @end $511554 }

{ @routine $511560 TXSelectionBrush_SetByMinMax3D }
procedure TXSelectionBrush.SetByMinMax3D(Left, Top, Right, Bottom: Single);
begin
  TopLeft[0] := Left;
  TopLeft[1] := Top;
  TopRight[0] := Right;
  TopRight[1] := Top;
  BottomRight[0] := Right;
  BottomRight[1] := Bottom;
  BottomLeft[0] := Left;
  BottomLeft[1] := Bottom;
  DrawInScreenSpace := False;
end;
{ @end $511560 }

{ @routine $5115B8 TXSelectionBrush_SetRectangle3D }
procedure TXSelectionBrush.SetRectangle3D(X1, Y1, X2, Y2, X3, Y3, X4, Y4: Single);
begin
  TopLeft[0] := X1;
  TopLeft[1] := Y1;
  TopRight[0] := X2;
  TopRight[1] := Y2;
  BottomRight[0] := X3;
  BottomRight[1] := Y3;
  BottomLeft[0] := X4;
  BottomLeft[1] := Y4;
  DrawInScreenSpace := False;
end;
{ @end $5115B8 }

{ @routine $511610 TXSelectionBrush_SetByMinMax2D }
procedure TXSelectionBrush.SetByMinMax2D(Left, Top, Right, Bottom: Single);
begin
  TopLeft[0] := Left;
  TopLeft[1] := Top;
  TopRight[0] := Right;
  TopRight[1] := Top;
  BottomRight[0] := Right;
  BottomRight[1] := Bottom;
  BottomLeft[0] := Left;
  BottomLeft[1] := Bottom;
  DrawInScreenSpace := True;
end;
{ @end $511610 }

{ @routine $511668 TXSelectionBrush_Reset }
procedure TXSelectionBrush.Reset;
begin
  TopLeft := NullVector2f;
  TopRight := NullVector2f;
  BottomRight := NullVector2f;
  BottomLeft := NullVector2f;
  DrawInScreenSpace := False;
  LineStep := 1;
end;
{ @end $511668 }

{ @routine $5116D8 TXSelectionBrush_DoRender2D }
procedure TXSelectionBrush.DoRender2D(var RCI: TRenderContextInfo; RenderSelf, RenderChildren: Boolean);
const
  GLModelView = $1700;
  GLProjection = $1701;
  GLLineStrip = 3;
var
  PixelScale: Single;
  DepthEnabled, DepthWrite: Boolean;
begin
  if RCI.IgnoreMaterials then Exit;
  DepthEnabled := stDepthTest in RCI.States.EnabledStates;
  DepthWrite := RCI.States.DepthWriteMask;
  RCI.States.Disable(stDepthTest);
  RCI.States.SetDepthWriteMask(False);
  Outline.SetupLineStyle(RCI);
  glMatrixMode(GLModelView);
  glPushMatrix;
  glLoadMatrixf(@Scene.CurrentBuffer.ViewMatrix);
  if RCI.PixelsPerInch = 96 then
    PixelScale := 1
  else
    PixelScale := RCI.PixelsPerInch / 96;
  glScalef(2 / RCI.ViewportSize.cx, -2 / RCI.ViewportSize.cy, 1);
  glTranslatef(PixelScale - RCI.ViewportSize.cx * 0.5, PixelScale - RCI.ViewportSize.cy * 0.5, 0);
  glMatrixMode(GLProjection);
  glPushMatrix;
  glLoadIdentity;
  glBegin(GLLineStrip);
  glVertex2fv(@TopLeft);
  glVertex2fv(@TopRight);
  glVertex2fv(@BottomRight);
  glVertex2fv(@BottomLeft);
  glVertex2fv(@TopLeft);
  glEnd;
  glPopMatrix;
  glMatrixMode(GLModelView);
  glPopMatrix;
  Outline.RestoreLineStyle(RCI);
  RCI.States.SetDepthWriteMask(DepthWrite);
  RCI.States.SetGLState(stDepthTest, DepthEnabled);
end;
{ @end $5116D8 }

{ @routine $51186C TXSelectionBrush_LoadFromFile }
procedure TXSelectionBrush.LoadFromFile(FileName: AnsiString);
var
  Parser: TOSWParserEx;
begin
  Parser := TOSWParserEx.Create;
  if Parser.LoadFromFile(FileName) then
    LoadFromStruct(Parser.GetSection(0));
  Parser.Free;
end;
{ @end $51186C }

{ @routine $5118E4 TXSelectionBrush_LoadFromStruct }
procedure TXSelectionBrush.LoadFromStruct(Node: TOSWParserStruct);
begin
  if Assigned(Node) then
  begin
    Outline.LoadFromStruct(Node.GetChild('LineSetup'));
    LineStep := Math.Max(0.01, Node.ReadAsSingle('LineStep', 1));
  end;
end;
{ @end $5118E4 }

procedure TXSelectionBrush.SaveToFile(FileName: AnsiString);
var
  Parser: TOSWParserEx;
begin
  Parser := TOSWParserEx.Create;
  SaveToStruct(Parser.AddSection(nil, '', '', ''));
  Parser.SaveToFile(FileName);
  Parser.Free;
end;

procedure TXSelectionBrush.SaveToStruct(Node: TOSWParserStruct);
begin
  if Assigned(Node) then
  begin
    Outline.SaveToStruct(Node.AddChild('LineSetup'));
    Node.WriteAsSingle('LineStep', LineStep);
  end;
end;

// @unit-initialization $511998
// @unit-finalization $511968
initialization
end.
