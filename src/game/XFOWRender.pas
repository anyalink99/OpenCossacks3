unit XFOWRender;

interface

uses OSWState, OSWVectorTypes, Classes, OSWScene, OSWPersistentClasses, OSWGeometry, OSWMisc,
  OSWVectorLists, dsBase, XMath, OSWTexture;

type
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
  end;

implementation

uses OSWCrossPlatform, XDMScript, XProject, XPlayer, XViewFrustum, OSWOpenGL{$IFDEF CPUX86_64}, XScriptHandleTable{$ENDIF};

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
  Arguments: array of Pointer;
begin
  if (FDovFunction <> nil) and (FDovFunction.Address <> nil) then
  begin
    Result := 0;
    SetLength(Arguments, 2);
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
  end;
end;
{ @end $762130 }

{ @routine $762150 TLOSData_Create }
constructor TLOSData.Create;
begin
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
  I: Integer;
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
  end;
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
begin
  with FCells^[Y * FWidth + X] do
  begin
    FPendingVisibility := Visibility;
    FSourceIndex := SourceIndex;
  end;
end;

procedure TLOSData.Clear;
var
  X, Y: Integer;
begin
  for Y := 0 to FHeight - 1 do
    for X := 0 to FWidth - 1 do
    begin
      FCells^[Y * FWidth + X].FChangeTime := 0;
      FCells^[Y * FWidth + X].FPendingVisibility := 0;
      FCells^[Y * FWidth + X].FSourceIndex := 0;
      FCells^[Y * FWidth + X].FVisibility := 0;
      FCells^[Y * FWidth + X].FEndIndex := 0;
    end;
end;

{ @routine $7623F0 TLOSData_FillCol }
procedure TLOSData.FillCol(X, Y: Integer);
var
  Origin, Current, Adjacent: TLOSInfo;
  I, OriginIndex, CurrentIndex, AdjacentIndex: Integer;
begin
  OriginIndex := X + FWidth * Y;
  Origin := FCells^[OriginIndex];
  for I := Y to MinInteger(Integer(FHeight - 2), Integer(Y + Origin.FPendingVisibility)) do
  begin
    CurrentIndex := X + FWidth * I;
    AdjacentIndex := X + FWidth * (I + 1);
    Current := FCells^[CurrentIndex];
    Adjacent := FCells^[AdjacentIndex];
    if Current.FPendingVisibility <= Adjacent.FPendingVisibility then Break;
    Adjacent.FSourceIndex := Current.FSourceIndex;
    Adjacent.FPendingVisibility := MaxInteger(Integer(0), Integer(FCells^[Adjacent.FSourceIndex].FPendingVisibility -
      Round(Sqrt(Sqr(Adjacent.FSourceIndex mod FWidth - AdjacentIndex mod FWidth) +
        Sqr(Adjacent.FSourceIndex div FWidth - AdjacentIndex div FWidth)))));
  end;
  for I := Y downto MaxInteger(Integer(1), Integer(Y - Origin.FPendingVisibility)) do
  begin
    CurrentIndex := X + FWidth * I;
    AdjacentIndex := X + FWidth * (I - 1);
    Current := FCells^[CurrentIndex];
    Adjacent := FCells^[AdjacentIndex];
    if Current.FPendingVisibility <= Adjacent.FPendingVisibility then Break;
    Adjacent.FSourceIndex := Current.FSourceIndex;
    Adjacent.FPendingVisibility := MaxInteger(Integer(0), Integer(FCells^[Adjacent.FSourceIndex].FPendingVisibility -
      Round(Sqrt(Sqr(Adjacent.FSourceIndex mod FWidth - AdjacentIndex mod FWidth) +
        Sqr(Adjacent.FSourceIndex div FWidth - AdjacentIndex div FWidth)))));
  end;
end;
{ @end $7623F0 }

{ @routine $762590 TLOSData_Fill }
procedure TLOSData.Fill(MaxSources: Integer);
var
  RunVisible: Boolean;
  Player: TXPlayer;
  CellWidth, CellHeight: Single;
  HalfWidth, HalfHeight, Visited, Depth: Integer;
  I, J, X, Y, Index: Integer;
  Obj: TOSWBaseSceneObject;
  Cell: TLOSInfo;
