unit XPerformanceView;

interface

uses OSWState, Classes, OSWGui, OSWObjects, OSWScene, OSWMisc, OSWTexture;

type
  TXPerfStyle = (psFrame, psUser); // @size $01

  TXPerfView = class(TOSWBaseGuiTextControl) // @size $22C
  public
    FPerfStyle: TXPerfStyle; // @offset $210
    FGraph: TOSWLineBase; // @offset $214
    FSampleValues: array of Single; // @offset $218
    FNextSample: Integer; // @offset $21C
    FStartTime: Double; // @offset $220
    FVerticalScale: Single; // @offset $228
    constructor Create(AOwner: TComponent); override; // @addr $5BB564 @slot $2C
    destructor Destroy; override; // @addr $5BB630
    procedure DoProgress(const Times: TProgressTimes); override; // @addr $5BB660 @slot $30
    procedure SetLogicWidth(Value: Integer); override; // @addr $5BBC5C @slot $B0
    procedure BeginPerformance; // @addr $5BB6A8
    function EndPerformance: Double; // @addr $5BB6D4
    procedure SetUserPerformance(Value: Double); // @addr $5BB744
    procedure SetPerfLineStyle(Value: TOSWLineBase); // @unbound
    procedure SetPerfStyle(Value: TXPerfStyle); // @addr $5BB784
    procedure InternalRender(var RCI: TRenderContextInfo); override; // @addr $5BB7BC @slot $C8
    function GetPerformance(Index: Integer): Single; // @addr $5BBCC0
    property PerfStyle: TXPerfStyle read FPerfStyle write SetPerfStyle;
  end;

implementation

uses OSWCrossPlatform, SysUtils, OSWGeometry, OSWOpenGL;

var
  PerformanceFrequency: Int64; // @addr $904368

{ @routine $5BB564 TXPerfView_Create }
constructor TXPerfView.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FGraph := TOSWLineBase.Create(Self);
  FGraph.LineColor.SetColorComponent(3, 0.5);
  FTextVAlign := valTop;
  FTextHAlign := halLeft;
  FPositionX := 0;
  FPositionY := 0;
  SetLogicWidth(300);
  SetLogicHeight(100);
  FPerfStyle := psFrame;
  FVerticalScale := 15;
  FColor := OSWTexture.clrBlack;
end;
{ @end $5BB564 }

{ @routine $5BB630 TXPerfView_Destroy }
destructor TXPerfView.Destroy;
begin
  FGraph.Free;
  inherited Destroy;
end;
{ @end $5BB630 }

{ @routine $5BB660 TXPerfView_DoProgress }
procedure TXPerfView.DoProgress(const Times: TProgressTimes);
begin
  if FVisible then
  begin
    if FPerfStyle = psFrame then
    begin
      FSampleValues[FNextSample] := Times.DeltaTime;
      FNextSample := FNextSample + 1;
      if FNextSample >= FLogicWidth then
        FNextSample := 0;
    end;
    inherited DoProgress(Times);
  end;
end;
{ @end $5BB660 }

procedure TXPerfView.SetPerfLineStyle(Value: TOSWLineBase);
begin
  FGraph.Assign(Value);
end;

{ @routine $5BB6A8 TXPerfView_BeginPerformance }
procedure TXPerfView.BeginPerformance;
var
  Counter: Int64;
begin
  if FPerfStyle = psUser then
  begin
    OSWCrossPlatform.QueryPerformanceCounter(Counter);
    FStartTime := Counter / PerformanceFrequency;
  end;
end;
{ @end $5BB6A8 }

{ @routine $5BB6D4 TXPerfView_EndPerformance }
function TXPerfView.EndPerformance: Double;
var
  Counter: Int64;
begin
  if FPerfStyle = psUser then
  begin
    OSWCrossPlatform.QueryPerformanceCounter(Counter);
    Result := Counter / PerformanceFrequency - FStartTime;
    FSampleValues[FNextSample] := Result;
    FNextSample := FNextSample + 1;
    if FNextSample >= FLogicWidth then
      FNextSample := 0;
  end
  else
    Result := 0;
end;
{ @end $5BB6D4 }

{ @routine $5BB744 TXPerfView_SetUserPerformance }
procedure TXPerfView.SetUserPerformance(Value: Double);
begin
  if FPerfStyle = psUser then
  begin
    FSampleValues[FNextSample] := Value;
    FNextSample := FNextSample + 1;
    if FNextSample >= FLogicWidth then
      FNextSample := 0;
  end;
