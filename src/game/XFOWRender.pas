unit XFOWRender;

{$R-}{$Q-}

interface

uses OSWState, OSWVectorTypes, Classes, OSWScene, OSWPersistentClasses, OSWGeometry, OSWMisc,
  OSWVectorLists, dsBase, XMath, OSWTexture;

type
  PFowIntArray = ^TFowIntArray;
  TFowIntArray = array[0..$0FFFFFFF] of Integer;
  PFowSmallIntArray = ^TFowSmallIntArray;
  TFowSmallIntArray = array[0..$0FFFFFFF] of SmallInt;
  PFowSingleArray = ^TFowSingleArray;
  TFowSingleArray = array[0..$0FFFFFFF] of Single;
  PFowDoubleArray = ^TFowDoubleArray;
  TFowDoubleArray = array[0..$07FFFFFF] of Double;

  TLOSData = class;

  TLOSThread = class(TThread) // @size $44
  private
    FData: TLOSData; // @offset $40
  protected
    procedure Execute; override; // @unbound
  public
    constructor Create(Data: TLOSData); // @unbound
  end;

  TLOSInfo = class(TObject) // @size $20
  public
    FChangeTime: Double; // @offset $08
    FPendingVisibility: Integer; // @offset $10
    FSourceIndex: Integer; // @offset $14
    FVisibility: Integer; // @offset $18
    FEndIndex: Integer; // @offset $1C
    function Visible: Boolean; // @unbound
    function Alpha: Single; // @addr $761FE4
  end;
  PLOSInfoArray = ^TLOSInfoArray;
  TLOSInfoArray = array[0..0] of TLOSInfo;

  TLOSData = class(TObject) // @size $64
  public
    FCount: Integer; // @offset $04
    FWidth: Integer; // @offset $08
    FHeight: Integer; // @offset $0C
    FCells: PLOSInfoArray; // @offset $10
    FUpdatePhase: Integer; // @offset $14
    FUnknown18: array[0..1] of Int64; // @offset $18 (eight-byte aligned in the FPC class layout)
    FLastUpdateDuration: Double; // @offset $28
    FMeasureUpdateTime: Boolean; // @offset $30
    FOnThreadDone: TNotifyEvent; // @offset $38
    FPlayers: TPersistentObjectList; // @offset $40
    FObjects: TPersistentObjectList; // @offset $44
    FDovFunction: TDSFunction; // @offset $48
    FFOWDefDov: Integer; // @offset $4C
    FCurrentTime: Double; // @offset $50
    FSourcePlayerIndex: Integer; // @offset $58
    FSourceObjectIndex: Integer; // @offset $5C
    FFOWFillMaxNum: Integer; // @offset $60
  private
    FPendingVis: array of Integer;
    FSourceIdx: array of Integer;
    FSourceX: array of SmallInt;
    FSourceY: array of SmallInt;
    FVis: array of Integer;
    FChangeTimes: array of Double;
    FActiveMinX: Integer;
    FActiveMaxX: Integer;
    FActiveMinY: Integer;
    FActiveMaxY: Integer;
    FActiveValid: Boolean;
    FRunsValid: Boolean;
    FVisVersion: Cardinal;
    procedure RebuildRuns;
    procedure FillColFast(X, Y, OriginIndex, OriginVis: Integer);
    procedure SweepRows;
    procedure SweepCols;
  public
    constructor Create; // @addr $762150
    destructor Destroy; override; // @addr $7621C8
    function GetDOV(Obj: TObject): Integer; // @addr $762024
    function GetDOVName: AnsiString; // @addr $7620C4
    procedure SetDOVName(const Name: AnsiString); // @addr $7620EC
    procedure Clean; // @addr $762110
    procedure Capacity(Count: Integer); // @addr $762130
    procedure Size(Width, Height: Integer); // @addr $7622C4
    function GetAbs(X, Z: Single): TLOSInfo; // @addr $762324
    procedure FillCol(X, Y: Integer); // @addr $7623F0
    procedure Fill(MaxSources: Integer); // @addr $762590
    procedure Row(X, Y: Integer); // @addr $7628E4
    procedure Col(X, Y: Integer); // @addr $762A14
    function StepCalc: Boolean; // @addr $762C10
    procedure Assign(Source: TLOSData); // @addr $762210
    procedure FullCalc; // @addr $762B48
    function Find(X, Y: Integer): Integer; // @unbound
    function Get(X, Y: Integer): TLOSInfo; // @unbound
    procedure Put(X, Y, Visibility, SourceIndex: Integer); // @unbound
    procedure Clear; // @unbound
    procedure ThreadCalc; // @unbound
    procedure ThreadDone(Sender: TObject); // @unbound
  end;

  TFOWLerpInfo = class(TObject) // @size $1C
  public
    FChangeTime: Double; // @offset $08
    FCurrentFog: Single; // @offset $10
    FStartFog: Single; // @offset $14
    FTargetFog: Single; // @offset $18
  end;
  PFOWLerpInfoArray = ^TFOWLerpInfoArray;
  TFOWLerpInfoArray = array[0..0] of TFOWLerpInfo;

  TFOWLerpData = class(TObject) // @size $14
  public
    FCount: Integer; // @offset $04
    FWidth: Integer; // @offset $08
    FHeight: Integer; // @offset $0C
    FCells: PFOWLerpInfoArray; // @offset $10
  private
    FChangeTimes: array of Double;
    FCurrentFogs: array of Single;
    FStartFogs: array of Single;
    FTargetFogs: array of Single;
  public
    destructor Destroy; override; // @addr $762D50
    procedure Clean; // @addr $762D10
    procedure Capacity(Count: Integer); // @addr $762D30
    function Get(X, Y: Integer): TFOWLerpInfo; // @unbound
    procedure Put(X, Y: Integer; ChangeTime, Current, Start, Target: Single); // @unbound
    procedure Assign(Source: TFOWLerpData); // @addr $762D88
    procedure Size(Width, Height: Integer); // @addr $762DF8
  end;

  TOSWFOWRender = class(TOSWBaseSceneObject) // @size $120
  public
    FCurrentTime: Double; // @offset $A0
    FFOWLerpFactor: Single; // @offset $A8
    FFOWElevation: Single; // @offset $AC
    FFOWTextured: Boolean; // @offset $B0
    FFOWColor: TVector4f; // @offset $B4
    FBuildReady: Boolean; // @offset $C4
    FLineOfSight: TLOSData; // @offset $C8
    FLerpData: TFOWLerpData; // @offset $CC
    FVertices: TAffineVectorList; // @offset $D0
    FTexCoords: TTexPointList; // @offset $D4
    FColors: TVectorList; // @offset $D8
    FIndices: TIntegerList; // @offset $DC
    FVisibleQuad: TQuad; // @offset $E0
    FFOWDateTime: Boolean; // @offset $110
    FPCFSmooth: Boolean; // @offset $111
    FPCFFactor: Single; // @offset $114
    FAASmooth: Boolean; // @offset $118
    FAAFactor: Single; // @offset $11C
  private
    FLastFirstCol: Integer;
    FLastFirstRow: Integer;
    FLastLastCol: Integer;
    FLastLastRow: Integer;
    FLastMapWidth: Integer;
    FLastMapHeight: Integer;
    FLastGridWidth: Integer;
    FLastGridHeight: Integer;
    FLastElevation: Single;
    FLastTextured: Boolean;
    FLastFOWColor: TVector4f;
    FLastPCFSmooth: Boolean;
    FLastPCFFactor: Single;
    FLastAASmooth: Boolean;
    FLastAAFactor: Single;
    FLastMeshVisVersion: Cardinal;
    FIndicesBuiltTiles: Integer;
    FTexCoordsBuiltTiles: Integer;
    FColorsRGBBuiltTiles: Integer;
    FMeshValid: Boolean;
    FMeshDirty: Boolean;
    FHasActiveLerps: Boolean;
    FLastAlphaBuildTime: Double;
    FLastStepTime: Double;
    {$IFDEF FPC}{$IFNDEF LINUX}
    FVboPos: Cardinal;
    FVboCol: Cardinal;
    FVboTex: Cardinal;
    FIbo: Cardinal;
    FVboDirty: Boolean;
    FVboLastCtx: Pointer;
    procedure ReleaseFowVBOs;
    {$ENDIF}{$ENDIF}
    procedure InvalidateMesh;
  public
    constructor Create(AOwner: TComponent); override; // @addr $762E58 @slot $2C
    destructor Destroy; override; // @addr $762F1C
    procedure Size(Width, Height: Integer); // @addr $764498
    procedure Prepare; // @addr $7644CC
    procedure BuildFull; // @addr $763070
    procedure BuildMesh; // @addr $763080
    procedure BuildList(var RCI: TRenderContextInfo); override; // @addr $764144 @slot $90
    procedure Assign(Source: TPersistent); override; // @addr $763044 @slot $08
    procedure AssignData(Source: TPersistent); // @addr $762F84
    procedure DoProgress(const Times: TProgressTimes); override; // @addr $76441C @slot $30
    function CanCullShrouded: Boolean;
    function IsWorldRectFullyShrouded(MinX, MinZ, MaxX, MaxZ: Single): Boolean;
  end;

implementation

uses OSWCrossPlatform, XDMScript, XProject, XPlayer, XViewFrustum, OSWOpenGL{$IFDEF CPUX86_64}, XScriptHandleTable{$ENDIF};

{$IFDEF FPC}{$IFNDEF LINUX}
function FowWglGetCurrentContext: Pointer; stdcall; external 'opengl32.dll' name 'wglGetCurrentContext';
{$ENDIF}{$ENDIF}

const
  FOW_DIST_LUT_MAX = 64;

var
  gFowDistLUT: array[0..FOW_DIST_LUT_MAX, 0..FOW_DIST_LUT_MAX] of Byte;
  gFowDistLUTReady: Boolean = False;

procedure InitFowDistLUT;
var
  DX, DY: Integer;
begin
  if gFowDistLUTReady then Exit;
  for DY := 0 to FOW_DIST_LUT_MAX do
    for DX := 0 to FOW_DIST_LUT_MAX do
      gFowDistLUT[DY, DX] := Byte(Round(Sqrt(DX * DX + DY * DY)));
  gFowDistLUTReady := True;
end;

procedure TLOSThread.Execute;
begin
  FData.FullCalc;
end;

constructor TLOSThread.Create(Data: TLOSData);
begin
  FData := Data;
  OnTerminate := FData.ThreadDone;
  FreeOnTerminate := True;
  inherited Create(False);
end;

{ @routine $761FE4 TLOSInfo_Alpha }
function TLOSInfo.Alpha: Single;
begin
  if FVisibility > 0 then
    Result := 0
  else
    Result := 1;
end;
{ @end $761FE4 }

function TLOSInfo.Visible: Boolean;
begin
  Result := FVisibility > 0;
end;

{ @routine $762024 TLOSData_GetDOV }
function TLOSData.GetDOV(Obj: TObject): Integer;
var
  Arguments: array[0..1] of Pointer;
begin
  if (FDovFunction <> nil) and (FDovFunction.Address <> nil) then
  begin
    Result := 0;
    Arguments[0] := @Result;
    {$IFDEF CPUX86_64}
    Arguments[1] := Pointer(PtrInt(ScriptObjToHandle(Obj)));
    {$ELSE}
    Arguments[1] := Obj;
    {$ENDIF}
    CallScriptProc(PtrInt(FDovFunction.Address), Arguments);
  end
  else
    Result := FFOWDefDov;
end;
{ @end $762024 }

{ @routine $7620C4 TLOSData_GetDOVName }
function TLOSData.GetDOVName: AnsiString;
begin
  if FDovFunction <> nil then
    Result := FDovFunction.Name
  else
    Result := '';
