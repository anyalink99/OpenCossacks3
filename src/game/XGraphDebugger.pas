unit XGraphDebugger;

interface

uses OSWGeometry, OSWState, Classes, OSWScene, OSWVectorLists, OSWTexture;

type
  TXGraphDebugger = class(TOSWBaseSceneObject) // @size $AC
  public
    FLineStarts: TAffineVectorList; // @offset $A0
    FLineEnds: TAffineVectorList; // @offset $A4
    FPoints: TAffineVectorList; // @offset $A8
    constructor Create(AOwner: TComponent); override; // @addr $7646F8 @slot $2C
    destructor Destroy; override; // @addr $764774
    procedure DoRender(var RCI: TRenderContextInfo; RenderSelf, RenderChildren: Boolean); override; // @addr $7647C4 @slot $98
    procedure AddLine(const StartPoint, EndPoint: TAffineVector); // @unbound
    procedure AddPoint(const Point: TAffineVector); // @unbound
    procedure Clear; // @addr $764AC8
  end;

implementation

uses OSWOpenGL;

{ @routine $7646F8 TXGraphDebugger_Create }
constructor TXGraphDebugger.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FLineStarts := TAffineVectorList.Create;
  FLineEnds := TAffineVectorList.Create;
  FPoints := TAffineVectorList.Create;
  ObjectStyle := ObjectStyle + [osNoVisibilityCulling];
end;
{ @end $7646F8 }

{ @routine $764774 TXGraphDebugger_Destroy }
destructor TXGraphDebugger.Destroy;
begin
  Clear;
  FLineStarts.Free;
  FLineEnds.Free;
  FPoints.Free;
  inherited Destroy;
end;
{ @end $764774 }

{ @routine $7647C4 TXGraphDebugger_DoRender }
procedure TXGraphDebugger.DoRender(var RCI: TRenderContextInfo; RenderSelf, RenderChildren: Boolean);
var
  Index: Integer;
begin
  RCI.States.Disable(stLighting);
  RCI.States.Disable(stTexture2D);
  RCI.States.Disable(stCullFace);
  glColor4f(1, 0, 0, 1);
  glBegin(1);
  for Index := 0 to FLineStarts.Count - 1 do
  begin
    glVertex3f(FLineStarts.Get(Index)[0], FLineStarts.Get(Index)[1], FLineStarts.Get(Index)[2]);
    glVertex3f(FLineEnds.Get(Index)[0], FLineEnds.Get(Index)[1], FLineEnds.Get(Index)[2]);
  end;
  glEnd;
  glColor4f(1, 1, 0, 1);
  glBegin(1);
  for Index := 0 to FPoints.Count - 1 do
  begin
    glVertex3f(FPoints.Get(Index)[0], FPoints.Get(Index)[1] + 0.1, FPoints.Get(Index)[2]);
    glVertex3f(FPoints.Get(Index)[0], FPoints.Get(Index)[1] - 0.1, FPoints.Get(Index)[2]);
    glVertex3f(FPoints.Get(Index)[0] + 0.1, FPoints.Get(Index)[1], FPoints.Get(Index)[2]);
    glVertex3f(FPoints.Get(Index)[0] - 0.1, FPoints.Get(Index)[1], FPoints.Get(Index)[2]);
    glVertex3f(FPoints.Get(Index)[0], FPoints.Get(Index)[1], FPoints.Get(Index)[2] + 0.1);
    glVertex3f(FPoints.Get(Index)[0], FPoints.Get(Index)[1], FPoints.Get(Index)[2] - 0.1);
  end;
  glEnd;
end;
{ @end $7647C4 }

{ @routine $764AC8 TXGraphDebugger_Clear }
procedure TXGraphDebugger.Clear;
begin
  FLineStarts.Clear;
  FLineEnds.Clear;
  FPoints.Clear;
end;
{ @end $764AC8 }

procedure TXGraphDebugger.AddLine(const StartPoint, EndPoint: TAffineVector);
begin
  FLineStarts.Add(StartPoint);
  FLineEnds.Add(EndPoint);
end;

procedure TXGraphDebugger.AddPoint(const Point: TAffineVector);
begin
  FPoints.Add(Point);
end;

// @unit-initialization $764B20
// @unit-finalization $764AF0
initialization
end.
