unit XPerformanceView;
{$I oc3.inc}

{ Performance graph GUI control (native unit XPerformanceView): a ring buffer of frame/section times drawn as a
  bar graph with frame, maximum and average lines and a caption with the maximum and the FPS. Written from the
  disassembly of decomp/game-g/cossacks.exe, checked against this repository's decomp/ recovery. }

interface

uses
  Classes, SysUtils, OSWVectorTypes, OSWMisc, OSWGeometry, OSWTexture, OSWOpenGL, OSWState, OSWObjects, OSWGui,
  OSWCrossPlatform;

type
  { native VMT 0x5BB3C0, InstanceSize $22C }
  TXPerfView = class(TOSWBaseGuiTextControl)
  public
    FField20C: LongInt;                          { 20C }
    FActive: Boolean;                            { 210 timed by Sub_005BB6A8/Sub_005BB6D4 (else by the frame time) }
    FLine: TOSWLineBase;                         { 214 line style }
    FValues: array of Single;                    { 218 ring buffer (LogicWidth values) }
    FIndex: Integer;                             { 21C }
    FStart: Double;                              { 220 }
    FScale: Single;                              { 228 }
    constructor Create(AOwner: TComponent); override;                                   { 0x5BB564 }
    destructor Destroy; override;                                                       { 0x5BB630 }
    procedure Sub_00890850(const progressTime: TProgressTimes); override;               { slot 12, 0x5BB660 }
    procedure Sub_008687C0(Value: Integer); override;                                   { slot 44, 0x5BBC5C }
    procedure Sub_00869254(var rci: TRenderContextInfo); override;                      { slot 50, 0x5BB7BC }
    procedure Sub_005BB6A8;                                                             { begin timing }
    function Sub_005BB6D4: Double;                                                      { end timing }
    procedure Sub_005BB744(Value: Double);                                              { add a value }
    procedure Sub_005BB784(Value: Boolean);                                             { set active }
    function Sub_005BBCC0(Index: Integer): Single;                                      { value Index frames ago }
  end;

var
  G00904368: Int64;   { performance counter frequency (unit initialization) }

{ the routines on an untyped reference (callers hold TOSWBaseSceneObject fields) }
procedure Sub_005BB6A8(View: TObject);
function Sub_005BB6D4(View: TObject): Double;
procedure Sub_005BB744(View: TObject; Value: Double);
procedure Sub_005BB784(View: TObject; Value: Boolean);
function Sub_005BBCC0(View: TObject; Index: Integer): Single;

implementation

uses
  D7FloatStr;

const
  GL_LINES = 1;

constructor TXPerfView.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FLine := TOSWLineBase.Create(Self);
  FLine.LineColor.dep_004E9A9C(3, 0.5);
  FTextVAlign := valTop;
  FTextHAlign := halLeft;
  FPositionX := 0;
  FPositionY := 0;
  Sub_008687C0(300);
  Sub_008687C8(100);
  FActive := False;
  FScale := 15.0;
  FTextColor := clrBlack;
end;

destructor TXPerfView.Destroy;
begin
  FLine.Free;
  inherited Destroy;
end;

procedure TXPerfView.Sub_00890850(const progressTime: TProgressTimes);
begin
  if FVisible then
  begin
    if not FActive then
    begin
      FValues[FIndex] := progressTime.deltaTime;
      Inc(FIndex);
      if FIndex >= FLogicWidth then FIndex := 0;
    end;
    inherited Sub_00890850(progressTime);
  end;
end;

procedure TXPerfView.Sub_005BB6A8;
var
  T: Int64;
begin
  if FActive then
  begin
    Sub_00891630(T);
    FStart := T / G00904368;
  end;
end;

function TXPerfView.Sub_005BB6D4: Double;
var
  T: Int64;
begin
  if FActive then
  begin
    Sub_00891630(T);
    Result := T / G00904368 - FStart;
    FValues[FIndex] := Result;
    Inc(FIndex);
    if FIndex >= FLogicWidth then FIndex := 0;
  end
  else
    Result := 0;
end;

procedure TXPerfView.Sub_005BB744(Value: Double);
begin
  if FActive then
  begin
    FValues[FIndex] := Value;
    Inc(FIndex);
    if FIndex >= FLogicWidth then FIndex := 0;
  end;
end;

procedure TXPerfView.Sub_005BB784(Value: Boolean);
var
  I: Integer;
begin
  if Value <> FActive then
  begin
    FActive := Value;
    FIndex := 0;
    for I := 0 to FLogicWidth - 1 do
      FValues[I] := 0;
  end;
end;

procedure TXPerfView.Sub_008687C0(Value: Integer);
var
  I: Integer;
begin
  if Value < 10 then Value := 10;
  inherited Sub_008687C0(Value);
  SetLength(FValues, FLogicWidth);
  FIndex := 0;
  for I := 0 to FLogicWidth - 1 do
    FValues[I] := 0;
end;

function TXPerfView.Sub_005BBCC0(Index: Integer): Single;
var
  J: Integer;
begin
  J := FIndex - Sub_004A6E54(Index, 0, FLogicWidth - 1) - 1;
  if J < 0 then J := J + FLogicWidth;
  Result := FValues[J];
end;

procedure TXPerfView.Sub_00869254(var rci: TRenderContextInfo);
var
  S: AnsiString;
  J, K: Integer;
  V, Scale, MaxV, Sum, Half: Single;
begin
  FLine.Sub_00877478(rci);
  Half := (-FLogicHeight) div 2;
  glBegin(GL_LINES);
  MaxV := 0;
  Sum := 0;
  K := 0;
  Scale := FLogicHeight / 2.0 * FScale;
  for J := FIndex to FLogicWidth - 1 do
  begin
    V := FValues[J] * Scale + 1.0;
    if V > MaxV then MaxV := V;
    Sum := Sum + V;
    glVertex2f(K, -V + Half);
    glVertex2f(K, V + Half);
    Inc(K);
  end;
  for J := 0 to FIndex - 1 do
  begin
    V := FValues[J] * Scale + 1.0;
    if V > MaxV then MaxV := V;
    Sum := Sum + V;
    glVertex2f(K, -V + Half);
    glVertex2f(K, V + Half);
    Inc(K);
  end;
  Sum := Sum / FLogicWidth;
  glColor4f(0, 0, 0, 1);
  glVertex2f(0, -(FLogicHeight / 2.0) + Half);
  glVertex2f(0, FLogicHeight / 2.0 - 1.0 + Half);
  glVertex2f(FLogicWidth - 1, -(FLogicHeight / 2.0) + Half);
  glVertex2f(FLogicWidth - 1, FLogicHeight / 2.0 - 1.0 + Half);
  glVertex2f(0, -(FLogicHeight / 2.0) + Half);
  glVertex2f(FLogicWidth - 1, -(FLogicHeight / 2.0) + Half);
  glVertex2f(0, FLogicHeight / 2.0 - 1.0 + Half);
  glVertex2f(FLogicWidth - 1, FLogicHeight / 2.0 - 1.0 + Half);
  glColor4f(0, 0, 0, 0.5);
  glVertex2f(0, MaxV + Half);
  glVertex2f(FLogicWidth - 1, MaxV + Half);
  glColor4f(0, 0, 0, 0.5);
  glVertex2f(0, -Sum + Half);
  glVertex2f(FLogicWidth - 1, -Sum + Half);
  glEnd;
  FLine.Sub_00877624(rci);
  S := D7Format('   %s   [Max = %0.5f,  FPS = %0.5f]', [FCaption, (MaxV - 1.0) / Scale, 1.0 / ((Sum - 1.0) / Scale)]);
  Sub_0086B018(rci, FTextColor, 0, 0, S, -1, -1, nil);
  rci.GLStates.Sub_0088F148(Byte(20));
  rci.GLStates.Sub_0088F148(Byte(2));
end;

procedure Sub_005BB6A8(View: TObject);
begin
  TXPerfView(View).Sub_005BB6A8;
end;

function Sub_005BB6D4(View: TObject): Double;
begin
  Result := TXPerfView(View).Sub_005BB6D4;
end;

procedure Sub_005BB744(View: TObject; Value: Double);
begin
  TXPerfView(View).Sub_005BB744(Value);
end;

procedure Sub_005BB784(View: TObject; Value: Boolean);
begin
  TXPerfView(View).Sub_005BB784(Value);
end;

function Sub_005BBCC0(View: TObject; Index: Integer): Single;
begin
  Result := TXPerfView(View).Sub_005BBCC0(Index);
end;

initialization
  if not Sub_00891638(G00904368) then
    G00904368 := 1;

end.