end;
{ @end $7620C4 }

{ @routine $7620EC TLOSData_SetDOVName }
procedure TLOSData.SetDOVName(const Name: AnsiString);
begin
  if Name <> '' then
    FDovFunction := DMScript.GetFunction(Name)
  else
    FDovFunction := nil;
end;
{ @end $7620EC }

{ @routine $762110 TLOSData_Clean }
procedure TLOSData.Clean;
var
  I: Integer;
begin
  I := FCount - 1;
  while I >= 0 do
  begin
    FCells^[I].Free;
    Dec(I);
  end;
end;
{ @end $762110 }

{ @routine $762130 TLOSData_Capacity }
procedure TLOSData.Capacity(Count: Integer);
begin
  if FCount <> Count then
  begin
    ReallocMem(FCells, Count * SizeOf(Pointer));
    FCount := Count;
    SetLength(FPendingVis, Count);
    SetLength(FSourceIdx, Count);
    SetLength(FSourceX, Count);
    SetLength(FSourceY, Count);
    SetLength(FVis, Count);
    SetLength(FChangeTimes, Count);
    if Count > 0 then
    begin
      FillChar(FPendingVis[0], Count * SizeOf(Integer), 0);
      FillChar(FSourceIdx[0], Count * SizeOf(Integer), 0);
      FillChar(FSourceX[0], Count * SizeOf(SmallInt), 0);
      FillChar(FSourceY[0], Count * SizeOf(SmallInt), 0);
      FillChar(FVis[0], Count * SizeOf(Integer), 0);
      FillChar(FChangeTimes[0], Count * SizeOf(Double), 0);
    end;
    FActiveValid := False;
    FRunsValid := False;
  end;
end;
{ @end $762130 }

{ @routine $762150 TLOSData_Create }
constructor TLOSData.Create;
begin
  InitFowDistLUT;
  FFOWDefDov := 1;
  FPlayers := TPersistentObjectList.Create;
  FPlayers.ReleaseStorageOnClear := False;
  FObjects := TPersistentObjectList.Create;
  FObjects.ReleaseStorageOnClear := False;
  FFOWFillMaxNum := 1000;
  Size(32, 32);
end;
{ @end $762150 }

{ @routine $7621C8 TLOSData_Destroy }
destructor TLOSData.Destroy;
begin
  Clean;
  Capacity(0);
  FPlayers.Free;
  FObjects.Free;
  inherited Destroy;
end;
{ @end $7621C8 }

{ @routine $762210 TLOSData_Assign }
procedure TLOSData.Assign(Source: TLOSData);
var
  I, SrcIdx: Integer;
begin
  if Source = nil then Exit;
  Size(Source.FWidth, Source.FHeight);
  for I := 0 to Source.FCount - 1 do
  begin
    FCells^[I].FChangeTime := Source.FCells^[I].FChangeTime;
    FCells^[I].FPendingVisibility := Source.FCells^[I].FPendingVisibility;
    FCells^[I].FSourceIndex := Source.FCells^[I].FSourceIndex;
    FCells^[I].FVisibility := Source.FCells^[I].FVisibility;
    FCells^[I].FEndIndex := Source.FCells^[I].FEndIndex;
    FChangeTimes[I] := Source.FChangeTimes[I];
    FPendingVis[I] := Source.FPendingVis[I];
    SrcIdx := Source.FSourceIdx[I];
    FSourceIdx[I] := SrcIdx;
    FSourceX[I] := Source.FSourceX[I];
    FSourceY[I] := Source.FSourceY[I];
    FVis[I] := Source.FVis[I];
  end;
  FActiveMinX := 0;
  FActiveMaxX := FWidth - 1;
  FActiveMinY := 0;
  FActiveMaxY := FHeight - 1;
  FActiveValid := FCount > 0;
  FRunsValid := False;
  Inc(FVisVersion);
  FOnThreadDone := Source.FOnThreadDone;
  FDovFunction := Source.FDovFunction;
  FFOWDefDov := Source.FFOWDefDov;
  FFOWFillMaxNum := Source.FFOWFillMaxNum;
  FPlayers.Assign(Source.FPlayers);
  FObjects.Assign(Source.FObjects);
end;
{ @end $762210 }

{ @routine $7622C4 TLOSData_Size }
procedure TLOSData.Size(Width, Height: Integer);
var
  I: Integer;
begin
  if (Width <> FWidth) or (Height <> FHeight) then
  begin
    Clean;
    Capacity(Width * Height);
    for I := 0 to FCount - 1 do
      FCells^[I] := TLOSInfo.Create;
    FWidth := Width;
    FHeight := Height;
    FActiveValid := False;
    FRunsValid := False;
    Inc(FVisVersion);
  end;
end;
{ @end $7622C4 }

function TLOSData.Get(X, Y: Integer): TLOSInfo;
begin
  Result := FCells^[Y * FWidth + X];
end;

{ @routine $762324 TLOSData_GetAbs }
function TLOSData.GetAbs(X, Z: Single): TLOSInfo;
var
  HalfWidth, HalfHeight, CellX, CellY: Integer;
  CellWidth, CellHeight: Single;
begin
  HalfWidth := gProject.GetMapWidth div 2;
  HalfHeight := gProject.GetMapHeight div 2;
  CellWidth := gProject.GetMapWidth / FWidth;
  CellHeight := gProject.GetMapHeight / FHeight;
  CellX := OSWGeometry.Floor((HalfWidth + X) / CellWidth);
  CellY := OSWGeometry.Floor((HalfHeight + Z) / CellHeight);
  if (CellX >= 0) and (CellX < FWidth) and (CellY >= 0) and (CellY < FHeight) then
    Result := FCells^[CellX + FWidth * CellY]
  else
    Result := nil;
end;
{ @end $762324 }

procedure TLOSData.Put(X, Y, Visibility, SourceIndex: Integer);
var
  Idx: Integer;
begin
  Idx := Y * FWidth + X;
  with FCells^[Idx] do
  begin
    FPendingVisibility := Visibility;
    FSourceIndex := SourceIndex;
  end;
  FPendingVis[Idx] := Visibility;
  FSourceIdx[Idx] := SourceIndex;
  if FWidth > 0 then
  begin
    FSourceX[Idx] := SmallInt(SourceIndex mod FWidth);
    FSourceY[Idx] := SmallInt(SourceIndex div FWidth);
  end;
  if Visibility > 0 then
  begin
    if not FActiveValid then
    begin
      FActiveMinX := X - Visibility;
      FActiveMaxX := X + Visibility;
      FActiveMinY := Y - Visibility;
      FActiveMaxY := Y + Visibility;
      FActiveValid := True;
    end
    else
    begin
      if X - Visibility < FActiveMinX then FActiveMinX := X - Visibility;
      if X + Visibility > FActiveMaxX then FActiveMaxX := X + Visibility;
      if Y - Visibility < FActiveMinY then FActiveMinY := Y - Visibility;
      if Y + Visibility > FActiveMaxY then FActiveMaxY := Y + Visibility;
    end;
  end;
end;

procedure TLOSData.Clear;
var
  I: Integer;
  Cell: TLOSInfo;
begin
  if FCount > 0 then
  begin
    FillChar(FPendingVis[0], FCount * SizeOf(Integer), 0);
    FillChar(FSourceIdx[0], FCount * SizeOf(Integer), 0);
    FillChar(FSourceX[0], FCount * SizeOf(SmallInt), 0);
    FillChar(FSourceY[0], FCount * SizeOf(SmallInt), 0);
    FillChar(FVis[0], FCount * SizeOf(Integer), 0);
    FillChar(FChangeTimes[0], FCount * SizeOf(Double), 0);
    for I := 0 to FCount - 1 do
    begin
      Cell := FCells^[I];
      Cell.FChangeTime := 0;
      Cell.FPendingVisibility := 0;
      Cell.FSourceIndex := 0;
      Cell.FVisibility := 0;
      Cell.FEndIndex := 0;
    end;
  end;
  FActiveValid := False;
  FRunsValid := False;
  Inc(FVisVersion);
end;

procedure TLOSData.RebuildRuns;
var
  X, Y, W, H, RowBase, RunStart, Idx: Integer;
  RunVis, CellVis: Boolean;
  PVis: PFowIntArray;
  Cells: PLOSInfoArray;
begin
  W := FWidth;
  H := FHeight;
  if (W <= 0) or (H <= 0) or (FCount <= 0) then Exit;
  PVis := PFowIntArray(@FVis[0]);
  Cells := FCells;
  for Y := 0 to H - 1 do
  begin
    RowBase := Y * W;
    RunStart := RowBase;
    RunVis := PVis^[RowBase] > 0;
    for X := 1 to W - 1 do
    begin
      Idx := RowBase + X;
      CellVis := PVis^[Idx] > 0;
      if CellVis <> RunVis then
      begin
        Cells^[RunStart].FEndIndex := Idx - 1;
        RunStart := Idx;
        RunVis := CellVis;
      end;
    end;
    Cells^[RunStart].FEndIndex := RowBase + W - 1;
  end;
  FRunsValid := True;
end;

procedure TLOSData.FillColFast(X, Y, OriginIndex, OriginVis: Integer);
var
  W, H, MaxSteps, Step, PrevVis, NewVis, AdjIdx: Integer;
  PPend, PSrcIdx: PFowIntArray;
  PSrcX, PSrcY: PFowSmallIntArray;
  SX, SY: SmallInt;
begin
  if OriginVis <= 0 then Exit;
  W := FWidth;
  H := FHeight;
  PPend := PFowIntArray(@FPendingVis[0]);
  PSrcIdx := PFowIntArray(@FSourceIdx[0]);
  PSrcX := PFowSmallIntArray(@FSourceX[0]);
  PSrcY := PFowSmallIntArray(@FSourceY[0]);
  SX := SmallInt(X);
  SY := SmallInt(Y);

  if not FActiveValid then
  begin
    FActiveMinX := X - OriginVis;
    FActiveMaxX := X + OriginVis;
    FActiveMinY := Y - OriginVis;
    FActiveMaxY := Y + OriginVis;
    FActiveValid := True;
  end
  else
  begin
    if X - OriginVis < FActiveMinX then FActiveMinX := X - OriginVis;
    if X + OriginVis > FActiveMaxX then FActiveMaxX := X + OriginVis;
    if Y - OriginVis < FActiveMinY then FActiveMinY := Y - OriginVis;
    if Y + OriginVis > FActiveMaxY then FActiveMaxY := Y + OriginVis;
  end;

  MaxSteps := H - 1 - Y;
  if OriginVis < MaxSteps then MaxSteps := OriginVis;
  PrevVis := OriginVis;
  AdjIdx := OriginIndex + W;
  for Step := 1 to MaxSteps do
  begin
    if PrevVis <= PPend^[AdjIdx] then Break;
    NewVis := OriginVis - Step;
    PSrcIdx^[AdjIdx] := OriginIndex;
    PSrcX^[AdjIdx] := SX;
    PSrcY^[AdjIdx] := SY;
    PPend^[AdjIdx] := NewVis;
    PrevVis := NewVis;
    Inc(AdjIdx, W);
  end;

  MaxSteps := Y;
  if OriginVis < MaxSteps then MaxSteps := OriginVis;
  PrevVis := OriginVis;
  AdjIdx := OriginIndex - W;
  for Step := 1 to MaxSteps do
  begin
    if PrevVis <= PPend^[AdjIdx] then Break;
    NewVis := OriginVis - Step;
    PSrcIdx^[AdjIdx] := OriginIndex;
    PSrcX^[AdjIdx] := SX;
    PSrcY^[AdjIdx] := SY;
    PPend^[AdjIdx] := NewVis;
    PrevVis := NewVis;
    Dec(AdjIdx, W);
  end;