begin
  if (FSourcePlayerIndex = 0) and (FSourceObjectIndex = 0) then
  begin
    Index := 0;
    RunVisible := FCells^[Index].FPendingVisibility > 0;
    for I := 0 to FCount - 1 do
    with FCells^[I] do
    begin
      if FVisibility <> FPendingVisibility then
      begin
        FVisibility := FPendingVisibility;
        FChangeTime := FCurrentTime;
      end;
      if FPendingVisibility <> 0 then
      begin
        FPendingVisibility := 0;
        FSourceIndex := 0;
      end;
      if ((FVisibility > 0) <> RunVisible) or (I div FWidth > Index div FWidth) then
      begin
        FCells^[Index].FEndIndex := I - 1;
        Index := I;
        RunVisible := FCells^[Index].FVisibility > 0;
      end;
    end;
    FCells^[Index].FEndIndex := FCount - 1;
  end;

  Visited := 0;
  if (FWidth <= 0) or (FHeight <= 0) or (gProject.GetMapWidth <= 0) or (gProject.GetMapHeight <= 0) then
  begin
    FSourcePlayerIndex := 0;
    FSourceObjectIndex := 0;
    Exit;
  end;
  HalfWidth := gProject.GetMapWidth div 2;
  HalfHeight := gProject.GetMapHeight div 2;
  CellWidth := gProject.GetMapWidth / FWidth;
  CellHeight := gProject.GetMapHeight / FHeight;
  for I := FSourcePlayerIndex to FPlayers.Count - 1 do
  begin
    Player := TXPlayer(FPlayers.List^[I]);
    if Player = nil then Continue;
    for J := FSourceObjectIndex to Player.CountOfGameObject - 1 do
    begin
      Visited := Visited + 1;
      if Visited > MaxSources then
      begin
        FSourceObjectIndex := J;
        FSourcePlayerIndex := I;
        Exit;
      end;
      Obj := TOSWBaseSceneObject(Player.GetGameObject(J));
      if Obj = nil then Continue;
      X := OSWGeometry.Floor((HalfWidth + Obj.FPosition.FCoords[0]) / CellWidth);
      Y := OSWGeometry.Floor((HalfHeight + Obj.FPosition.FCoords[2]) / CellHeight);
      if (X >= 0) and (X < FWidth) and (Y >= 0) and (Y < FHeight) then
      begin
        Depth := GetDOV(Obj);
        Index := X + FWidth * Y;
        Cell := FCells^[Index];
        if Cell.FPendingVisibility < Depth then
        begin
          Cell.FPendingVisibility := Depth;
          Cell.FSourceIndex := Index;
          FillCol(X, Y);
        end;
      end;
    end;
    FSourceObjectIndex := 0;
  end;
  for I := FSourceObjectIndex to FObjects.Count - 1 do
  begin
    Visited := Visited + 1;
    if Visited > MaxSources then
    begin
      FSourceObjectIndex := I;
      FSourcePlayerIndex := FPlayers.Count;
      Exit;
    end;
    Obj := TOSWBaseSceneObject(FObjects.List^[I]);
    if Obj = nil then Continue;
    X := OSWGeometry.Floor((HalfWidth + Obj.FPosition.FCoords[0]) / CellWidth);
    Y := OSWGeometry.Floor((HalfHeight + Obj.FPosition.FCoords[2]) / CellHeight);
    if (X >= 0) and (X < FWidth) and (Y >= 0) and (Y < FHeight) then
    begin
      Depth := GetDOV(Obj);
      Index := X + FWidth * Y;
      Cell := FCells^[Index];
      if Cell.FPendingVisibility < Depth then
      begin
        Cell.FPendingVisibility := Depth;
        Cell.FSourceIndex := Index;
        FillCol(X, Y);
      end;
    end;
  end;
  FSourcePlayerIndex := 0;
  FSourceObjectIndex := 0;
end;
{ @end $762590 }

{ @routine $7628E4 TLOSData_Row }
procedure TLOSData.Row(X, Y: Integer);
var
  CurrentIndex, AdjacentIndex: Integer;
  Current, Adjacent: TLOSInfo;