end;
{ @end $5BB744 }

{ @routine $5BB784 TXPerfView_SetPerfStyle }
procedure TXPerfView.SetPerfStyle(Value: TXPerfStyle);
var
  Index: Integer;
begin
  if Value <> FPerfStyle then
  begin
    FPerfStyle := Value;
    FNextSample := 0;
    for Index := 0 to FLogicWidth - 1 do
      FSampleValues[Index] := 0;
  end;
end;
{ @end $5BB784 }

{ @routine $5BB7BC TXPerfView_InternalRender }
procedure TXPerfView.InternalRender(var RCI: TRenderContextInfo);
var
  Caption: AnsiString;
  Index, Column: Integer;
  Sample, Scale, Highest, Sum, Middle: Single;
begin
  FGraph.SetupLineStyle(RCI);
  Middle := -FLogicHeight div 2;
  glBegin(1);
  Highest := 0;
  Sum := 0;
  Column := 0;
  Scale := FLogicHeight / 2 * FVerticalScale;
  for Index := FNextSample to FLogicWidth - 1 do
  begin
    Sample := FSampleValues[Index] * Scale + 1;
    if Sample > Highest then Highest := Sample;
    Sum := Sum + Sample;
    glVertex2f(Column, -Sample + Middle);
    glVertex2f(Column, Sample + Middle);
    Inc(Column);
  end;
  for Index := 0 to FNextSample - 1 do
  begin
    Sample := FSampleValues[Index] * Scale + 1;
    if Sample > Highest then Highest := Sample;
    Sum := Sum + Sample;
    glVertex2f(Column, -Sample + Middle);
    glVertex2f(Column, Sample + Middle);
    Inc(Column);
  end;
  Sum := Sum / FLogicWidth;
  glColor4f(0, 0, 0, 1);
  glVertex2f(0, -(FLogicHeight / 2) + Middle);
  glVertex2f(0, FLogicHeight / 2 - 1 + Middle);
  glVertex2f(FLogicWidth - 1, -(FLogicHeight / 2) + Middle);
  glVertex2f(FLogicWidth - 1, FLogicHeight / 2 - 1 + Middle);
  glVertex2f(0, -(FLogicHeight / 2) + Middle);
  glVertex2f(FLogicWidth - 1, -(FLogicHeight / 2) + Middle);
  glVertex2f(0, FLogicHeight / 2 - 1 + Middle);
  glVertex2f(FLogicWidth - 1, FLogicHeight / 2 - 1 + Middle);
  glColor4f(0, 0, 0, 0.5);
  glVertex2f(0, Highest + Middle);
  glVertex2f(FLogicWidth - 1, Highest + Middle);
  glColor4f(0, 0, 0, 0.5);
  glVertex2f(0, -Sum + Middle);
  glVertex2f(FLogicWidth - 1, -Sum + Middle);
  glEnd;
  FGraph.RestoreLineStyle(RCI);
  Caption := Format('   %s   [Max = %0.5f,  FPS = %0.5f]',
    [FText, (Highest - 1) / Scale, 1 / ((Sum - 1) / Scale)]);
  DoRenderTextA(RCI, 0, 0, FColor, Caption, -1, -1, nil);
  RCI.States.UnSetGLState(stTexture2D);
  RCI.States.UnSetGLState(stBlend);
end;
{ @end $5BB7BC }

{ @routine $5BBC5C TXPerfView_SetLogicWidth }
procedure TXPerfView.SetLogicWidth(Value: Integer);
var
  Index: Integer;
begin
  Index := Value;
  if Index < 10 then Index := 10;
  inherited SetLogicWidth(Index);
  SetLength(FSampleValues, FLogicWidth);
  FNextSample := 0;
  for Index := 0 to FLogicWidth - 1 do
    FSampleValues[Index] := 0;
end;
{ @end $5BBC5C }

{ @routine $5BBCC0 TXPerfView_GetPerformance }
function TXPerfView.GetPerformance(Index: Integer): Single;
var
  SampleIndex: Integer;
begin
  SampleIndex := FNextSample - ClampValue(Index, 0, FLogicWidth - 1) - 1;
  if SampleIndex < 0 then
    SampleIndex := SampleIndex + FLogicWidth;
  Result := FSampleValues[SampleIndex];
end;
{ @end $5BBCC0 }

// @unit-initialization $5BBD30
// @unit-finalization $5BBD00
initialization
  if not OSWCrossPlatform.QueryPerformanceFrequency(PerformanceFrequency) then
    PerformanceFrequency := 1;
end.
