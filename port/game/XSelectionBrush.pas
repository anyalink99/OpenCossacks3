unit XSelectionBrush;
{$I oc3.inc}

{ The selection frame (native unit XSelectionBrush, code 0x51100C..0x51199F; class TXSelectionBrush, VMT 0x510F14,
  InstanceSize $DC, parent TOSWBaseSceneObject; no published properties of its own). A rectangle drawn either as
  terrain-following lines (FLines nodes, heights from FOnGetHeight) or, in screen mode, as a 2D line strip.
  Bodies from the game disassembly (this repository's decomp/ bundle only gave shapes). Overridden VMT slots:
  +08 Assign, +2C Create, +48 Blended, +90 BuildList, +98 DoRender. }

interface

uses
  Classes, SysUtils, Math, OSWVectorTypes, OSWGeometry, OSWOpenGL, OSWMisc, OSWState, OSWTexture, OSWScene,
  OSWObjects, OSWSerializer, XMath;

type
  { height of a line node at (X, Y); same signature as XArrowBrush.TXGetLineNodeEvent }
  TXSelectionHeightEvent = procedure(var Value: Single; X, Y: Single) of object;

  TXSelectionBrush = class(TOSWBaseSceneObject)
  public
    FLines: TOSWLines;                           { A0 }
    FFieldA4: Integer;                           { A4 (not referenced by the unit) }
    FOnGetHeight: TXSelectionHeightEvent;        { A8 }
    FPointB0: TVector2f;                         { B0 first corner }
    FPointB8: TVector2f;                         { B8 second corner }
    FPointC0: TVector2f;                         { C0 fourth corner }
    FPointC8: TVector2f;                         { C8 third corner }
    FFollowTerrain: Boolean;                     { D0 subdivide the edges along the terrain }
    FLineStep: Single;                           { D4 }
    FScreenSpace: Boolean;                       { D8 draw as a 2D frame (XHorizonRender reads it) }
    constructor Create(AOwner: TComponent); override;                            { 0x51100C }
    destructor Destroy; override;                                                { 0x5110E8 }
    procedure Assign(Source: TPersistent); override;                             { 0x511114 }
    function Sub_004C99EC: Boolean; override;                                    { 0x511110 Blended }
    procedure Sub_004C9A0C(var rci: TRenderContextInfo); override;               { 0x511358 BuildList }
    procedure Sub_004CBF58(var rci: TRenderContextInfo; ARenderSelf, ARenderChildren: Boolean); override; { 0x511174 }
    procedure Sub_0051111C(var rci: TRenderContextInfo);                         { render (no caller in the game) }
    procedure Sub_00511554(var Value: Single; X, Y: Single);                     { default height: 0 }
    procedure Sub_00511560(X1, Y1, X2, Y2: Single);                              { world rectangle }
    procedure Sub_005115B8(X1, Y1, X2, Y2, X3, Y3, X4, Y4: Single);              { world quad }
    procedure Sub_00511610(X1, Y1, X2, Y2: Single);                              { screen rectangle }
    procedure Sub_00511668;                                                      { reset }
    procedure Sub_005116D8(var rci: TRenderContextInfo; ARenderSelf, ARenderChildren: Boolean); { draw in 2D }
    procedure Sub_0051186C(FileName: AnsiString);                                { load the setup file }
    procedure Sub_005118E4(Node: TOSWParserStruct);                              { load LineSetup / LineStep }
    property FD8: Boolean read FScreenSpace write FScreenSpace;
  end;

implementation

const
  { 0x5110E4: object style byte $0D (as XArrowBrush) }
  cSelectionObjectStyle: Byte = $0D;
  { 0x8FC074 -> 0x8F5CCC (XMath): the null 2D vector }
  cNullVector2f: TVector2f = (0, 0);

var
  G00902F1C: Integer;   { unit init counter }

{ TXSelectionBrush }

constructor TXSelectionBrush.Create(AOwner: TComponent);
var
  V: TVector;
begin
  inherited Create(AOwner);
  FLines := TOSWLines(Sub_004C9EE4(TOSWLines));
  PByte(@FLines.FObjectStyle)^ := cSelectionObjectStyle;
  FLines.NodesAspect := TLineNodesAspect(0);
  FLines.LineColor.Sub_004E9A90(clrYellow);            { 0x8FC5B0 -> 0x8F597C }
  FLineStep := 0;
  FOnGetHeight := nil;
  V := Sub_004A2224(0, 1, 0);
  FDirection.Sub_00890CD0(V);
  FPosition.Sub_00890D34(1, 0);
  PByte(@FObjectStyle)^ := cSelectionObjectStyle;
  FFollowTerrain := True;
  Sub_00511668;
end;

destructor TXSelectionBrush.Destroy;
begin
  inherited Destroy;
end;

function TXSelectionBrush.Sub_004C99EC: Boolean;
begin
  Result := True;
end;

procedure TXSelectionBrush.Assign(Source: TPersistent);
begin
  inherited Assign(Source);
end;

procedure TXSelectionBrush.Sub_0051111C(var rci: TRenderContextInfo);
begin
  if FScreenSpace then
    Sub_005116D8(rci, True, True)
  else
  begin
    Sub_004C9A0C(rci);
    glPushMatrix;
    glMultMatrixf(PGLfloat(FLocalMatrix));
    Sub_004CBFB4(0, Sub_004C9D90 - 1, rci);
    glPopMatrix;
  end;
end;

procedure TXSelectionBrush.Sub_004CBF58(var rci: TRenderContextInfo; ARenderSelf, ARenderChildren: Boolean);
begin
  if FScreenSpace then
    Sub_005116D8(rci, ARenderSelf, ARenderChildren)
  else
    inherited Sub_004CBF58(rci, ARenderSelf, ARenderChildren);
end;

{ 0x511358; the edge walker 0x5111A0 is a nested routine using the frame of this one }
procedure TXSelectionBrush.Sub_004C9A0C(var rci: TRenderContextInfo);
var
  Height: Single;           { [ebp-4] }
  M: TXSelectionHeightEvent;
  Node: TOSWNode;           { [ebp-14] }

  procedure Sub_005111A0(const A, B: TVector2f);
  var
    D, T: TVector2f;
    P: TVector2f;
    Len, Step, Pos: Single;
  begin
    D := Sub_0050FC84(B, A);
    Len := Sub_0050FCF4(D);
    if 1E-5 >= Len then
    begin
      M(Height, A[0], A[1]);
      Node := FLines.Nodes.Sub_00890F54;
      Node.Sub_00890E94(0, A[0]);
      Node.Sub_00890E94(1, A[1]);
      Node.Sub_00890E94(2, Height);
    end
    else
    begin
      Len := Sqrt(Len);
      T := Sub_0050FCBC(D, 1 / Len);
      D := T;
      if FLineStep > EPSILON then
        Step := FLineStep
      else
        Step := Len;
      P := A;
      Pos := 0;
      while Pos < Len do
      begin
        M(Height, P[0], P[1]);
        Node := FLines.Nodes.Sub_00890F54;
        Node.Sub_00890E94(0, P[0]);
        Node.Sub_00890E94(1, P[1]);
        Node.Sub_00890E94(2, Height);
        Pos := Pos + Step;
        T := Sub_0050FCBC(D, Pos);
        P := Sub_0050FC54(A, T);
      end;
    end;
  end;

begin
  if Assigned(FOnGetHeight) then
    M := FOnGetHeight
  else
    M := Sub_00511554;
  FLines.Nodes.Clear;
  if not FFollowTerrain then
  begin
    M(Height, FPointC8[0], FPointC8[1]);
    FLines.Nodes.Sub_00890FD0(FPointB0[0], FPointB0[1], Height);
    FLines.Nodes.Sub_00890FD0(FPointB8[0], FPointB8[1], Height);
    FLines.Nodes.Sub_00890FD0(FPointC8[0], FPointC8[1], Height);
    FLines.Nodes.Sub_00890FD0(FPointC0[0], FPointC0[1], Height);
    FLines.Nodes.Sub_00890FD0(FPointB0[0], FPointB0[1], Height);
  end
  else
  begin
    Sub_005111A0(FPointB0, FPointB8);
    Sub_005111A0(FPointB8, FPointC8);
    Sub_005111A0(FPointC8, FPointC0);
    Sub_005111A0(FPointC0, FPointB0);
    Node := FLines.Nodes.Sub_00890F54;
    Node.Sub_00890E94(0, FPointB0[0]);
    Node.Sub_00890E94(1, FPointB0[1]);
    M(Height, FPointB0[0], FPointB0[1]);
    Node.Sub_00890E94(2, Height);
  end;
end;

procedure TXSelectionBrush.Sub_00511554(var Value: Single; X, Y: Single);
begin
  Value := 0;
end;

procedure TXSelectionBrush.Sub_00511560(X1, Y1, X2, Y2: Single);
begin
  FPointB0[0] := X1;
  FPointB0[1] := Y1;
  FPointB8[0] := X2;
  FPointB8[1] := Y1;
  FPointC8[0] := X2;
  FPointC8[1] := Y2;
  FPointC0[0] := X1;
  FPointC0[1] := Y2;
  FScreenSpace := False;
end;

procedure TXSelectionBrush.Sub_005115B8(X1, Y1, X2, Y2, X3, Y3, X4, Y4: Single);
begin
  FPointB0[0] := X1;
  FPointB0[1] := Y1;
  FPointB8[0] := X2;
  FPointB8[1] := Y2;
  FPointC8[0] := X3;
  FPointC8[1] := Y3;
  FPointC0[0] := X4;
  FPointC0[1] := Y4;
  FScreenSpace := False;
end;

procedure TXSelectionBrush.Sub_00511610(X1, Y1, X2, Y2: Single);
begin
  FPointB0[0] := X1;
  FPointB0[1] := Y1;
  FPointB8[0] := X2;
  FPointB8[1] := Y1;
  FPointC8[0] := X2;
  FPointC8[1] := Y2;
  FPointC0[0] := X1;
  FPointC0[1] := Y2;
  FScreenSpace := True;
end;

procedure TXSelectionBrush.Sub_00511668;
begin
  FPointB0 := cNullVector2f;
  FPointB8 := cNullVector2f;
  FPointC8 := cNullVector2f;
  FPointC0 := cNullVector2f;
  FScreenSpace := False;
  FLineStep := 1;
end;

procedure TXSelectionBrush.Sub_005116D8(var rci: TRenderContextInfo; ARenderSelf, ARenderChildren: Boolean);
var
  OldDepthTest: Boolean;
  OldDepthWrite: Boolean;
  F: Single;
begin
  if rci.ignoreMaterials then
    Exit;
  OldDepthTest := stDepthTest in rci.GLStates.States;
  OldDepthWrite := rci.GLStates.DepthWriteMask;
  rci.GLStates.Sub_0088EFE8(stDepthTest);
  rci.GLStates.Sub_0088FAF8(False);
  FLines.Sub_00877478(rci);
  glMatrixMode(GL_MODELVIEW);
  glPushMatrix;
  glLoadMatrixf(@Scene.CurrentBuffer.BaseProjectionMatrix);
  if rci.renderDPI = 96 then
    F := 1
  else
    F := rci.renderDPI / 96;
  glScalef(2 / rci.viewPortSize.cx, -2 / rci.viewPortSize.cy, 1);
  glTranslatef(F - rci.viewPortSize.cx * 0.5, F - rci.viewPortSize.cy * 0.5, 0);
  glMatrixMode(GL_PROJECTION);
  glPushMatrix;
  glLoadIdentity;
  glBegin(GL_LINE_STRIP);
  glVertex2fv(@FPointB0);
  glVertex2fv(@FPointB8);
  glVertex2fv(@FPointC8);
  glVertex2fv(@FPointC0);
  glVertex2fv(@FPointB0);
  glEnd;
  glPopMatrix;
  glMatrixMode(GL_MODELVIEW);
  glPopMatrix;
  FLines.Sub_00877624(rci);
  rci.GLStates.Sub_0088FAF8(OldDepthWrite);
  rci.GLStates.Sub_0088F0E0(stDepthTest, OldDepthTest);
end;

procedure TXSelectionBrush.Sub_0051186C(FileName: AnsiString);
var
  Parser: TOSWParserEx;
begin
  Parser := TOSWParserEx.Create;
  if Parser.Sub_008990CC(FileName) then
    Sub_005118E4(Parser.Sub_008990A4(0));
  Parser.Free;
end;

procedure TXSelectionBrush.Sub_005118E4(Node: TOSWParserStruct);
var
  E: Extended;
begin
  if Node = nil then
    Exit;
  FLines.Sub_008776B8(Node.Sub_008959F8('LineSetup'));
  E := Node.Sub_00896B1C('LineStep', 1);
  FLineStep := Max(E, Extended(0.01));     { Math.Max(Extended, Extended) 0x43A264 }
end;

initialization
  Dec(G00902F1C);   { 0x511998 }
finalization
  Inc(G00902F1C);   { 0x511968 }
end.