end;

{ @routine $7623F0 TLOSData_FillCol }
procedure TLOSData.FillCol(X, Y: Integer);
var
  OriginIndex: Integer;
begin
  if (FCount <= 0) or (FWidth <= 0) or (FHeight <= 0) then Exit;
  OriginIndex := X + FWidth * Y;
  FillColFast(X, Y, OriginIndex, FPendingVis[OriginIndex]);
end;
{ @end $7623F0 }

{ @routine $762590 TLOSData_Fill }
procedure TLOSData.Fill(MaxSources: Integer);
var
  AnyVisChanged, AnyBinaryChanged: Boolean;
  Player: TXPlayer;
  InvCellWidth, InvCellHeight, FX, FY, CurTime: Double;
  MapW, MapH, HalfWidth, HalfHeight, Visited, Depth: Integer;
  W, H, I, J, X, Y, Index, ObjCount, OldVis, NewVis: Integer;
  Obj: TOSWBaseSceneObject;
  Cell: TLOSInfo;
  PVis, PPend, PSrcIdx: PFowIntArray;
  PSrcX, PSrcY: PFowSmallIntArray;
  PCTime: PFowDoubleArray;
  Cells: PLOSInfoArray;
begin
  if (FSourcePlayerIndex = 0) and (FSourceObjectIndex = 0) and (FCount > 0) then
  begin
    PVis := PFowIntArray(@FVis[0]);
    PPend := PFowIntArray(@FPendingVis[0]);
    PCTime := PFowDoubleArray(@FChangeTimes[0]);
    Cells := FCells;
    CurTime := FCurrentTime;
    AnyVisChanged := False;
    AnyBinaryChanged := False;
    for I := 0 to FCount - 1 do
    begin
      NewVis := PPend^[I];
      OldVis := PVis^[I];
      if OldVis <> NewVis then
      begin
        PVis^[I] := NewVis;
        PCTime^[I] := CurTime;
        Cell := Cells^[I];
        Cell.FVisibility := NewVis;
        Cell.FChangeTime := CurTime;
        AnyVisChanged := True;
        if (OldVis > 0) <> (NewVis > 0) then
          AnyBinaryChanged := True;
      end;
      if NewVis <> 0 then
        PPend^[I] := 0;
    end;
    if AnyVisChanged then
      Inc(FVisVersion);
    if AnyBinaryChanged or (not FRunsValid) then
      RebuildRuns;
    FActiveValid := False;
  end;

  Visited := 0;
  W := FWidth;
  H := FHeight;
  MapW := gProject.GetMapWidth;
  MapH := gProject.GetMapHeight;
  if (W <= 0) or (H <= 0) or (FCount <= 0) or (MapW <= 0) or (MapH <= 0) then
  begin
    FSourcePlayerIndex := 0;
    FSourceObjectIndex := 0;
    Exit;
  end;
  HalfWidth := MapW div 2;
  HalfHeight := MapH div 2;
  InvCellWidth := W / MapW;
  InvCellHeight := H / MapH;
  PPend := PFowIntArray(@FPendingVis[0]);
  PSrcIdx := PFowIntArray(@FSourceIdx[0]);
  PSrcX := PFowSmallIntArray(@FSourceX[0]);
  PSrcY := PFowSmallIntArray(@FSourceY[0]);

  for I := FSourcePlayerIndex to FPlayers.Count - 1 do
  begin
    Player := TXPlayer(FPlayers.List^[I]);
    if Player = nil then Continue;
    ObjCount := Player.CountOfGameObject;
    for J := FSourceObjectIndex to ObjCount - 1 do
    begin
      Inc(Visited);
      if Visited > MaxSources then
      begin
        FSourceObjectIndex := J;
        FSourcePlayerIndex := I;
        Exit;
      end;
      Obj := TOSWBaseSceneObject(Player.GetGameObject(J));
      if Obj = nil then Continue;
      FX := (HalfWidth + Obj.FPosition.FCoords[0]) * InvCellWidth;
      FY := (HalfHeight + Obj.FPosition.FCoords[2]) * InvCellHeight;
      if (FX >= 0.0) and (FX < W) and (FY >= 0.0) and (FY < H) then
      begin
        X := Trunc(FX);
        Y := Trunc(FY);
        if (X >= 0) and (X < W) and (Y >= 0) and (Y < H) then
        begin
          Depth := GetDOV(Obj);
          Index := X + W * Y;
          if PPend^[Index] < Depth then
          begin
            PPend^[Index] := Depth;
            PSrcIdx^[Index] := Index;
            PSrcX^[Index] := SmallInt(X);
            PSrcY^[Index] := SmallInt(Y);
            FillColFast(X, Y, Index, Depth);
          end;
        end;
      end;
    end;
    FSourceObjectIndex := 0;
  end;

  ObjCount := FObjects.Count;
  for I := FSourceObjectIndex to ObjCount - 1 do
  begin
    Inc(Visited);
    if Visited > MaxSources then
    begin
      FSourceObjectIndex := I;
      FSourcePlayerIndex := FPlayers.Count;
      Exit;
    end;
    Obj := TOSWBaseSceneObject(FObjects.List^[I]);
    if Obj = nil then Continue;
    FX := (HalfWidth + Obj.FPosition.FCoords[0]) * InvCellWidth;
    FY := (HalfHeight + Obj.FPosition.FCoords[2]) * InvCellHeight;
    if (FX >= 0.0) and (FX < W) and (FY >= 0.0) and (FY < H) then
    begin
      X := Trunc(FX);
      Y := Trunc(FY);
      if (X >= 0) and (X < W) and (Y >= 0) and (Y < H) then
      begin
        Depth := GetDOV(Obj);
        Index := X + W * Y;
        if PPend^[Index] < Depth then
        begin
          PPend^[Index] := Depth;
          PSrcIdx^[Index] := Index;
          PSrcX^[Index] := SmallInt(X);
          PSrcY^[Index] := SmallInt(Y);
          FillColFast(X, Y, Index, Depth);
        end;
      end;
    end;
  end;
  FSourcePlayerIndex := 0;
  FSourceObjectIndex := 0;
end;
{ @end $762590 }

procedure TLOSData.SweepRows;
var
  W, H, MinX, MaxX, MinY, MaxY, X, Y, RowBase, CurIdx, AdjIdx, SrcIdx: Integer;
  CurVis, AdjVis, SrcVis, DX, DY, Dist, NewVis: Integer;
  SX, SY: SmallInt;
  PPend, PSrcIdx: PFowIntArray;
  PSrcX, PSrcY: PFowSmallIntArray;
begin
  W := FWidth;
  H := FHeight;
  if (not FActiveValid) or (W <= 1) or (H <= 0) or (FCount <= 0) then Exit;
  MinX := FActiveMinX;
  if MinX < 0 then MinX := 0;
  MaxX := FActiveMaxX;
  if MaxX >= W then MaxX := W - 1;
  MinY := FActiveMinY;
  if MinY < 0 then MinY := 0;
  MaxY := FActiveMaxY;
  if MaxY >= H then MaxY := H - 1;
  if (MinX >= MaxX) or (MinY > MaxY) then Exit;

  PPend := PFowIntArray(@FPendingVis[0]);
  PSrcIdx := PFowIntArray(@FSourceIdx[0]);
  PSrcX := PFowSmallIntArray(@FSourceX[0]);
  PSrcY := PFowSmallIntArray(@FSourceY[0]);

  for Y := MinY to MaxY do
  begin
    RowBase := Y * W;

    CurIdx := RowBase + MinX;
    CurVis := PPend^[CurIdx];
    for X := MinX to MaxX - 1 do
    begin
      AdjIdx := CurIdx + 1;
      AdjVis := PPend^[AdjIdx];
      if CurVis > AdjVis then
      begin
        SrcIdx := PSrcIdx^[CurIdx];
        SX := PSrcX^[CurIdx];
        SY := PSrcY^[CurIdx];
        SrcVis := PPend^[SrcIdx];
        DX := SX - (X + 1);
        if DX < 0 then DX := -DX;
        DY := SY - Y;
        if DY < 0 then DY := -DY;
        if (DX <= FOW_DIST_LUT_MAX) and (DY <= FOW_DIST_LUT_MAX) then
          Dist := gFowDistLUT[DY, DX]
        else
          Dist := Round(Sqrt(1.0 * DX * DX + 1.0 * DY * DY));
        NewVis := SrcVis - Dist;
        if NewVis < 0 then NewVis := 0;
        PSrcIdx^[AdjIdx] := SrcIdx;
        PSrcX^[AdjIdx] := SX;
        PSrcY^[AdjIdx] := SY;
        PPend^[AdjIdx] := NewVis;
        CurVis := NewVis;
      end
      else
        CurVis := AdjVis;
      CurIdx := AdjIdx;
    end;

    CurIdx := RowBase + MaxX;
    CurVis := PPend^[CurIdx];
    for X := MaxX downto MinX + 1 do
    begin
      AdjIdx := CurIdx - 1;
      AdjVis := PPend^[AdjIdx];
      if CurVis > AdjVis then
      begin
        SrcIdx := PSrcIdx^[CurIdx];
        SX := PSrcX^[CurIdx];
        SY := PSrcY^[CurIdx];
        SrcVis := PPend^[SrcIdx];
        DX := SX - (X - 1);
        if DX < 0 then DX := -DX;
        DY := SY - Y;
        if DY < 0 then DY := -DY;
        if (DX <= FOW_DIST_LUT_MAX) and (DY <= FOW_DIST_LUT_MAX) then
          Dist := gFowDistLUT[DY, DX]
        else
          Dist := Round(Sqrt(1.0 * DX * DX + 1.0 * DY * DY));
        NewVis := SrcVis - Dist;
        if NewVis < 0 then NewVis := 0;
        PSrcIdx^[AdjIdx] := SrcIdx;
        PSrcX^[AdjIdx] := SX;
        PSrcY^[AdjIdx] := SY;
        PPend^[AdjIdx] := NewVis;
        CurVis := NewVis;
      end
      else
        CurVis := AdjVis;
      CurIdx := AdjIdx;
    end;
  end;
end;

procedure TLOSData.SweepCols;
var
  W, H, MinX, MaxX, MinY, MaxY, X, Y, RowBase, AdjRowBase, CurIdx, AdjIdx, SrcIdx: Integer;
  CurVis, AdjVis, SrcVis, DX, DY, Dist, NewVis, AdjY: Integer;
  SX, SY: SmallInt;
  PPend, PSrcIdx: PFowIntArray;
  PSrcX, PSrcY: PFowSmallIntArray;