begin
  if X > FWidth - 2 then Exit;
  CurrentIndex := FWidth * Y + X;
  AdjacentIndex := FWidth * Y + X + 1;
  Current := FCells^[CurrentIndex];
  Adjacent := FCells^[AdjacentIndex];
  if Current.FPendingVisibility > Adjacent.FPendingVisibility then
  begin
    Adjacent.FSourceIndex := Current.FSourceIndex;
    Adjacent.FPendingVisibility := MaxInteger(Integer(0), Integer(FCells^[Adjacent.FSourceIndex].FPendingVisibility -
      Round(Sqrt(Sqr(Adjacent.FSourceIndex mod FWidth - AdjacentIndex mod FWidth) +
        Sqr(Adjacent.FSourceIndex div FWidth - AdjacentIndex div FWidth)))));
  end;
  CurrentIndex := FWidth * Y + (FWidth - X - 1);
  AdjacentIndex := FWidth * Y + (FWidth - X - 2);
  Current := FCells^[CurrentIndex];
  Adjacent := FCells^[AdjacentIndex];
  if Current.FPendingVisibility > Adjacent.FPendingVisibility then
  begin
    Adjacent.FSourceIndex := Current.FSourceIndex;
    Adjacent.FPendingVisibility := MaxInteger(Integer(0), Integer(FCells^[Adjacent.FSourceIndex].FPendingVisibility -
      Round(Sqrt(Sqr(Adjacent.FSourceIndex mod FWidth - AdjacentIndex mod FWidth) +
        Sqr(Adjacent.FSourceIndex div FWidth - AdjacentIndex div FWidth)))));
  end;
end;
{ @end $7628E4 }

{ @routine $762A14 TLOSData_Col }
procedure TLOSData.Col(X, Y: Integer);
var
  CurrentIndex, AdjacentIndex: Integer;
  Current, Adjacent: TLOSInfo;
begin
  if not (Y <= FHeight - 2) then Exit;
  CurrentIndex := X + FWidth * Y;
  AdjacentIndex := X + FWidth * (Y + 1);
  Current := FCells^[CurrentIndex];
  Adjacent := FCells^[AdjacentIndex];
  if Current.FPendingVisibility > Adjacent.FPendingVisibility then
  begin
    Adjacent.FSourceIndex := Current.FSourceIndex;
    Adjacent.FPendingVisibility := MaxInteger(Integer(0), Integer(FCells^[Adjacent.FSourceIndex].FPendingVisibility -
      Round(Sqrt(Sqr(Adjacent.FSourceIndex mod FWidth - AdjacentIndex mod FWidth) +
        Sqr(Adjacent.FSourceIndex div FWidth - AdjacentIndex div FWidth)))));
  end;
  CurrentIndex := X + (FHeight - Y - 1) * FWidth;
  AdjacentIndex := X + (FHeight - Y - 2) * FWidth;
  Current := FCells^[CurrentIndex];
  Adjacent := FCells^[AdjacentIndex];
  if Current.FPendingVisibility > Adjacent.FPendingVisibility then
  begin
    Adjacent.FSourceIndex := Current.FSourceIndex;
    Adjacent.FPendingVisibility := MaxInteger(Integer(0), Integer(FCells^[Adjacent.FSourceIndex].FPendingVisibility -
      Round(Sqrt(Sqr(Adjacent.FSourceIndex mod FWidth - AdjacentIndex mod FWidth) +
        Sqr(Adjacent.FSourceIndex div FWidth - AdjacentIndex div FWidth)))));
  end;
end;
{ @end $762A14 }

{ @routine $762B48 TLOSData_FullCalc }
procedure TLOSData.FullCalc;
var
  StartCounter, EndCounter, Frequency: Int64;
  X, Y: Integer;
