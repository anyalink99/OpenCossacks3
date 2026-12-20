unit XGraphDebugger;
{$I oc3.inc}

{ Scene object that draws debug lines and markers of the path graph (native unit XGraphDebugger, code
  0x7646F8..0x764B28, VMT 0x764608): red GL_LINES FLineStarts[i]..FLineEnds[i] and a yellow 0.2-unit cross at every
  point of FMarkers. Field names are descriptive (no name reaches the image). Ported from the disassembly of
  decomp/game-g/cossacks.exe. }

interface

uses Classes, OSWScene, OSWVectorLists, OSWTexture;

type
  TXGraphDebugger = class(TOSWBaseSceneObject)
  public
    FLineStarts: TAffineVectorList;             { A0 }
    FLineEnds: TAffineVectorList;               { A4 }
    FMarkers: TAffineVectorList;                { A8 }
    constructor Create(AOwner: TComponent); override;   { 0x7646F8 slot 11 }
    destructor Destroy; override;                       { 0x764774 }
    procedure Sub_004CBF58(var rci: TRenderContextInfo; ARenderSelf, ARenderChildren: Boolean); override; { 0x7647C4 slot 38 DoRender }
    procedure Sub_00764AC8;                             { clear the three lists }
  end;

implementation

uses OSWOpenGL, OSWState, OSWVectorTypes;

const
  { 0x764ABC (Extended) }
  cMarkerSize: Extended = 0.1;

{ 0x7646F8: Include(ObjectStyle, osDirectDraw) - the set constant at 0x764770 is bit 3 }
constructor TXGraphDebugger.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FLineStarts := TAffineVectorList.Create;
  FLineEnds := TAffineVectorList.Create;
  FMarkers := TAffineVectorList.Create;
  PByte(@FObjectStyle)^ := PByte(@FObjectStyle)^ or $08;
end;

{ 0x764774 }
destructor TXGraphDebugger.Destroy;
begin
  Sub_00764AC8;
  FLineStarts.Free;
  FLineEnds.Free;
  FMarkers.Free;
  inherited Destroy;
end;

{ 0x7647C4. glVertex3f arguments are evaluated z, y, x (stdcall push order), as in the original. }
procedure TXGraphDebugger.Sub_004CBF58(var rci: TRenderContextInfo; ARenderSelf, ARenderChildren: Boolean);
var
  I: Integer;
  X, Y, Z: Single;
begin
  TOSWStateCache(rci.GLStates).Sub_0088EFE8(Byte(8));
  TOSWStateCache(rci.GLStates).Sub_0088EFE8(Byte($14));
  TOSWStateCache(rci.GLStates).Sub_0088EFE8(Byte(4));
  glColor4f(1, 0, 0, 1);
  glBegin(GL_LINES);
  for I := 0 to FLineStarts.Count - 1 do
  begin
    Z := FLineStarts.Sub_004A9D98(I)[2];
    Y := FLineStarts.Sub_004A9D98(I)[1];
    X := FLineStarts.Sub_004A9D98(I)[0];
    glVertex3f(X, Y, Z);
    Z := FLineEnds.Sub_004A9D98(I)[2];
    Y := FLineEnds.Sub_004A9D98(I)[1];
    X := FLineEnds.Sub_004A9D98(I)[0];
    glVertex3f(X, Y, Z);
  end;
  glEnd;
  glColor4f(1, 1, 0, 1);
  glBegin(GL_LINES);
  for I := 0 to FMarkers.Count - 1 do
  begin
    Z := FMarkers.Sub_004A9D98(I)[2];
    Y := FMarkers.Sub_004A9D98(I)[1] + cMarkerSize;
    X := FMarkers.Sub_004A9D98(I)[0];
    glVertex3f(X, Y, Z);
    Z := FMarkers.Sub_004A9D98(I)[2];
    Y := FMarkers.Sub_004A9D98(I)[1] - cMarkerSize;
    X := FMarkers.Sub_004A9D98(I)[0];
    glVertex3f(X, Y, Z);
    Z := FMarkers.Sub_004A9D98(I)[2];
    Y := FMarkers.Sub_004A9D98(I)[1];
    X := FMarkers.Sub_004A9D98(I)[0] + cMarkerSize;
    glVertex3f(X, Y, Z);
    Z := FMarkers.Sub_004A9D98(I)[2];
    Y := FMarkers.Sub_004A9D98(I)[1];
    X := FMarkers.Sub_004A9D98(I)[0] - cMarkerSize;
    glVertex3f(X, Y, Z);
    Z := FMarkers.Sub_004A9D98(I)[2] + cMarkerSize;
    Y := FMarkers.Sub_004A9D98(I)[1];
    X := FMarkers.Sub_004A9D98(I)[0];
    glVertex3f(X, Y, Z);
    Z := FMarkers.Sub_004A9D98(I)[2] - cMarkerSize;
    Y := FMarkers.Sub_004A9D98(I)[1];
    X := FMarkers.Sub_004A9D98(I)[0];
    glVertex3f(X, Y, Z);
  end;
  glEnd;
end;

{ 0x764AC8 }
procedure TXGraphDebugger.Sub_00764AC8;
begin
  FLineStarts.Sub_004A96C4;
  FLineEnds.Sub_004A96C4;
  FMarkers.Sub_004A96C4;
end;

end.