begin
  W := FWidth;
  H := FHeight;
  if (not FActiveValid) or (W <= 0) or (H <= 1) or (FCount <= 0) then Exit;
  MinX := FActiveMinX;
  if MinX < 0 then MinX := 0;
  MaxX := FActiveMaxX;
  if MaxX >= W then MaxX := W - 1;
  MinY := FActiveMinY;
  if MinY < 0 then MinY := 0;
  MaxY := FActiveMaxY;
  if MaxY >= H then MaxY := H - 1;
  if (MinX > MaxX) or (MinY >= MaxY) then Exit;

  PPend := PFowIntArray(@FPendingVis[0]);
  PSrcIdx := PFowIntArray(@FSourceIdx[0]);
  PSrcX := PFowSmallIntArray(@FSourceX[0]);
  PSrcY := PFowSmallIntArray(@FSourceY[0]);

  for Y := MinY to MaxY - 1 do
  begin
    RowBase := Y * W;
    AdjRowBase := RowBase + W;
    AdjY := Y + 1;
    for X := MinX to MaxX do
    begin
      CurIdx := RowBase + X;
      CurVis := PPend^[CurIdx];
      AdjIdx := AdjRowBase + X;
      AdjVis := PPend^[AdjIdx];
      if CurVis > AdjVis then
      begin
        SrcIdx := PSrcIdx^[CurIdx];
        SX := PSrcX^[CurIdx];
        SY := PSrcY^[CurIdx];
        SrcVis := PPend^[SrcIdx];
        DX := SX - X;
        if DX < 0 then DX := -DX;
        DY := SY - AdjY;
        if DY < 0 then DY := -DY;
        if (DX <= FOW_DIST_LUT_MAX) and (DY <= FOW_DIST_LUT_MAX) then
          Dist := gFowDistLUT[DY, DX]
        else
          Dist := Round(Sqrt(1.0 * DX * DX + 1.0 * DY * DY));
        NewVis := SrcVis - Dist;
        if NewVis < 0 then NewVis := 0;
        PSrcIdx^[AdjIdx] := SrcIdx;
        PSrcX^[AdjIdx] := SX;
        PSrcY^[AdjIdx] := SY;
        PPend^[AdjIdx] := NewVis;
      end;
    end;
  end;

  for Y := MaxY downto MinY + 1 do
  begin
    RowBase := Y * W;
    AdjRowBase := RowBase - W;
    AdjY := Y - 1;
    for X := MinX to MaxX do
    begin
      CurIdx := RowBase + X;
      CurVis := PPend^[CurIdx];
      AdjIdx := AdjRowBase + X;
      AdjVis := PPend^[AdjIdx];
      if CurVis > AdjVis then
      begin
        SrcIdx := PSrcIdx^[CurIdx];
        SX := PSrcX^[CurIdx];
        SY := PSrcY^[CurIdx];
        SrcVis := PPend^[SrcIdx];
        DX := SX - X;
        if DX < 0 then DX := -DX;
        DY := SY - AdjY;
        if DY < 0 then DY := -DY;
        if (DX <= FOW_DIST_LUT_MAX) and (DY <= FOW_DIST_LUT_MAX) then
          Dist := gFowDistLUT[DY, DX]
        else
          Dist := Round(Sqrt(1.0 * DX * DX + 1.0 * DY * DY));
        NewVis := SrcVis - Dist;
        if NewVis < 0 then NewVis := 0;
        PSrcIdx^[AdjIdx] := SrcIdx;
        PSrcX^[AdjIdx] := SX;
        PSrcY^[AdjIdx] := SY;
        PPend^[AdjIdx] := NewVis;
      end;
    end;
  end;
end;

{ @routine $7628E4 TLOSData_Row }
procedure TLOSData.Row(X, Y: Integer);
var
  W, CurrentIndex, AdjacentIndex, SrcIdx, DX, DY, Dist, NewVis, AdjX: Integer;
  SX, SY: SmallInt;
  PPend, PSrcIdx: PFowIntArray;
  PSrcX, PSrcY: PFowSmallIntArray;
begin
  W := FWidth;
  if (X > W - 2) or (FCount <= 0) then Exit;
  PPend := PFowIntArray(@FPendingVis[0]);
  PSrcIdx := PFowIntArray(@FSourceIdx[0]);
  PSrcX := PFowSmallIntArray(@FSourceX[0]);
  PSrcY := PFowSmallIntArray(@FSourceY[0]);

  CurrentIndex := W * Y + X;
  AdjacentIndex := CurrentIndex + 1;
  if PPend^[CurrentIndex] > PPend^[AdjacentIndex] then
  begin
    SrcIdx := PSrcIdx^[CurrentIndex];
    SX := PSrcX^[CurrentIndex];
    SY := PSrcY^[CurrentIndex];
    DX := SX - (X + 1);
    if DX < 0 then DX := -DX;
    DY := SY - Y;
    if DY < 0 then DY := -DY;
    if (DX <= FOW_DIST_LUT_MAX) and (DY <= FOW_DIST_LUT_MAX) then
      Dist := gFowDistLUT[DY, DX]
    else
      Dist := Round(Sqrt(1.0 * DX * DX + 1.0 * DY * DY));
    NewVis := PPend^[SrcIdx] - Dist;
    if NewVis < 0 then NewVis := 0;
    PSrcIdx^[AdjacentIndex] := SrcIdx;
    PSrcX^[AdjacentIndex] := SX;
    PSrcY^[AdjacentIndex] := SY;
    PPend^[AdjacentIndex] := NewVis;
  end;

  AdjX := W - X - 2;
  CurrentIndex := W * Y + (AdjX + 1);
  AdjacentIndex := CurrentIndex - 1;
  if PPend^[CurrentIndex] > PPend^[AdjacentIndex] then
  begin
    SrcIdx := PSrcIdx^[CurrentIndex];
    SX := PSrcX^[CurrentIndex];
    SY := PSrcY^[CurrentIndex];
    DX := SX - AdjX;
    if DX < 0 then DX := -DX;
    DY := SY - Y;
    if DY < 0 then DY := -DY;
    if (DX <= FOW_DIST_LUT_MAX) and (DY <= FOW_DIST_LUT_MAX) then
      Dist := gFowDistLUT[DY, DX]
    else
      Dist := Round(Sqrt(1.0 * DX * DX + 1.0 * DY * DY));
    NewVis := PPend^[SrcIdx] - Dist;
    if NewVis < 0 then NewVis := 0;
    PSrcIdx^[AdjacentIndex] := SrcIdx;
    PSrcX^[AdjacentIndex] := SX;
    PSrcY^[AdjacentIndex] := SY;
    PPend^[AdjacentIndex] := NewVis;
  end;
end;
{ @end $7628E4 }

{ @routine $762A14 TLOSData_Col }
procedure TLOSData.Col(X, Y: Integer);
var
  W, H, CurrentIndex, AdjacentIndex, SrcIdx, DX, DY, Dist, NewVis, AdjY: Integer;
  SX, SY: SmallInt;
  PPend, PSrcIdx: PFowIntArray;
  PSrcX, PSrcY: PFowSmallIntArray;
begin
  H := FHeight;
  if (Y > H - 2) or (FCount <= 0) then Exit;
  W := FWidth;
  PPend := PFowIntArray(@FPendingVis[0]);
  PSrcIdx := PFowIntArray(@FSourceIdx[0]);
  PSrcX := PFowSmallIntArray(@FSourceX[0]);
  PSrcY := PFowSmallIntArray(@FSourceY[0]);

  CurrentIndex := X + W * Y;
  AdjacentIndex := CurrentIndex + W;
  if PPend^[CurrentIndex] > PPend^[AdjacentIndex] then
  begin
    SrcIdx := PSrcIdx^[CurrentIndex];
    SX := PSrcX^[CurrentIndex];
    SY := PSrcY^[CurrentIndex];
    DX := SX - X;
    if DX < 0 then DX := -DX;
    DY := SY - (Y + 1);
    if DY < 0 then DY := -DY;
    if (DX <= FOW_DIST_LUT_MAX) and (DY <= FOW_DIST_LUT_MAX) then
      Dist := gFowDistLUT[DY, DX]
    else
      Dist := Round(Sqrt(1.0 * DX * DX + 1.0 * DY * DY));
    NewVis := PPend^[SrcIdx] - Dist;
    if NewVis < 0 then NewVis := 0;
    PSrcIdx^[AdjacentIndex] := SrcIdx;
    PSrcX^[AdjacentIndex] := SX;
    PSrcY^[AdjacentIndex] := SY;
    PPend^[AdjacentIndex] := NewVis;
  end;

  AdjY := H - Y - 2;
  CurrentIndex := X + (AdjY + 1) * W;
  AdjacentIndex := CurrentIndex - W;
  if PPend^[CurrentIndex] > PPend^[AdjacentIndex] then
  begin
    SrcIdx := PSrcIdx^[CurrentIndex];
    SX := PSrcX^[CurrentIndex];
    SY := PSrcY^[CurrentIndex];
    DX := SX - X;
    if DX < 0 then DX := -DX;
    DY := SY - AdjY;
    if DY < 0 then DY := -DY;
    if (DX <= FOW_DIST_LUT_MAX) and (DY <= FOW_DIST_LUT_MAX) then
      Dist := gFowDistLUT[DY, DX]
    else
      Dist := Round(Sqrt(1.0 * DX * DX + 1.0 * DY * DY));
    NewVis := PPend^[SrcIdx] - Dist;
    if NewVis < 0 then NewVis := 0;
    PSrcIdx^[AdjacentIndex] := SrcIdx;
    PSrcX^[AdjacentIndex] := SX;
    PSrcY^[AdjacentIndex] := SY;
    PPend^[AdjacentIndex] := NewVis;
  end;
end;
{ @end $762A14 }

{ @routine $762B48 TLOSData_FullCalc }
procedure TLOSData.FullCalc;
var
  StartCounter, EndCounter, Frequency: Int64;
begin
  if FMeasureUpdateTime then
  begin
    OSWCrossPlatform.QueryPerformanceFrequency(Frequency);
    OSWCrossPlatform.QueryPerformanceCounter(StartCounter);
  end;
  Fill(High(Integer));
  SweepRows;
  SweepCols;
  if FMeasureUpdateTime then
  begin
    OSWCrossPlatform.QueryPerformanceCounter(EndCounter);
    FLastUpdateDuration := (EndCounter - StartCounter) / Frequency;
  end;
end;
{ @end $762B48 }

{ @routine $762C10 TLOSData_StepCalc }
function TLOSData.StepCalc: Boolean;
var
  StartCounter, EndCounter, Frequency: Int64;
begin
  if FMeasureUpdateTime then
  begin
    OSWCrossPlatform.QueryPerformanceFrequency(Frequency);
    OSWCrossPlatform.QueryPerformanceCounter(StartCounter);
  end;

  if FUpdatePhase > 2 then
    FUpdatePhase := 0;
  case FUpdatePhase of
    0: Fill(FFOWFillMaxNum);
    1: SweepRows;
    2: SweepCols;
  end;
  if (FUpdatePhase > 0) or ((FSourcePlayerIndex = 0) and (FSourceObjectIndex = 0)) then
    Inc(FUpdatePhase);

  if FMeasureUpdateTime then
  begin
    OSWCrossPlatform.QueryPerformanceCounter(EndCounter);
    FLastUpdateDuration := (EndCounter - StartCounter) / Frequency;
  end;
  Result := FUpdatePhase > 2;
end;
{ @end $762C10 }

procedure TLOSData.ThreadCalc;
begin
  TLOSThread.Create(Self);
end;

procedure TLOSData.ThreadDone(Sender: TObject);
begin
  if Assigned(FOnThreadDone) then
    FOnThreadDone(Sender);
end;

function TLOSData.Find(X, Y: Integer): Integer;
var
  SourceX, SourceY, HalfWidth, HalfHeight, I, J, ObjectX, ObjectY, Idx, SrcIdx: Integer;
  Player: TXPlayer;
  Obj: TOSWBaseSceneObject;
  CellWidth, CellHeight: Single;