begin
  if FMeasureUpdateTime then
  begin
    OSWCrossPlatform.QueryPerformanceFrequency(Frequency);
    OSWCrossPlatform.QueryPerformanceCounter(StartCounter);
  end;
  Fill(High(Integer));
  for Y := 0 to FHeight - 1 do
    for X := 0 to FWidth - 1 do
      Row(X, Y);
  for Y := 0 to FHeight - 1 do
    for X := 0 to FWidth - 1 do
      Col(X, Y);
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
  X, Y: Integer;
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
    1:
      for Y := 0 to FHeight - 1 do
        for X := 0 to FWidth - 1 do
          Row(X, Y);
    2:
      for Y := 0 to FHeight - 1 do
        for X := 0 to FWidth - 1 do
          Col(X, Y);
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
  SourceX, SourceY, HalfWidth, HalfHeight, I, J, ObjectX, ObjectY: Integer;
  Player: TXPlayer;
  Obj: TOSWBaseSceneObject;
  Cell, SourceCell: TLOSInfo;
  CellWidth, CellHeight: Single;
begin
  Result := -1;
  if (X >= 0) and (X < FWidth) and (Y >= 0) and (Y < FHeight) then
  begin
    Cell := FCells^[Y * FWidth + X];
    if (Cell <> nil) and (Cell.FPendingVisibility > 0) then
    begin
      SourceCell := FCells^[Cell.FSourceIndex];
      if SourceCell <> nil then
      begin
        SourceX := Cell.FSourceIndex mod FWidth;
        SourceY := Cell.FSourceIndex div FWidth;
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
begin
  with FCells^[Y * FHeight + X] do
  begin
    FChangeTime := ChangeTime;
    FCurrentFog := Current;
    FStartFog := Start;
    FTargetFog := Target;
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
  SetVisible(False);
end;
{ @end $762E58 }

{ @routine $762F1C TOSWFOWRender_Destroy }
destructor TOSWFOWRender.Destroy;
begin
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
  Prepare;
end;
{ @end $763070 }

{ @routine $763080 TOSWFOWRender_BuildMesh }
procedure TOSWFOWRender.BuildMesh;
var
  CellWidth, CellHeight, XMin, ZMin, Average, LerpRate: Single;
  SpanWidth, SpanHeight, GridColumn, GridRow, RightCol, Above, LeftCol, Below: Integer;
  IndexBase, Tile, CellIndex, X, Y, FirstCol, FirstRow, LastCol, LastRow: Integer;
  HalfWidth, HalfHeight, NE, N, NW, E, C, W, SE, S, SW, I, Vertex: Integer;
  Minimum, Maximum, Center, HalfZ, HalfX: TAffineVector;
  NorthWest, NorthEast, SouthEast, SouthWest: TAffineVector;
  Corners: TQuad;