begin
  Result := -1;
  if (X >= 0) and (X < FWidth) and (Y >= 0) and (Y < FHeight) and (FCount > 0) then
  begin
    Idx := Y * FWidth + X;
    if FPendingVis[Idx] > 0 then
    begin
      SrcIdx := FSourceIdx[Idx];
      if (SrcIdx >= 0) and (SrcIdx < FCount) then
      begin
        SourceX := FSourceX[Idx];
        SourceY := FSourceY[Idx];
        HalfWidth := gProject.GetMapWidth div 2;
        HalfHeight := gProject.GetMapHeight div 2;
        CellWidth := gProject.GetMapWidth / FWidth;
        CellHeight := gProject.GetMapHeight / FHeight;
        for I := 0 to FPlayers.Count - 1 do
        begin
          Player := TXPlayer(FPlayers.List^[I]);
          for J := 0 to Player.CountOfGameObject - 1 do
          begin
            Obj := Player.GetGameObject(J);
            ObjectX := OSWGeometry.Floor((HalfWidth + Obj.FPosition.FCoords[0]) / CellWidth);
            ObjectY := OSWGeometry.Floor((HalfHeight + Obj.FPosition.FCoords[2]) / CellHeight);
            if (ObjectX = SourceX) and (ObjectY = SourceY) then
            begin
              Result := I;
              Exit;
            end;
          end;
        end;
        for I := 0 to FObjects.Count - 1 do
        begin
          Obj := TOSWBaseSceneObject(FObjects.List^[I]);
          ObjectX := OSWGeometry.Floor((HalfWidth + Obj.FPosition.FCoords[0]) / CellWidth);
          ObjectY := OSWGeometry.Floor((HalfHeight + Obj.FPosition.FCoords[2]) / CellHeight);
          if (ObjectX = SourceX) and (ObjectY = SourceY) then
          begin
            Result := I;
            Exit;
          end;
        end;
      end;
    end;
  end;
end;

{ @routine $762D10 TFOWLerpData_Clean }
procedure TFOWLerpData.Clean;
var
  I: Integer;
begin
  I := FCount - 1;
  while I >= 0 do
  begin
    FCells^[I].Free;
    Dec(I);
  end;
end;
{ @end $762D10 }

{ @routine $762D30 TFOWLerpData_Capacity }
procedure TFOWLerpData.Capacity(Count: Integer);
begin
  if FCount <> Count then
  begin
    ReallocMem(FCells, Count * SizeOf(Pointer));
    FCount := Count;
    SetLength(FChangeTimes, Count);
    SetLength(FCurrentFogs, Count);
    SetLength(FStartFogs, Count);
    SetLength(FTargetFogs, Count);
    if Count > 0 then
    begin
      FillChar(FChangeTimes[0], Count * SizeOf(Double), 0);
      FillChar(FCurrentFogs[0], Count * SizeOf(Single), 0);
      FillChar(FStartFogs[0], Count * SizeOf(Single), 0);
      FillChar(FTargetFogs[0], Count * SizeOf(Single), 0);
    end;
  end;
end;
{ @end $762D30 }

{ @routine $762D50 TFOWLerpData_Destroy }
destructor TFOWLerpData.Destroy;
begin
  Clean;
  Capacity(0);
  inherited Destroy;
end;
{ @end $762D50 }

{ @routine $762D88 TFOWLerpData_Assign }
procedure TFOWLerpData.Assign(Source: TFOWLerpData);
var
  I: Integer;
begin
  if Source = nil then Exit;
  Size(Source.FWidth, Source.FHeight);
  for I := 0 to Source.FCount - 1 do
  begin
    FCells^[I].FChangeTime := Source.FCells^[I].FChangeTime;
    FCells^[I].FCurrentFog := Source.FCells^[I].FCurrentFog;
    FCells^[I].FStartFog := Source.FCells^[I].FStartFog;
    FCells^[I].FTargetFog := Source.FCells^[I].FTargetFog;
    FChangeTimes[I] := Source.FChangeTimes[I];
    FCurrentFogs[I] := Source.FCurrentFogs[I];
    FStartFogs[I] := Source.FStartFogs[I];
    FTargetFogs[I] := Source.FTargetFogs[I];
  end;
end;
{ @end $762D88 }

{ @routine $762DF8 TFOWLerpData_Size }
procedure TFOWLerpData.Size(Width, Height: Integer);
var
  I: Integer;
begin
  if (Width <> FWidth) or (Height <> FHeight) then
  begin
    Clean;
    Capacity(Width * Height);
    for I := 0 to FCount - 1 do
      FCells^[I] := TFOWLerpInfo.Create;
    FWidth := Width;
    FHeight := Height;
  end;
end;
{ @end $762DF8 }

function TFOWLerpData.Get(X, Y: Integer): TFOWLerpInfo;
begin
  Result := FCells^[Y * FHeight + X];
end;

procedure TFOWLerpData.Put(X, Y: Integer; ChangeTime, Current, Start, Target: Single);
var
  Idx: Integer;
begin
  Idx := Y * FHeight + X;
  with FCells^[Idx] do
  begin
    FChangeTime := ChangeTime;
    FCurrentFog := Current;
    FStartFog := Start;
    FTargetFog := Target;
  end;
  if (Idx >= 0) and (Idx < FCount) then
  begin
    FChangeTimes[Idx] := ChangeTime;
    FCurrentFogs[Idx] := Current;
    FStartFogs[Idx] := Start;
    FTargetFogs[Idx] := Target;
  end;
end;

{ @routine $762E58 TOSWFOWRender_Create }
constructor TOSWFOWRender.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  ObjectStyle := [osDirectDraw, osNoVisibilityCulling];
  FLineOfSight := TLOSData.Create;
  FLerpData := TFOWLerpData.Create;
  FFOWLerpFactor := 1;
  FFOWColor := OSWTexture.clrBlack;
  FFOWTextured := False;
  FBuildReady := False;
  FFOWDateTime := False;
  FPCFSmooth := False;
  FPCFFactor := 0.75;
  FAASmooth := False;
  FAAFactor := 1;
  FLastFirstCol := -1;
  FLastFirstRow := -1;
  FLastLastCol := -1;
  FLastLastRow := -1;
  FLastMapWidth := 0;
  FLastMapHeight := 0;
  FLastGridWidth := 0;
  FLastGridHeight := 0;
  FLastElevation := 0;
  FLastTextured := False;
  FLastFOWColor := OSWTexture.clrBlack;
  FLastPCFSmooth := False;
  FLastPCFFactor := 0.75;
  FLastAASmooth := False;
  FLastAAFactor := 1;
  FLastMeshVisVersion := 0;
  FIndicesBuiltTiles := 0;
  FTexCoordsBuiltTiles := 0;
  FColorsRGBBuiltTiles := 0;
  FMeshValid := False;
  FMeshDirty := True;
  FHasActiveLerps := False;
  FLastAlphaBuildTime := -1e9;
  FLastStepTime := -1e9;
  {$IFDEF FPC}{$IFNDEF LINUX}
  FVboPos := 0;
  FVboCol := 0;
  FVboTex := 0;
  FIbo := 0;
  FVboDirty := True;
  FVboLastCtx := nil;
  {$ENDIF}{$ENDIF}
  SetVisible(False);
end;
{ @end $762E58 }

{$IFDEF FPC}{$IFNDEF LINUX}
procedure TOSWFOWRender.ReleaseFowVBOs;
var
  CurCtx: Pointer;
begin
  CurCtx := FowWglGetCurrentContext();
  if (CurCtx <> nil) and (CurCtx = FVboLastCtx) and Assigned(glDeleteBuffersARB) then
  begin
    if FVboPos <> 0 then glDeleteBuffersARB(1, @FVboPos);
    if FVboCol <> 0 then glDeleteBuffersARB(1, @FVboCol);
    if FVboTex <> 0 then glDeleteBuffersARB(1, @FVboTex);
    if FIbo <> 0 then glDeleteBuffersARB(1, @FIbo);
  end;
  FVboPos := 0;
  FVboCol := 0;
  FVboTex := 0;
  FIbo := 0;
  FVboDirty := True;
  FVboLastCtx := nil;
end;
{$ENDIF}{$ENDIF}

procedure TOSWFOWRender.InvalidateMesh;
begin
  FMeshValid := False;
  FMeshDirty := True;
  FLastAlphaBuildTime := -1e9;
  {$IFDEF FPC}{$IFNDEF LINUX}
  FVboDirty := True;
  {$ENDIF}{$ENDIF}
end;

{ @routine $762F1C TOSWFOWRender_Destroy }
destructor TOSWFOWRender.Destroy;
begin
  {$IFDEF FPC}{$IFNDEF LINUX}
  ReleaseFowVBOs;
  {$ENDIF}{$ENDIF}
  FLineOfSight.Free;
  FLerpData.Free;
  FVertices.Free;
  FTexCoords.Free;
  FColors.Free;
  FIndices.Free;
  inherited Destroy;
end;
{ @end $762F1C }

{ @routine $762F84 TOSWFOWRender_AssignData }
procedure TOSWFOWRender.AssignData(Source: TPersistent);
begin
  if Source is TOSWFOWRender then
    with TOSWFOWRender(Source) do
    begin
      Self.FLineOfSight.Assign(FLineOfSight);
      Self.FLerpData.Assign(FLerpData);
      Self.FFOWElevation := FFOWElevation;
      Self.FFOWLerpFactor := FFOWLerpFactor;
      Self.FFOWColor := FFOWColor;
      Self.FFOWTextured := FFOWTextured;
      Self.FFOWDateTime := FFOWDateTime;
      Self.FPCFSmooth := FPCFSmooth;
      Self.FPCFFactor := FPCFFactor;
      Self.FAASmooth := FAASmooth;
      Self.FAAFactor := FAAFactor;
      Self.FBuildReady := False;
      Self.FLastStepTime := -1e9;
      Self.InvalidateMesh;
    end;
end;
{ @end $762F84 }

{ @routine $763044 TOSWFOWRender_Assign }
procedure TOSWFOWRender.Assign(Source: TPersistent);
begin
  if Source is TOSWFOWRender then
    AssignData(Source);
  inherited Assign(Source);
end;
{ @end $763044 }

{ @routine $763070 TOSWFOWRender_BuildFull }
procedure TOSWFOWRender.BuildFull;
begin
  FBuildReady := False;
  FLastStepTime := -1e9;
  InvalidateMesh;
  Prepare;
end;
{ @end $763070 }

{ @routine $763080 TOSWFOWRender_BuildMesh }
procedure TOSWFOWRender.BuildMesh;
const
  Inv9 = 1.0 / 9.0;
var
  CellWidth, CellHeight, HalfCellW, HalfCellH, XMin, ZMin, Average, LerpRate: Single;
  Elev, CX, CZ, XMinus, XPlus, ZMinus, ZPlus, ColR, ColG, ColB: Single;
  TargetVal, CurFogVal, StartVal, NewFog, PCFFactor, AAFactor: Single;
  vNW, vN, vNE, vW, vC, vE, vSW, vS, vSE: Single;
  a0, a1, a2, a3, a4, a5, a6, a7, a8: Single;
  CurTime, Elapsed, T: Double;
  MapW, MapH, GridW, GridH, HalfWidth, HalfHeight: Integer;
  SpanWidth, SpanHeight, TileCount, VertCount, IdxCount: Integer;
  FirstCol, FirstRow, LastCol, LastRow: Integer;
  HaloFirstCol, HaloFirstRow, HaloLastCol, HaloLastRow: Integer;
  IndexBase, Tile, CellIndex, X, Y, I, Vertex: Integer;
  RowBase, RowN, RowC, RowS, LeftCol, RightCol, Above, Below: Integer;
  GridColumn, GridRow, RowStep, MaxAAIndex, E, C, W, S, SW: Integer;
  Minimum, Maximum: TAffineVector;
  GeomChanged, ColorRGBChanged, SmoothChanged, VisChanged, TexChanged: Boolean;
  AnyActiveLerp, AnyAlphaChanged: Boolean;
  PVerts: PAffineVectorArray;
  PCols: PVectorArray;
  PTex: PListTexPoints;
  PIdx: PListIntegers;
  PVis: PFowIntArray;
  PLOSCTime, PLerpCTime: PFowDoubleArray;
  PCurFog, PStartFog, PTargetFog: PFowSingleArray;
begin
  MapW := gProject.GetMapWidth;
  MapH := gProject.GetMapHeight;
  GridW := FLineOfSight.FWidth;
  GridH := FLineOfSight.FHeight;
  if (GridW <= 0) or (GridH <= 0) or (MapW <= 0) or (MapH <= 0) or
     (FLineOfSight.FCount < GridW * GridH) or (FLerpData.FCount < GridW * GridH) then
    Exit;

  if FFOWDateTime then
    LerpRate := gProject.GetDateTimeManager.GetCurrentIntervalFactor * FFOWLerpFactor
  else
    LerpRate := FFOWLerpFactor;

  if FVertices = nil then
  begin
    FVertices := TAffineVectorList.Create;
    FVertices.ReleaseOnClear := False;
    FVertices.SetResetsMemory(False);
    FTexCoords := TTexPointList.Create;
    FTexCoords.ReleaseOnClear := False;
    FTexCoords.SetResetsMemory(False);
    FColors := TVectorList.Create;
    FColors.ReleaseOnClear := False;
    FColors.SetResetsMemory(False);
    FIndices := TIntegerList.Create;
    FIndices.ReleaseOnClear := False;
    FIndices.SetResetsMemory(False);
    FIndicesBuiltTiles := 0;
    FTexCoordsBuiltTiles := 0;
    FColorsRGBBuiltTiles := 0;
    FMeshValid := False;
  end;

  GetQuadrangleExtents(FVisibleQuad, Minimum, Maximum);
  XMin := -MapW * 0.5;
  ZMin := -MapH * 0.5;
  HalfWidth := MapW div 2;
  HalfHeight := MapH div 2;
  CellWidth := MapW / GridW;
  CellHeight := MapH / GridH;
  FirstCol := ClampValue(OSWGeometry.Floor((HalfWidth + Minimum[0]) / CellWidth), 0, GridW - 1);
  FirstRow := ClampValue(OSWGeometry.Floor((HalfHeight + Minimum[2]) / CellHeight), 0, GridH - 1);
  LastCol := ClampValue(OSWGeometry.Floor((HalfWidth + Maximum[0]) / CellWidth), 0, GridW - 1);
  LastRow := ClampValue(OSWGeometry.Floor((HalfHeight + Maximum[2]) / CellHeight), 0, GridH - 1);

  GeomChanged := (not FMeshValid) or FMeshDirty or
    (FirstCol <> FLastFirstCol) or (FirstRow <> FLastFirstRow) or
    (LastCol <> FLastLastCol) or (LastRow <> FLastLastRow) or
    (MapW <> FLastMapWidth) or (MapH <> FLastMapHeight) or
    (GridW <> FLastGridWidth) or (GridH <> FLastGridHeight) or
    (FFOWElevation <> FLastElevation);

  ColorRGBChanged := (not FMeshValid) or
    (FFOWColor[0] <> FLastFOWColor[0]) or
    (FFOWColor[1] <> FLastFOWColor[1]) or
    (FFOWColor[2] <> FLastFOWColor[2]);

  SmoothChanged := (not FMeshValid) or
    (FPCFSmooth <> FLastPCFSmooth) or (FPCFFactor <> FLastPCFFactor) or
    (FAASmooth <> FLastAASmooth) or (FAAFactor <> FLastAAFactor);

  VisChanged := (FLineOfSight.FVisVersion <> FLastMeshVisVersion);
  TexChanged := (not FMeshValid) or (FFOWTextured <> FLastTextured);

  if (not GeomChanged) and (not ColorRGBChanged) and (not SmoothChanged) and (not TexChanged) then
  begin
    if (not VisChanged) and (not FHasActiveLerps) then
      Exit;
    if not VisChanged then
    begin
      Elapsed := FCurrentTime - FLastAlphaBuildTime;
      if (Elapsed >= 0.0) and (Elapsed < 0.016) then
        Exit;
    end;
  end;

  SpanWidth := LastCol - FirstCol + 1;
  SpanHeight := LastRow - FirstRow + 1;
  TileCount := SpanWidth * SpanHeight;
  VertCount := TileCount * 9;
  IdxCount := TileCount * 24;

  FVertices.SetCount(VertCount);
  FTexCoords.SetCount(VertCount);
  FColors.SetCount(VertCount);
  FIndices.SetCount(IdxCount);

  // 1. Indices: pure monotonic pattern — only extend high-water mark when tile count grows.
  if TileCount > FIndicesBuiltTiles then
  begin
    PIdx := FIndices.Data;
    for Tile := FIndicesBuiltTiles to TileCount - 1 do
    begin
      IndexBase := 24 * Tile;
      Vertex := 9 * Tile;
      PIdx^[IndexBase]      := Vertex;
      PIdx^[IndexBase + 1]  := Vertex + 1;
      PIdx^[IndexBase + 2]  := Vertex + 2;
      PIdx^[IndexBase + 3]  := Vertex;
      PIdx^[IndexBase + 4]  := Vertex + 2;
      PIdx^[IndexBase + 5]  := Vertex + 3;
      PIdx^[IndexBase + 6]  := Vertex;
      PIdx^[IndexBase + 7]  := Vertex + 3;
      PIdx^[IndexBase + 8]  := Vertex + 4;
      PIdx^[IndexBase + 9]  := Vertex;
      PIdx^[IndexBase + 10] := Vertex + 4;
      PIdx^[IndexBase + 11] := Vertex + 5;
      PIdx^[IndexBase + 12] := Vertex;
      PIdx^[IndexBase + 13] := Vertex + 5;
      PIdx^[IndexBase + 14] := Vertex + 6;
      PIdx^[IndexBase + 15] := Vertex;
      PIdx^[IndexBase + 16] := Vertex + 6;
      PIdx^[IndexBase + 17] := Vertex + 7;
      PIdx^[IndexBase + 18] := Vertex;
      PIdx^[IndexBase + 19] := Vertex + 7;
      PIdx^[IndexBase + 20] := Vertex + 8;
      PIdx^[IndexBase + 21] := Vertex;
      PIdx^[IndexBase + 22] := Vertex + 8;
      PIdx^[IndexBase + 23] := Vertex + 1;
    end;
    FIndicesBuiltTiles := TileCount;
  end;

  // 2. TexCoords: constant per tile — only extend high-water mark when textured.
  if FFOWTextured and (TileCount > FTexCoordsBuiltTiles) then
  begin
    PTex := FTexCoords.FList;
    for Tile := FTexCoordsBuiltTiles to TileCount - 1 do
    begin
      Vertex := 9 * Tile;
      PTex^[Vertex].S     := 0.5; PTex^[Vertex].T     := 0.5;
      PTex^[Vertex + 1].S := 0;   PTex^[Vertex + 1].T := 0;
      PTex^[Vertex + 2].S := 0;   PTex^[Vertex + 2].T := 0.5;
      PTex^[Vertex + 3].S := 0;   PTex^[Vertex + 3].T := 1;
      PTex^[Vertex + 4].S := 0.5; PTex^[Vertex + 4].T := 1;
      PTex^[Vertex + 5].S := 1;   PTex^[Vertex + 5].T := 1;
      PTex^[Vertex + 6].S := 1;   PTex^[Vertex + 6].T := 0.5;
      PTex^[Vertex + 7].S := 1;   PTex^[Vertex + 7].T := 0;
      PTex^[Vertex + 8].S := 0.5; PTex^[Vertex + 8].T := 0;
    end;
    FTexCoordsBuiltTiles := TileCount;
  end;

  // 3. Color RGB: constant FFOWColor[0..2] — only fill when RGB changed or tile count grew.
  PCols := FColors.Data;
  if ColorRGBChanged then
    FColorsRGBBuiltTiles := 0;
  if TileCount > FColorsRGBBuiltTiles then
  begin
    ColR := FFOWColor[0];
    ColG := FFOWColor[1];
    ColB := FFOWColor[2];
    for I := FColorsRGBBuiltTiles * 9 to VertCount - 1 do
    begin
      PCols^[I][0] := ColR;
      PCols^[I][1] := ColG;
      PCols^[I][2] := ColB;
    end;
    FColorsRGBBuiltTiles := TileCount;
  end;

  // 4. Vertices: only rebuild when visible grid bounds, map/grid size, or elevation changed.
  if GeomChanged then
  begin
    PVerts := FVertices.Data;
    HalfCellW := CellWidth * 0.5;
    HalfCellH := CellHeight * 0.5;
    Elev := FFOWElevation;
    Vertex := 0;
    for Y := FirstRow to LastRow do
    begin
      CZ := (Y + 0.5) * CellHeight + ZMin;
      ZPlus := CZ + HalfCellH;
      ZMinus := CZ - HalfCellH;
      for X := FirstCol to LastCol do
      begin
        CX := (X + 0.5) * CellWidth + XMin;
        XMinus := CX - HalfCellW;
        XPlus := CX + HalfCellW;

        PVerts^[Vertex][0]     := CX;     PVerts^[Vertex][1]     := Elev; PVerts^[Vertex][2]     := CZ;
        PVerts^[Vertex + 1][0] := XMinus; PVerts^[Vertex + 1][1] := Elev; PVerts^[Vertex + 1][2] := ZPlus;
        PVerts^[Vertex + 2][0] := CX;     PVerts^[Vertex + 2][1] := Elev; PVerts^[Vertex + 2][2] := ZPlus;
        PVerts^[Vertex + 3][0] := XPlus;  PVerts^[Vertex + 3][1] := Elev; PVerts^[Vertex + 3][2] := ZPlus;
        PVerts^[Vertex + 4][0] := XPlus;  PVerts^[Vertex + 4][1] := Elev; PVerts^[Vertex + 4][2] := CZ;
        PVerts^[Vertex + 5][0] := XPlus;  PVerts^[Vertex + 5][1] := Elev; PVerts^[Vertex + 5][2] := ZMinus;
        PVerts^[Vertex + 6][0] := CX;     PVerts^[Vertex + 6][1] := Elev; PVerts^[Vertex + 6][2] := ZMinus;
        PVerts^[Vertex + 7][0] := XMinus; PVerts^[Vertex + 7][1] := Elev; PVerts^[Vertex + 7][2] := ZMinus;
        PVerts^[Vertex + 8][0] := XMinus; PVerts^[Vertex + 8][1] := Elev; PVerts^[Vertex + 8][2] := CZ;
        Inc(Vertex, 9);
      end;
    end;
  end;

  // 5. Pass 1: flat lerp update over visible viewport + 1-cell border halo.
  HaloFirstCol := FirstCol - 1;
  if HaloFirstCol < 0 then HaloFirstCol := 0;
  HaloLastCol := LastCol + 1;
  if HaloLastCol >= GridW then HaloLastCol := GridW - 1;
  HaloFirstRow := FirstRow - 1;
  if HaloFirstRow < 0 then HaloFirstRow := 0;
  HaloLastRow := LastRow + 1;
  if HaloLastRow >= GridH then HaloLastRow := GridH - 1;

  PVis := PFowIntArray(@FLineOfSight.FVis[0]);
  PLOSCTime := PFowDoubleArray(@FLineOfSight.FChangeTimes[0]);
  PCurFog := PFowSingleArray(@FLerpData.FCurrentFogs[0]);
  PStartFog := PFowSingleArray(@FLerpData.FStartFogs[0]);
  PTargetFog := PFowSingleArray(@FLerpData.FTargetFogs[0]);
  PLerpCTime := PFowDoubleArray(@FLerpData.FChangeTimes[0]);
  CurTime := FCurrentTime;

  AnyActiveLerp := False;
  AnyAlphaChanged := False;

  for Y := HaloFirstRow to HaloLastRow do
  begin
    RowBase := Y * GridW;
    for X := HaloFirstCol to HaloLastCol do
    begin
      CellIndex := RowBase + X;
      if PVis^[CellIndex] > 0 then
        TargetVal := 0.0
      else
        TargetVal := 1.0;

      if TargetVal <> PTargetFog^[CellIndex] then
      begin
        PStartFog^[CellIndex] := PCurFog^[CellIndex];
        PLerpCTime^[CellIndex] := PLOSCTime^[CellIndex];
        PTargetFog^[CellIndex] := TargetVal;
        AnyAlphaChanged := True;
      end;

      CurFogVal := PCurFog^[CellIndex];
      TargetVal := PTargetFog^[CellIndex];
      if CurFogVal <> TargetVal then
      begin
        StartVal := PStartFog^[CellIndex];
        T := (CurTime - PLerpCTime^[CellIndex]) * LerpRate;
        if T <= 0.0 then
          NewFog := StartVal
        else if T >= 1.0 then
          NewFog := TargetVal
        else
          NewFog := StartVal + (TargetVal - StartVal) * T;
        if NewFog <> CurFogVal then
        begin
          PCurFog^[CellIndex] := NewFog;
          AnyAlphaChanged := True;
        end;
        if NewFog <> TargetVal then
          AnyActiveLerp := True;
      end;
    end;
  end;

  // 6. Pass 2: write vertex alphas only if geometry, smoothing, or any visible alpha changed.
  if GeomChanged or SmoothChanged or AnyAlphaChanged then
  begin
    PCFFactor := FPCFFactor;
    Vertex := 0;
    for Y := FirstRow to LastRow do
    begin
      Above := Y - 1;
      if Above < 0 then Above := 0;
      Below := Y + 1;
      if Below >= GridH then Below := GridH - 1;
      RowN := Above * GridW;
      RowC := Y * GridW;
      RowS := Below * GridW;

      LeftCol := FirstCol - 1;
      if LeftCol < 0 then LeftCol := 0;
      vNW := PCurFog^[RowN + LeftCol];
      vW  := PCurFog^[RowC + LeftCol];
      vSW := PCurFog^[RowS + LeftCol];
      vN  := PCurFog^[RowN + FirstCol];
      vC  := PCurFog^[RowC + FirstCol];
      vS  := PCurFog^[RowS + FirstCol];

      for X := FirstCol to LastCol do
      begin
        RightCol := X + 1;
        if RightCol >= GridW then RightCol := GridW - 1;
        vNE := PCurFog^[RowN + RightCol];
        vE  := PCurFog^[RowC + RightCol];
        vSE := PCurFog^[RowS + RightCol];

        if (vC = vN) and (vC = vS) and (vC = vW) and (vC = vE) and
           (vC = vNW) and (vC = vNE) and (vC = vSW) and (vC = vSE) then
        begin
          a0 := vC;
          if FPCFSmooth and (a0 < 1.0) then
            a0 := a0 * (a0 * PCFFactor);
          PCols^[Vertex][3]     := a0;
          PCols^[Vertex + 1][3] := a0;
          PCols^[Vertex + 2][3] := a0;
          PCols^[Vertex + 3][3] := a0;
          PCols^[Vertex + 4][3] := a0;
          PCols^[Vertex + 5][3] := a0;
          PCols^[Vertex + 6][3] := a0;
          PCols^[Vertex + 7][3] := a0;
          PCols^[Vertex + 8][3] := a0;
        end
        else
        begin
          a0 := vC;
          a1 := (vC + vW + vSW + vS) * 0.25;
          a2 := (vC + vS) * 0.5;
          a3 := (vC + vE + vSE + vS) * 0.25;
          a4 := (vC + vE) * 0.5;
          a5 := (vC + vE + vNE + vN) * 0.25;
          a6 := (vC + vN) * 0.5;
          a7 := (vC + vN + vNW + vW) * 0.25;
          a8 := (vC + vW) * 0.5;
          if FPCFSmooth then
          begin
            Average := (a0 + a1 + a2 + a3 + a4 + a5 + a6 + a7 + a8) * Inv9;
            if Average < 1.0 then
            begin
              Average := Average * PCFFactor;
              a0 := a0 * Average;
              a1 := a1 * Average;
              a2 := a2 * Average;
              a3 := a3 * Average;
              a4 := a4 * Average;
              a5 := a5 * Average;
              a6 := a6 * Average;
              a7 := a7 * Average;
              a8 := a8 * Average;
            end;
          end;
          PCols^[Vertex][3]     := a0;
          PCols^[Vertex + 1][3] := a1;
          PCols^[Vertex + 2][3] := a2;
          PCols^[Vertex + 3][3] := a3;
          PCols^[Vertex + 4][3] := a4;
          PCols^[Vertex + 5][3] := a5;
          PCols^[Vertex + 6][3] := a6;
          PCols^[Vertex + 7][3] := a7;
          PCols^[Vertex + 8][3] := a8;
        end;

        vNW := vN; vW := vC; vSW := vS;
        vN := vNE; vC := vE; vS := vSE;
        Inc(Vertex, 9);
      end;
    end;

    if FAASmooth and (SpanHeight > 1) and (SpanWidth > 0) then
    begin
      AAFactor := FAAFactor;
      MaxAAIndex := (SpanHeight - 1) * SpanHeight - 1;
      if MaxAAIndex >= VertCount then
        MaxAAIndex := VertCount - 1;
      GridColumn := 0;
      GridRow := 0;
      RowStep := 0;
      for CellIndex := 0 to MaxAAIndex do
      begin
        RightCol := GridColumn + 1;
        LeftCol := GridColumn - 1;
        Below := GridRow + 1;
        E := 9 * (RightCol + GridRow * SpanWidth);
        C := 9 * (GridColumn + GridRow * SpanWidth);
        W := 9 * (LeftCol + GridRow * SpanWidth);
        S := 9 * (GridColumn + Below * SpanWidth);
        SW := 9 * (LeftCol + Below * SpanWidth);
        if (E + 8 >= 0) and (E + 8 < VertCount) and
           (C + 4 >= 0) and (C + 4 < VertCount) and
           (W + 3 >= 0) and (W + 3 < VertCount) and
           (S + 7 >= 0) and (S + 7 < VertCount) and
           (SW + 5 >= 0) and (SW + 5 < VertCount) then
        begin
          Average := (PCols^[C + 1][3] +
            PCols^[SW + 5][3] +
            PCols^[S + 7][3] +
            PCols^[W + 3][3]) * 0.25;
          if Average < 1.0 then
          begin
            Average := Average * AAFactor;
            PCols^[C + 1][3] := Average;
            PCols^[SW + 5][3] := Average;
            PCols^[S + 7][3] := Average;
            PCols^[W + 3][3] := Average;
          end;
          Average := (PCols^[C + 2][3] + PCols^[S + 6][3]) * 0.5;
          if Average < 1.0 then
          begin
            Average := Average * AAFactor;
            PCols^[C + 2][3] := Average;
            PCols^[S + 6][3] := Average;
          end;
          Average := (PCols^[C + 4][3] + PCols^[E + 8][3]) * 0.5;
          if Average < 1.0 then
          begin
            Average := Average * AAFactor;
            PCols^[C + 4][3] := Average;
            PCols^[E + 8][3] := Average;
          end;
          Average := PCols^[C][3];
          if Average < 1.0 then
          begin
            Average := Average * AAFactor;
            PCols^[C][3] := Average;
          end;
        end;
        Inc(GridColumn);
        if GridColumn = SpanWidth then GridColumn := 0;
        Inc(RowStep);
        if RowStep = SpanHeight then
        begin
          RowStep := 0;
          Inc(GridRow);
        end;
      end;
    end;
  end;

  FLastFirstCol := FirstCol;
  FLastFirstRow := FirstRow;
  FLastLastCol := LastCol;
  FLastLastRow := LastRow;
  FLastMapWidth := MapW;
  FLastMapHeight := MapH;
  FLastGridWidth := GridW;
  FLastGridHeight := GridH;
  FLastElevation := FFOWElevation;
  FLastTextured := FFOWTextured;
  FLastFOWColor := FFOWColor;
  FLastPCFSmooth := FPCFSmooth;
  FLastPCFFactor := FPCFFactor;
  FLastAASmooth := FAASmooth;
  FLastAAFactor := FAAFactor;
  FLastMeshVisVersion := FLineOfSight.FVisVersion;
  FHasActiveLerps := AnyActiveLerp;
  FLastAlphaBuildTime := CurTime;
  FMeshValid := True;
  FMeshDirty := False;
  {$IFDEF FPC}{$IFNDEF LINUX}
  FVboDirty := True;
  {$ENDIF}{$ENDIF}