begin
  if FFOWDateTime then LerpRate := gProject.GetDateTimeManager.GetCurrentIntervalFactor * FFOWLerpFactor
  else LerpRate := FFOWLerpFactor;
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
  end;
  GetQuadrangleExtents(FVisibleQuad, Minimum, Maximum);
  XMin := -gProject.GetMapWidth * 0.5;
  ZMin := -gProject.GetMapHeight * 0.5;
  HalfWidth := gProject.GetMapWidth div 2;
  HalfHeight := gProject.GetMapHeight div 2;
  CellWidth := gProject.GetMapWidth / FLineOfSight.FWidth;
  CellHeight := gProject.GetMapHeight / FLineOfSight.FHeight;
  FirstCol := ClampValue(OSWGeometry.Floor((HalfWidth + Minimum[0]) / CellWidth), 0, FLineOfSight.FWidth - 1);
  FirstRow := ClampValue(OSWGeometry.Floor((HalfHeight + Minimum[2]) / CellHeight), 0, FLineOfSight.FHeight - 1);
  LastCol := ClampValue(OSWGeometry.Floor((HalfWidth + Maximum[0]) / CellWidth), 0, FLineOfSight.FWidth - 1);
  LastRow := ClampValue(OSWGeometry.Floor((HalfHeight + Maximum[2]) / CellHeight), 0, FLineOfSight.FHeight - 1);
  HalfX := VectorScale(XVector, CellWidth * 0.5);
  HalfZ := VectorScale(ZVector, CellHeight * 0.5);
  NorthWest := VectorSubtract(HalfZ, HalfX);
  NorthEast := VectorAdd(HalfZ, HalfX);
  SouthEast := VectorAdd(VectorNegate(HalfZ), HalfX);
  SouthWest := VectorSubtract(VectorNegate(HalfZ), HalfX);
  Corners[0] := NorthWest;
  Corners[1] := NorthEast;
  Corners[2] := SouthEast;
  Corners[3] := SouthWest;
  Tile := (LastCol - FirstCol + 1) * (LastRow - FirstRow + 1);
  FVertices.SetCount(Tile * 9);
  FTexCoords.SetCount(FVertices.Count);
  FColors.SetCount(FVertices.Count);
  FIndices.SetCount(Tile * 24);
  Tile := 0;
  for Y := FirstRow to LastRow do
    for X := FirstCol to LastCol do
    begin
      CellIndex := X + Y * FLineOfSight.FWidth;
      Center := AffineVectorMake((CellIndex mod FLineOfSight.FWidth + 0.5) * CellWidth + XMin,
        FFOWElevation, (CellIndex div FLineOfSight.FWidth + 0.5) * CellHeight + ZMin);
      IndexBase := 24 * Tile;
      Vertex := 9 * Tile;
      if FFOWTextured then with FTexCoords do
      begin
        FList^[Vertex].S := 0.5;
        FList^[Vertex].T := 0.5;
        FList^[Vertex + 1].S := 0;
        FList^[Vertex + 1].T := 0;
        FList^[Vertex + 2].S := 0;
        FList^[Vertex + 2].T := 0.5;
        FList^[Vertex + 3].S := 0;
        FList^[Vertex + 3].T := 1;
        FList^[Vertex + 4].S := 0.5;
        FList^[Vertex + 4].T := 1;
        FList^[Vertex + 5].S := 1;
        FList^[Vertex + 5].T := 1;
        FList^[Vertex + 6].S := 1;
        FList^[Vertex + 6].T := 0.5;
        FList^[Vertex + 7].S := 1;
        FList^[Vertex + 7].T := 0;
        FList^[Vertex + 8].S := 0.5;
        FList^[Vertex + 8].T := 0;
      end;
      with FVertices do
      begin
        Data^[Vertex][0] := Center[0];
        Data^[Vertex][1] := Center[1];
        Data^[Vertex][2] := Center[2];
        Data^[Vertex + 1][0] := Center[0] + Corners[0][0];
        Data^[Vertex + 1][1] := Center[1];
        Data^[Vertex + 1][2] := Center[2] + Corners[0][2];
        Data^[Vertex + 2][0] := Center[0];
        Data^[Vertex + 2][1] := Center[1];
        Data^[Vertex + 2][2] := Center[2] + Corners[1][2];
        Data^[Vertex + 3][0] := Center[0] + Corners[1][0];
        Data^[Vertex + 3][1] := Center[1];
        Data^[Vertex + 3][2] := Center[2] + Corners[1][2];
        Data^[Vertex + 4][0] := Center[0] + Corners[2][0];
        Data^[Vertex + 4][1] := Center[1];
        Data^[Vertex + 4][2] := Center[2];
        Data^[Vertex + 5][0] := Center[0] + Corners[2][0];
        Data^[Vertex + 5][1] := Center[1];
        Data^[Vertex + 5][2] := Center[2] + Corners[2][2];
        Data^[Vertex + 6][0] := Center[0];
        Data^[Vertex + 6][1] := Center[1];
        Data^[Vertex + 6][2] := Center[2] + Corners[3][2];
        Data^[Vertex + 7][0] := Center[0] + Corners[3][0];
        Data^[Vertex + 7][1] := Center[1];
        Data^[Vertex + 7][2] := Center[2] + Corners[3][2];
        Data^[Vertex + 8][0] := Center[0] + Corners[0][0];
        Data^[Vertex + 8][1] := Center[1];
        Data^[Vertex + 8][2] := Center[2];
      end;
      with FColors do
        for I := 0 to 8 do Data^[Vertex + I] := FFOWColor;
      with FIndices do
      begin
        Data^[IndexBase] := Vertex + 0;
        Data^[IndexBase + 1] := Vertex + 1;
        Data^[IndexBase + 2] := Vertex + 2;
        Data^[IndexBase + 3] := Vertex + 0;
        Data^[IndexBase + 4] := Vertex + 2;
        Data^[IndexBase + 5] := Vertex + 3;
        Data^[IndexBase + 6] := Vertex + 0;
        Data^[IndexBase + 7] := Vertex + 3;
        Data^[IndexBase + 8] := Vertex + 4;
        Data^[IndexBase + 9] := Vertex + 0;
        Data^[IndexBase + 10] := Vertex + 4;
        Data^[IndexBase + 11] := Vertex + 5;
        Data^[IndexBase + 12] := Vertex + 0;
        Data^[IndexBase + 13] := Vertex + 5;
        Data^[IndexBase + 14] := Vertex + 6;
        Data^[IndexBase + 15] := Vertex + 0;
        Data^[IndexBase + 16] := Vertex + 6;
        Data^[IndexBase + 17] := Vertex + 7;
        Data^[IndexBase + 18] := Vertex + 0;
        Data^[IndexBase + 19] := Vertex + 7;
        Data^[IndexBase + 20] := Vertex + 8;
        Data^[IndexBase + 21] := Vertex + 0;
        Data^[IndexBase + 22] := Vertex + 8;
        Data^[IndexBase + 23] := Vertex + 1;
      end;
      with FLerpData.FCells^[CellIndex] do
      begin
        if FLineOfSight.FCells^[CellIndex].Alpha <> FTargetFog then
        begin
          FStartFog := FCurrentFog;
          FChangeTime := FLineOfSight.FCells^[CellIndex].FChangeTime;
          FTargetFog := FLineOfSight.FCells^[CellIndex].Alpha;
        end;
        if FCurrentFog <> FTargetFog then
        begin
          FCurrentFog := OSWGeometry.Lerp(FStartFog, FTargetFog,
            ClampValue((FCurrentTime - FChangeTime) * LerpRate, 0, 1));
          FCurrentFog := ClampValue(FCurrentFog, MinFloat(FStartFog, FTargetFog),
            MaxFloat(FStartFog, FTargetFog));
        end;
      end;
      with FLineOfSight do
      begin
        GridColumn := X;
        GridRow := Y;
        RightCol := GridColumn + 1;
        if RightCol >= FWidth then RightCol := FWidth - 1;
        Above := GridRow - 1;
        if Above < 0 then Above := 0;
        LeftCol := GridColumn - 1;
        if LeftCol < 0 then LeftCol := 0;
        Below := GridRow + 1;
        if Below >= FHeight then Below := FHeight - 1;
        NE := RightCol + Above * FWidth;
        N := GridColumn + Above * FWidth;
        NW := LeftCol + Above * FWidth;
        E := RightCol + GridRow * FWidth;
        C := GridColumn + GridRow * FWidth;
        W := LeftCol + GridRow * FWidth;
        SE := RightCol + Below * FWidth;
        S := GridColumn + Below * FWidth;
        SW := LeftCol + Below * FWidth;
      end;
      with FLerpData do
      begin
        FColors.Data^[Vertex][3] := FCells^[C].FCurrentFog;
        FColors.Data^[Vertex + 1][3] := (FCells^[C].FCurrentFog + FCells^[W].FCurrentFog +
          FCells^[SW].FCurrentFog + FCells^[S].FCurrentFog) * 0.25;
        FColors.Data^[Vertex + 2][3] := (FCells^[C].FCurrentFog + FCells^[S].FCurrentFog) * 0.5;
        FColors.Data^[Vertex + 3][3] := (FCells^[C].FCurrentFog + FCells^[E].FCurrentFog +
          FCells^[SE].FCurrentFog + FCells^[S].FCurrentFog) * 0.25;
        FColors.Data^[Vertex + 4][3] := (FCells^[C].FCurrentFog + FCells^[E].FCurrentFog) * 0.5;
        FColors.Data^[Vertex + 5][3] := (FCells^[C].FCurrentFog + FCells^[E].FCurrentFog +
          FCells^[NE].FCurrentFog + FCells^[N].FCurrentFog) * 0.25;
        FColors.Data^[Vertex + 6][3] := (FCells^[C].FCurrentFog + FCells^[N].FCurrentFog) * 0.5;
        FColors.Data^[Vertex + 7][3] := (FCells^[C].FCurrentFog + FCells^[N].FCurrentFog +
          FCells^[NW].FCurrentFog + FCells^[W].FCurrentFog) * 0.25;
        FColors.Data^[Vertex + 8][3] := (FCells^[C].FCurrentFog + FCells^[W].FCurrentFog) * 0.5;
      end;
      if FPCFSmooth then with FColors do
      begin
        Average := 0;
        for I := 0 to 8 do Average := Average + Data^[Vertex + I][3];
        Average := Average / 9;
        if Average < 1 then
        begin
          Average := Average * FPCFFactor;
          for I := 0 to 8 do Data^[Vertex + I][3] := Data^[Vertex + I][3] * Average;
        end;
      end;
      Inc(Tile);
    end;

  if FAASmooth then
  begin
    SpanWidth := LastCol - FirstCol + 1;
    SpanHeight := LastRow - FirstRow + 1;
    for CellIndex := 0 to FColors.Count - 1 do
    begin
      GridColumn := CellIndex mod SpanWidth;
      GridRow := CellIndex div SpanHeight;
      RightCol := GridColumn + 1;
      Above := GridRow - 1;
      LeftCol := GridColumn - 1;
      Below := GridRow + 1;
      E := 9 * (RightCol + GridRow * SpanWidth);
      C := 9 * (GridColumn + GridRow * SpanWidth);
      W := 9 * (LeftCol + GridRow * SpanWidth);
      S := 9 * (GridColumn + Below * SpanWidth);
      SW := 9 * (LeftCol + Below * SpanWidth);
      if not ((E + 8 >= 0) and (E + 8 < FColors.Count)) then Continue;
      if not ((C + 4 >= 0) and (C + 4 < FColors.Count)) then Continue;
      if not ((W + 3 >= 0) and (W + 3 < FColors.Count)) then Continue;
      if not ((S + 7 >= 0) and (S + 7 < FColors.Count)) then Continue;
      if not ((SW + 5 >= 0) and (SW + 5 < FColors.Count)) then Continue;

      with FColors do
      begin
        Average := (Data^[C + 1][3] +
          Data^[SW + 5][3] +
          Data^[S + 7][3] +
          Data^[W + 3][3]) * 0.25;
        if Average < 1 then
        begin
          Average := Average * FAAFactor;
          Data^[C + 1][3] := Average;
          Data^[SW + 5][3] := Average;
          Data^[S + 7][3] := Average;
          Data^[W + 3][3] := Average;
        end;
        Average := (Data^[C + 2][3] + Data^[S + 6][3]) * 0.5;
        if Average < 1 then
        begin
          Average := Average * FAAFactor;
          Data^[C + 2][3] := Average;
          Data^[S + 6][3] := Average;
        end;
        Average := (Data^[C + 4][3] + Data^[E + 8][3]) * 0.5;
        if Average < 1 then
        begin
          Average := Average * FAAFactor;
          Data^[C + 4][3] := Average;
          Data^[E + 8][3] := Average;
        end;
        Average := Data^[C][3];
        if Average < 1 then
        begin
          Average := Average * FAAFactor;
          Data^[C][3] := Average;
        end;
      end;
    end;
  end;