end;
{ @end $763080 }

{ @routine $764144 TOSWFOWRender_BuildList }
procedure TOSWFOWRender.BuildList(var RCI: TRenderContextInfo);
var
  {$IFNDEF FPC}
  CurrentColor: TVector;
  {$ENDIF}
  DepthWrite: Boolean;
  Face, Mode: Cardinal;
  BlendSource: TBlendFunction;
  BlendDestination: TDstBlendFunction;
  DepthTestEnabled, Texture2D, LightingEnabled, Blending, AlphaTestEnabled, ColorMaterialEnabled, WasFog: Boolean;
  {$IFDEF FPC}{$IFNDEF LINUX}
  UseVBO: Boolean;
  CurCtx: Pointer;
  {$ENDIF}{$ENDIF}
begin
  if not FVisible or RCI.IgnoreMaterials or (FLineOfSight.FCount = 0) then Exit;
  BuildMesh;
  if (FVertices = nil) or (FColors = nil) or (FIndices = nil) or (FIndices.Count = 0) then Exit;
  {$IFNDEF FPC}
  glGetFloatv($B00, @CurrentColor);
  {$ENDIF}
  DepthWrite := RCI.States.DepthWriteMask;
  DepthTestEnabled := stDepthTest in RCI.States.EnabledStates;
  Texture2D := stTexture2D in RCI.States.EnabledStates;
  LightingEnabled := stLighting in RCI.States.EnabledStates;
  Blending := stBlend in RCI.States.EnabledStates;
  AlphaTestEnabled := stAlphaTest in RCI.States.EnabledStates;
  BlendSource := RCI.States.BlendSourceAlpha;
  BlendDestination := RCI.States.BlendDestinationAlpha;
  ColorMaterialEnabled := stColorMaterial in RCI.States.EnabledStates;
  WasFog := stFog in RCI.States.EnabledStates;
  Face := RCI.States.ColorMaterialFace;
  Mode := RCI.States.ColorMaterialMode;
  RCI.States.SetDepthWriteMask(False);
  RCI.States.Disable(stDepthTest);
  if FFOWTextured then RCI.States.Enable(stTexture2D) else RCI.States.Disable(stTexture2D);
  RCI.States.Disable(stLighting);
  RCI.States.Disable(stFog);
  RCI.States.Enable(stBlend);
  RCI.States.Enable(stAlphaTest);
  RCI.States.SetBlendFunc(bfSrcAlpha, bfOneMinusSrcAlpha);
  RCI.States.SetGLColorMaterial($408, $1602);
  RCI.States.Enable(stColorMaterial);
  glEnableClientState($8074);
  glEnableClientState($8076);
  if FFOWTextured then glEnableClientState($8078)
  else glDisableClientState($8078);
  glDisableClientState($8075);
  {$IFDEF FPC}{$IFNDEF LINUX}
  UseVBO := Assigned(glGenBuffersARB) and Assigned(glBindBufferARB) and Assigned(glBufferDataARB);
  if UseVBO then
  begin
    CurCtx := FowWglGetCurrentContext();
    if (FVboLastCtx <> nil) and (FVboLastCtx <> CurCtx) then
    begin
      FVboPos := 0;
      FVboCol := 0;
      FVboTex := 0;
      FIbo := 0;
      FVboDirty := True;
    end;
    FVboLastCtx := CurCtx;
    if FVboPos = 0 then glGenBuffersARB(1, @FVboPos);
    if FVboCol = 0 then glGenBuffersARB(1, @FVboCol);
    if FIbo = 0 then glGenBuffersARB(1, @FIbo);
    if FFOWTextured and (FVboTex = 0) then glGenBuffersARB(1, @FVboTex);
    if FVboDirty then
    begin
      glBindBufferARB($8892, FVboPos);
      glBufferDataARB($8892, FVertices.Count * SizeOf(TAffineVector), FVertices.Data, $88E8);
      glBindBufferARB($8892, FVboCol);
      glBufferDataARB($8892, FColors.Count * SizeOf(TVector), FColors.Data, $88E8);
      if FFOWTextured and (FTexCoords <> nil) and (FTexCoords.Count > 0) then
      begin
        glBindBufferARB($8892, FVboTex);
        glBufferDataARB($8892, FTexCoords.Count * SizeOf(TTexPoint), FTexCoords.FList, $88E8);
      end;
      glBindBufferARB($8893, FIbo);
      glBufferDataARB($8893, FIndices.Count * SizeOf(Integer), FIndices.Data, $88E8);
      FVboDirty := False;
    end;
    glBindBufferARB($8892, FVboPos);
    glVertexPointer(3, $1406, 0, nil);
    glBindBufferARB($8892, FVboCol);
    glColorPointer(4, $1406, 0, nil);
    if FFOWTextured and (FVboTex <> 0) then
    begin
      glBindBufferARB($8892, FVboTex);
      glTexCoordPointer(2, $1406, 0, nil);
    end;
    glBindBufferARB($8893, FIbo);
    glDrawElements(4, FIndices.Count, $1405, nil);
    glBindBufferARB($8892, 0);
    glBindBufferARB($8893, 0);
  end
  else
  {$ENDIF}{$ENDIF}
  begin
    glVertexPointer(3, $1406, 0, FVertices.Data);
    glColorPointer(4, $1406, 0, FColors.Data);
    if FFOWTextured then
      glTexCoordPointer(2, $1406, 0, FTexCoords.FList);
    if (FIndices <> nil) and (FIndices.Count > 0) then
    begin
      if GL_EXT_compiled_vertex_array and Assigned(glLockArraysEXT) and Assigned(glUnlockArraysEXT) then
        glLockArraysEXT(0, FVertices.Count);
      glDrawElements(4, FIndices.Count, $1405, FIndices.Data);
      if GL_EXT_compiled_vertex_array and Assigned(glLockArraysEXT) and Assigned(glUnlockArraysEXT) then
        glUnlockArraysEXT();
    end;
  end;
  if FFOWTextured then glDisableClientState($8078);
  glDisableClientState($8076);
  glDisableClientState($8074);
  if WasFog then RCI.States.Enable(stFog);
  RCI.States.SetGLState(stColorMaterial, ColorMaterialEnabled);
  RCI.States.SetGLColorMaterial(Face, Mode);
  RCI.States.SetBlendFunc(BlendSource, BlendDestination);
  RCI.States.SetGLState(stAlphaTest, AlphaTestEnabled);
  RCI.States.SetGLState(stBlend, Blending);
  RCI.States.SetGLState(stLighting, LightingEnabled);
  RCI.States.SetGLState(stTexture2D, Texture2D);
  RCI.States.SetGLState(stDepthTest, DepthTestEnabled);
  RCI.States.SetDepthWriteMask(DepthWrite);
  {$IFDEF FPC}
  glColor4f(1, 1, 1, 1);
  {$ELSE}
  glColor4fv(@CurrentColor);
  {$ENDIF}