end;
{ @end $763080 }

{ @routine $764144 TOSWFOWRender_BuildList }
procedure TOSWFOWRender.BuildList(var RCI: TRenderContextInfo);
var
  CurrentColor: TVector;
  DepthWrite: Boolean;
  Face, Mode: Cardinal;
  BlendSource: TBlendFunction;
  BlendDestination: TDstBlendFunction;
  DepthTestEnabled, Texture2D, LightingEnabled, Blending, AlphaTestEnabled, ColorMaterialEnabled: Boolean;
begin
  if not FVisible or RCI.IgnoreMaterials or (FLineOfSight.FCount = 0) then Exit;
  BuildMesh;
  glGetFloatv($B00, @CurrentColor);
  DepthWrite := RCI.States.DepthWriteMask;
  DepthTestEnabled := stDepthTest in RCI.States.EnabledStates;
  Texture2D := stTexture2D in RCI.States.EnabledStates;
  LightingEnabled := stLighting in RCI.States.EnabledStates;
  Blending := stBlend in RCI.States.EnabledStates;
  AlphaTestEnabled := stAlphaTest in RCI.States.EnabledStates;
  BlendSource := RCI.States.BlendSourceAlpha;
  BlendDestination := RCI.States.BlendDestinationAlpha;
  ColorMaterialEnabled := stColorMaterial in RCI.States.EnabledStates;
  Face := RCI.States.ColorMaterialFace;
  Mode := RCI.States.ColorMaterialMode;
  RCI.States.SetDepthWriteMask(False);
  RCI.States.Disable(stDepthTest);
  if FFOWTextured then RCI.States.Enable(stTexture2D) else RCI.States.Disable(stTexture2D);
  RCI.States.Disable(stLighting);
  RCI.States.Enable(stBlend);
  RCI.States.Enable(stAlphaTest);
  RCI.States.SetBlendFunc(bfSrcAlpha, bfOneMinusSrcAlpha);
  RCI.States.SetGLColorMaterial($408, $1602);
  RCI.States.Enable(stColorMaterial);
  glEnableClientState($8074);
  glVertexPointer(3, $1406, 0, FVertices.Data);
  glEnableClientState($8076);
  glColorPointer(4, $1406, 0, FColors.Data);
  if FFOWTextured then
  begin
    glEnableClientState($8078);
    glTexCoordPointer(2, $1406, 0, FTexCoords.FList);
  end
  else glDisableClientState($8078);
  glDisableClientState($8075);
  if (FIndices <> nil) and (FIndices.Count > 0) then
  begin
    if GL_EXT_compiled_vertex_array and Assigned(glLockArraysEXT) and Assigned(glUnlockArraysEXT) then
      glLockArraysEXT(0, FVertices.Count);
    glDrawElements(4, FIndices.Count, $1405, FIndices.Data);
    if GL_EXT_compiled_vertex_array and Assigned(glLockArraysEXT) and Assigned(glUnlockArraysEXT) then
      glUnlockArraysEXT();
  end;
  if FFOWTextured then glDisableClientState($8078);
  glDisableClientState($8076);
  glDisableClientState($8074);
  RCI.States.SetGLState(stColorMaterial, ColorMaterialEnabled);
  RCI.States.SetGLColorMaterial(Face, Mode);
  RCI.States.SetBlendFunc(BlendSource, BlendDestination);
  RCI.States.SetGLState(stAlphaTest, AlphaTestEnabled);
  RCI.States.SetGLState(stBlend, Blending);
  RCI.States.SetGLState(stLighting, LightingEnabled);
  RCI.States.SetGLState(stTexture2D, Texture2D);
  RCI.States.SetGLState(stDepthTest, DepthTestEnabled);
  RCI.States.SetDepthWriteMask(DepthWrite);
  glColor4fv(@CurrentColor);