end;
{ @end $764144 }

{ @routine $76441C TOSWFOWRender_DoProgress }
procedure TOSWFOWRender.DoProgress(const Times: TProgressTimes);
var
  Elapsed: Double;
  MidChunk: Boolean;
begin
  if FVisible and (FLineOfSight.FCount > 0) and
    (FLineOfSight.FPlayers.Count + FLineOfSight.FObjects.Count > 0) then
  begin
    FCurrentTime := Times.NewTime;
    FLineOfSight.FCurrentTime := Times.NewTime;
    if not FBuildReady then
      Prepare;
    MidChunk := (FLineOfSight.FSourcePlayerIndex > 0) or (FLineOfSight.FSourceObjectIndex > 0);
    Elapsed := Times.NewTime - FLastStepTime;
    if MidChunk or (Elapsed < 0.0) or (Elapsed >= 0.016) then
    begin
      FLineOfSight.StepCalc;
      FLastStepTime := Times.NewTime;
    end;
  end;
  inherited DoProgress(Times);
end;
{ @end $76441C }

{ @routine $764498 TOSWFOWRender_Size }
procedure TOSWFOWRender.Size(Width, Height: Integer);
begin
  FLineOfSight.Size(Width, Height);
  FLerpData.Size(Width, Height);
  FBuildReady := False;
  FLastStepTime := -1e9;
  InvalidateMesh;
end;
{ @end $764498 }

{ @routine $7644CC TOSWFOWRender_Prepare }
procedure TOSWFOWRender.Prepare;
var
  I, Cnt, VisVal: Integer;
  AlphaVal: Single;
  CurTime: Double;
  Lerp: TFOWLerpInfo;
  Cell: TLOSInfo;
begin
  if not (not FBuildReady and (FLineOfSight.FCount <> 0)) then Exit;
  if FLerpData.FCount <> FLineOfSight.FCount then
    FLerpData.Size(FLineOfSight.FWidth, FLineOfSight.FHeight);
  FLineOfSight.FullCalc;
  Cnt := FLineOfSight.FCount;
  CurTime := FCurrentTime;
  for I := 0 to Cnt - 1 do
  begin
    VisVal := FLineOfSight.FPendingVis[I];
    FLineOfSight.FVis[I] := VisVal;
    FLineOfSight.FChangeTimes[I] := CurTime;
    Cell := FLineOfSight.FCells^[I];
    Cell.FVisibility := VisVal;
    Cell.FChangeTime := CurTime;
    Cell.FEndIndex := I;
    if VisVal > 0 then AlphaVal := 0.0 else AlphaVal := 1.0;
    FLerpData.FChangeTimes[I] := CurTime;
    FLerpData.FCurrentFogs[I] := AlphaVal;
    FLerpData.FStartFogs[I] := AlphaVal;
    FLerpData.FTargetFogs[I] := AlphaVal;
    Lerp := FLerpData.FCells^[I];
    Lerp.FChangeTime := CurTime;
    Lerp.FCurrentFog := AlphaVal;
    Lerp.FStartFog := AlphaVal;
    Lerp.FTargetFog := AlphaVal;
  end;
  FLineOfSight.RebuildRuns;
  Inc(FLineOfSight.FVisVersion);
  FBuildReady := True;
  FLastStepTime := -1e9;
  InvalidateMesh;
end;
{ @end $7644CC }

function TOSWFOWRender.CanCullShrouded: Boolean;
var
  GridW, GridH, TotalCells: Integer;
begin
  Result := False;
  if (not FVisible) or (not FBuildReady) or
     (FLineOfSight = nil) or (FLerpData = nil) or
     (FFOWColor[3] < 0.95) or (gProject = nil) then
    Exit;
  GridW := FLineOfSight.FWidth;
  GridH := FLineOfSight.FHeight;
  if (GridW <= 0) or (GridH <= 0) or
     (FLerpData.FWidth <> GridW) or (FLerpData.FHeight <> GridH) then
    Exit;
  TotalCells := GridW * GridH;
  if (Length(FLineOfSight.FVis) < TotalCells) or
     (Length(FLerpData.FCurrentFogs) < TotalCells) then
    Exit;
  if (gProject.GetMapWidth <= 0) or (gProject.GetMapHeight <= 0) then
    Exit;
  Result := True;
end;

function TOSWFOWRender.IsWorldRectFullyShrouded(MinX, MinZ, MaxX, MaxZ: Single): Boolean;
var
  MapW, MapH, GridW, GridH: Integer;
  HalfW, HalfH, InvCellW, InvCellH: Single;
  C0, R0, C1, R1, X, Y, RowBase, Idx: Integer;
  PVis: PFowIntArray;
  PCurFog: PFowSingleArray;
begin
  Result := False;
  if not CanCullShrouded then
    Exit;
  MapW := gProject.GetMapWidth;
  MapH := gProject.GetMapHeight;
  GridW := FLineOfSight.FWidth;
  GridH := FLineOfSight.FHeight;
  HalfW := MapW * 0.5;
  HalfH := MapH * 0.5;

  // Never cull rects that extend outside the FoW plane bounds.
  if (MinX < -HalfW - 0.01) or (MaxX > HalfW + 0.01) or
     (MinZ < -HalfH - 0.01) or (MaxZ > HalfH + 0.01) then
    Exit;

  // Map world XZ -> FoW cell coords (exact match with BuildMesh / GetAbs)
  // and expand by a conservative +2 cell halo on all 4 sides.
  if GridW = MapW then
  begin
    C0 := OSWGeometry.Floor(HalfW + MinX) - 2;
    C1 := OSWGeometry.Floor(HalfW + MaxX) + 2;
  end
  else
  begin
    InvCellW := GridW / MapW;
    C0 := OSWGeometry.Floor((HalfW + MinX) * InvCellW) - 2;
    C1 := OSWGeometry.Floor((HalfW + MaxX) * InvCellW) + 2;
  end;
  if GridH = MapH then
  begin
    R0 := OSWGeometry.Floor(HalfH + MinZ) - 2;
    R1 := OSWGeometry.Floor(HalfH + MaxZ) + 2;
  end
  else
  begin
    InvCellH := GridH / MapH;
    R0 := OSWGeometry.Floor((HalfH + MinZ) * InvCellH) - 2;
    R1 := OSWGeometry.Floor((HalfH + MaxZ) * InvCellH) + 2;
  end;

  if C0 < 0 then C0 := 0;
  if R0 < 0 then R0 := 0;
  if C1 >= GridW then C1 := GridW - 1;
  if R1 >= GridH then R1 := GridH - 1;
  if (C0 > C1) or (R0 > R1) then
    Exit;

  PVis := PFowIntArray(@FLineOfSight.FVis[0]);
  PCurFog := PFowSingleArray(@FLerpData.FCurrentFogs[0]);

  // Fast 1-read early-out on center cell (immediately rejects all visible sectors).
  Idx := ((R0 + R1) shr 1) * GridW + ((C0 + C1) shr 1);
  if (PVis^[Idx] <> 0) or (PCurFog^[Idx] < 0.995) then
    Exit;

  // Fast 4-corner early-out (immediately rejects sectors near the fog boundary).
  RowBase := R0 * GridW;
  Idx := RowBase + C0;
  if (PVis^[Idx] <> 0) or (PCurFog^[Idx] < 0.995) then
    Exit;
  Idx := RowBase + C1;
  if (PVis^[Idx] <> 0) or (PCurFog^[Idx] < 0.995) then
    Exit;
  RowBase := R1 * GridW;
  Idx := RowBase + C0;
  if (PVis^[Idx] <> 0) or (PCurFog^[Idx] < 0.995) then
    Exit;
  Idx := RowBase + C1;
  if (PVis^[Idx] <> 0) or (PCurFog^[Idx] < 0.995) then
    Exit;

  // Full verification over the entire padded [C0..C1] x [R0..R1] box.
  for Y := R0 to R1 do
  begin
    RowBase := Y * GridW;
    for X := C0 to C1 do
    begin
      Idx := RowBase + X;
      if (PVis^[Idx] <> 0) or (PCurFog^[Idx] < 0.995) then
        Exit;
    end;
  end;

  Result := True;
end;

// @unit-initialization $7645B4
// @unit-finalization $764584
initialization
  InitFowDistLUT;
end.