end;
{ @end $764144 }

{ @routine $76441C TOSWFOWRender_DoProgress }
procedure TOSWFOWRender.DoProgress(const Times: TProgressTimes);
begin
  if FVisible and (FLineOfSight.FCount > 0) and
    (FLineOfSight.FPlayers.Count + FLineOfSight.FObjects.Count > 0) then
  begin
    FCurrentTime := Times.NewTime;
    FLineOfSight.FCurrentTime := Times.NewTime;
    if not FBuildReady then
      Prepare;
    FLineOfSight.StepCalc;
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
end;
{ @end $764498 }

{ @routine $7644CC TOSWFOWRender_Prepare }
procedure TOSWFOWRender.Prepare;
var
  I: Integer;
  Lerp: TFOWLerpInfo;
begin
  if not (not FBuildReady and (FLineOfSight.FCount <> 0)) then Exit;
  FLineOfSight.FullCalc;
  for I := 0 to FLineOfSight.FCount - 1 do
  begin
    with FLineOfSight.FCells^[I] do
    begin
      FVisibility := FPendingVisibility;
      FChangeTime := FCurrentTime;
      FEndIndex := I;
    end;
    Lerp := FLerpData.FCells^[I];
    Lerp.FChangeTime := FCurrentTime;
    Lerp.FCurrentFog := FLineOfSight.FCells^[I].Alpha;
    Lerp.FStartFog := Lerp.FCurrentFog;
    Lerp.FTargetFog := Lerp.FCurrentFog;
  end;
  FBuildReady := True;
end;
{ @end $7644CC }

// @unit-initialization $7645B4
// @unit-finalization $764584
initialization
end.
