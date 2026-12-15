unit XArrowBrush;

interface

uses XSelectionBrush, OSWState, OSWGeometry, OSWMisc, OSWScene, OSWObjects, OSWTexture, OSWSerializer, XMaterialLibraryInterface, Classes;

type
  TXArrowBrush = class(TOSWBaseSceneObject) // @size $114
  public
    FMaterial: TOSWLibMaterial; // @offset $A0
    FOutline: TOSWLineBase; // @offset $A4
    FOnGetHeight: TXGetLineNodeEvent; // @offset $A8
    FStartPoint: TOSWCoordinates; // @offset $B0
    FEndPoint: TOSWCoordinates; // @offset $B4
    FArrowWidth: Single; // @offset $B8
    FArrowHeight: Single; // @offset $BC
    FArrowThickBase: Single; // @offset $C0
    FArrowThickMiddle: Single; // @offset $C4
    FArrowThickTop: Single; // @offset $C8
    FArrowMaterialWidth: Single; // @offset $CC
    FArrowOffsetBase: Single; // @offset $D0
    FArrowOffsetTop: Single; // @offset $D4
    FDrawStart: TAffineVector; // @offset $D8
    FDrawEnd: TAffineVector; // @offset $E4
    FFixedHeight: Boolean; // @offset $F0
    FDrawHeight: Single; // @offset $F4
    FSelectionCenter: TOSWCoordinates; // @offset $F8
    FSelectionStart: TOSWCoordinates; // @offset $FC
    FProcedural: Boolean; // @offset $100
    FMaterialName: AnsiString; // @offset $104
    FMaterialLibrary: TXMaterialLibraryInterface; // @offset $108
    FOverrideOpacity: Boolean; // @offset $10C
    FOpacity: Single; // @offset $110
    procedure SetProcedural(Value: Boolean); // @addr $59B22C
    procedure SetMaterialName(const Value: AnsiString); // @addr $59B504
    procedure SetMatLibrary(const Value: TXMaterialLibraryInterface); // @addr $59B554
    procedure SaveToFile(FileName: AnsiString); // @unbound
    procedure SaveToStruct(Node: TOSWParserStruct); // @unbound
    procedure LoadFromStruct(Node: TOSWParserStruct); // @addr $59B2B4
    function GetAngle: Single; // @addr $59B13C
    constructor Create(AOwner: TComponent); override; // @addr $59A0C8 @slot $2C
    destructor Destroy; override; // @addr $59A2C4
    function Blended: Boolean; override; // @addr $59A328 @slot $48
    procedure DefaultGetLineNode(const X, Z: Single; var Height: Single); // @addr $59B130 @ida "void __userpurge $name(void *Self@<eax>, float X@<^4>, float Z@<^0>, float *Height@<edx>);"
    procedure LoadFromFile(FileName: AnsiString); // @addr $59B23C
    procedure BuildList(var RCI: TRenderContextInfo); override; // @addr $59A32C @slot $90
  published
    property OnGetLineNode: TXGetLineNodeEvent read FOnGetHeight write FOnGetHeight;
    property LineStyle: TOSWLineBase read FOutline;
    property MaterialLibrary: TXMaterialLibraryInterface read FMaterialLibrary write SetMatLibrary;
    property MaterialName: AnsiString read FMaterialName write SetMaterialName;
    property StartPosition: TOSWCoordinates read FStartPoint;
    property EndPosition: TOSWCoordinates read FEndPoint;
    property DirectionStart: TOSWCoordinates read FSelectionCenter;
    property DirectionEnd: TOSWCoordinates read FSelectionStart;
    property Intersected: Boolean read FFixedHeight write FFixedHeight;
    property ZOffset: Single read FDrawHeight write FDrawHeight;
    property Angle: Single read GetAngle;
    property ArrowWidth: Single read FArrowWidth write FArrowWidth;
    property ArrowHeight: Single read FArrowHeight write FArrowHeight;
    property ArrowThickBase: Single read FArrowThickBase write FArrowThickBase;
    property ArrowThickMiddle: Single read FArrowThickMiddle write FArrowThickMiddle;
    property ArrowThickTop: Single read FArrowThickTop write FArrowThickTop;
    property ArrowOffsetBase: Single read FArrowOffsetBase write FArrowOffsetBase;
    property ArrowOffsetTop: Single read FArrowOffsetTop write FArrowOffsetTop;
    property Procedural: Boolean read FProcedural write SetProcedural;
    property ArrowMaterialWidth: Single read FArrowMaterialWidth write FArrowMaterialWidth;
    property BlendMode: Boolean read FOverrideOpacity write FOverrideOpacity;
    property Blend: Single read FOpacity write FOpacity;
  end;

implementation

uses SysUtils, OSWOpenGL, OSWXOpenGL;

{ @routine $59A0C8 TXArrowBrush_Create }
constructor TXArrowBrush.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FMaterial := nil;
  FMaterialLibrary := nil;
  FMaterialName := '';
  FOutline := TOSWLineBase.Create(Self);
  FOutline.LineColor.SetColorVector(clrYellow);
  FOutline.ObjectStyle := [osDirectDraw, osIgnoreDepthBuffer, osNoVisibilityCulling];
  FStartPoint := TOSWCoordinates.Create(nil);
  FStartPoint.AsAffineVector := NullVector;
  FEndPoint := TOSWCoordinates.Create(nil);
  FEndPoint.AsAffineVector := NullVector;
  FSelectionCenter := TOSWCoordinates.Create(nil);
  FSelectionCenter.AsAffineVector := NullVector;
  FSelectionStart := TOSWCoordinates.Create(nil);
  FSelectionStart.AsAffineVector := NullVector;
  FDrawStart := NullVector;
  FDrawEnd := NullVector;
  FOnGetHeight := nil;
  FDirection.AsVector := PointMake(0, 0, 1);
  FPosition.SetCoordinate(1, 0);
  ObjectStyle := [osDirectDraw, osIgnoreDepthBuffer, osNoVisibilityCulling];
  FArrowWidth := 0.1;
  FArrowHeight := 0.3;
  FArrowThickBase := 0.05;
  FArrowThickMiddle := 0.05;
  FArrowThickTop := 0.05;
  FArrowOffsetBase := 0.05;
  FArrowOffsetTop := 0.05;
  FArrowMaterialWidth := 1;
  SetProcedural(True);
end;
{ @end $59A0C8 }

{ @routine $59A2C4 TXArrowBrush_Destroy }
destructor TXArrowBrush.Destroy;
begin
  FStartPoint.Destroy;
  FEndPoint.Destroy;
  FOutline.Free;
  FSelectionCenter.Destroy;
  FSelectionStart.Destroy;
  inherited Destroy;
end;
{ @end $59A2C4 }

{ @routine $59A328 TXArrowBrush_Blended }
function TXArrowBrush.Blended: Boolean;
begin
  Result := True;
end;
{ @end $59A328 }

{ @routine $59A32C TXArrowBrush_BuildList }
procedure TXArrowBrush.BuildList(var RCI: TRenderContextInfo);
var
  GetHeight: TXGetLineNodeEvent;
  UnusedWidth: Single;
  HeadOffset, TailOffset, ShoulderWidth, TailWidth, MidWidth: TAffineVector;
  ForwardVector, RightVector: TAffineVector;
  TailRight, MidRight, ShoulderRight, HeadRight, HeadTip, HeadLeft, ShoulderLeft, MidLeft, TailLeft, TailTip: TAffineVector;
  HalfWidth, LengthVector: TAffineVector;
  Color: TVector;
  I, J: Integer;
begin
  if not RCI.IgnoreMaterials then
  begin
    if Assigned(FOnGetHeight) then GetHeight := FOnGetHeight
    else GetHeight := DefaultGetLineNode;
    ForwardVector := VectorSubtract(FEndPoint.AsAffineVector, FStartPoint.AsAffineVector);
    FDrawStart := FStartPoint.AsAffineVector;
    FDrawEnd := FEndPoint.AsAffineVector;
    if VectorLength(ForwardVector) > 0.00001 then
      ForwardVector := VectorNormalize(ForwardVector)
    else
    begin
      ForwardVector := VectorNormalize(VectorSubtract(FSelectionStart.AsAffineVector, FSelectionCenter.AsAffineVector));
      FDrawStart := FSelectionCenter.AsAffineVector;
      FDrawEnd := FSelectionStart.AsAffineVector;
      if VectorLength(ForwardVector) < 0.00001 then
      begin
        SetVector(ForwardVector, 0, 0, 1);
        SetVector(FDrawEnd, 0, 0, 1);
        SetVector(FDrawStart, 0, 0, 0);
      end;
    end;
    ForwardVector[1] := 0;
    RightVector := ForwardVector;
    RightVector := VectorRotateAroundY(RightVector, -Pi / 2);
    NormalizeVector(ForwardVector);
    NormalizeVector(RightVector);
    if FProcedural or (FMaterial = nil) then
    begin
      HeadOffset := VectorScale(ForwardVector, FArrowOffsetTop);
      TailOffset := VectorScale(ForwardVector, FArrowOffsetBase);
      ShoulderWidth := VectorScale(RightVector, FArrowThickTop);
      TailWidth := VectorScale(RightVector, FArrowThickBase);
      MidWidth := VectorScale(RightVector, FArrowThickMiddle);
      RightVector := VectorScale(RightVector, FArrowWidth);
      ForwardVector := VectorScale(ForwardVector, FArrowHeight);
      TailRight := VectorAdd(FStartPoint.AsAffineVector, TailWidth);
      ShoulderRight := VectorAdd(FEndPoint.AsAffineVector, ShoulderWidth);
      HeadRight := VectorAdd(FEndPoint.AsAffineVector, RightVector);
      HeadRight := VectorSubtract(HeadRight, HeadOffset);
      HeadTip := VectorAdd(FEndPoint.AsAffineVector, ForwardVector);
      HeadLeft := VectorSubtract(FEndPoint.AsAffineVector, RightVector);
      HeadLeft := VectorSubtract(HeadLeft, HeadOffset);
      ShoulderLeft := VectorSubtract(FEndPoint.AsAffineVector, ShoulderWidth);
      TailLeft := VectorSubtract(FStartPoint.AsAffineVector, TailWidth);
      TailTip := VectorAdd(FStartPoint.AsAffineVector, TailOffset);
      MidRight := VectorLerp(FStartPoint.AsAffineVector, FEndPoint.AsAffineVector, 0.5);
      MidLeft := MidRight;
      MidRight := VectorAdd(MidRight, MidWidth);
      MidLeft := VectorSubtract(MidLeft, MidWidth);
      FOutline.SetupLineStyle(RCI);
      glBegin(3);
      if FFixedHeight then
      begin
        TailTip[1] := FDrawHeight;
        glVertex3fv(@TailTip);
        TailRight[1] := FDrawHeight;
        glVertex3fv(@TailRight);
        MidRight[1] := FDrawHeight;
        glVertex3fv(@MidRight);
        ShoulderRight[1] := FDrawHeight;
        glVertex3fv(@ShoulderRight);
        HeadRight[1] := FDrawHeight;
        glVertex3fv(@HeadRight);
        HeadTip[1] := FDrawHeight;
        glVertex3fv(@HeadTip);
        HeadLeft[1] := FDrawHeight;
        glVertex3fv(@HeadLeft);
        ShoulderLeft[1] := FDrawHeight;
        glVertex3fv(@ShoulderLeft);
        MidLeft[1] := FDrawHeight;
        glVertex3fv(@MidLeft);
        TailLeft[1] := FDrawHeight;
        glVertex3fv(@TailLeft);
      end
      else
      begin
        GetHeight(TailTip[0], -TailTip[2], TailTip[1]);
        glVertex3fv(@TailTip);
        GetHeight(TailRight[0], -TailRight[2], TailRight[1]);
        glVertex3fv(@TailRight);
        GetHeight(MidRight[0], -MidRight[2], MidRight[1]);
        glVertex3fv(@MidRight);
        GetHeight(ShoulderRight[0], -ShoulderRight[2], ShoulderRight[1]);
        glVertex3fv(@ShoulderRight);
        GetHeight(HeadRight[0], -HeadRight[2], HeadRight[1]);
        glVertex3fv(@HeadRight);
        GetHeight(HeadTip[0], -HeadTip[2], HeadTip[1]);
        glVertex3fv(@HeadTip);
        GetHeight(HeadLeft[0], -HeadLeft[2], HeadLeft[1]);
        glVertex3fv(@HeadLeft);
        GetHeight(ShoulderLeft[0], -ShoulderLeft[2], ShoulderLeft[1]);
        glVertex3fv(@ShoulderLeft);
        GetHeight(MidLeft[0], -MidLeft[2], MidLeft[1]);
        glVertex3fv(@MidLeft);
        GetHeight(TailLeft[0], -TailLeft[2], TailLeft[1]);
        glVertex3fv(@TailLeft);
      end;
      glVertex3fv(@TailTip);
      glEnd;
      FOutline.RestoreLineStyle(RCI);
    end
    else
    begin
      HalfWidth := VectorScale(RightVector, FArrowMaterialWidth / 2);
      LengthVector := VectorScale(ForwardVector, VectorDistance(FEndPoint.AsAffineVector, FStartPoint.AsAffineVector));
      FMaterial.Material.Apply(RCI);
      if FOverrideOpacity then
      begin
        RCI.States.SetGLState(stBlend);
        RCI.States.SetGLState(stAlphaTest);
        RCI.States.SetBlendFunc(bfSrcAlpha, bfOneMinusSrcAlpha);
        RCI.States.SetGLColorMaterial($408, $1602);
        if FMaterial.Material.LibMaterial <> nil then
          Color := FMaterial.Material.LibMaterial.Material.FrontProperties.Diffuse.Channels
        else Color := FMaterial.Material.FrontProperties.Diffuse.Channels;
        Color[3] := Color[3] * FOpacity;
        glColor4fv(@Color);
      end;
      repeat
        for I := 0 to 3 do
        begin
          TailRight := VectorSubtract(FDrawStart, HalfWidth);
          TailRight := VectorAdd(TailRight, VectorScale(HalfWidth, 2 * I / 4));
          MidRight := VectorAdd(TailRight, VectorScale(HalfWidth, 0.5));
          if FFixedHeight then
          begin
            TailRight[1] := FDrawHeight;
            MidRight[1] := FDrawHeight;
          end
          else
          begin
            GetHeight(TailRight[0], -TailRight[2], TailRight[1]);
            GetHeight(MidRight[0], -MidRight[2], MidRight[1]);
          end;
          glBegin(5);
          glNormal3fv(@YVector);
          xglTexCoord2f((I + 1) / 4, 0);
          glVertex3fv(@MidRight);
          xglTexCoord2f(I / 4, 0);
          glVertex3fv(@TailRight);
          for J := 0 to 3 do
          begin
            ShoulderRight := VectorAdd(MidRight, VectorScale(LengthVector, 0.25));
            HeadRight := VectorAdd(TailRight, VectorScale(LengthVector, 0.25));
            if FFixedHeight then
            begin
              ShoulderRight[1] := FDrawHeight;
              HeadRight[1] := FDrawHeight;
            end
            else
            begin
              GetHeight(ShoulderRight[0], -ShoulderRight[2], ShoulderRight[1]);
              GetHeight(HeadRight[0], -HeadRight[2], HeadRight[1]);
            end;
            xglTexCoord2f((I + 1) / 4, (J + 1) / 4);
            glVertex3fv(@ShoulderRight);
            xglTexCoord2f(I / 4, (J + 1) / 4);
            glVertex3fv(@HeadRight);
            TailRight := HeadRight;
            MidRight := ShoulderRight;
          end;
          glEnd;
        end;
      until not FMaterial.Material.UnApply(RCI);
    end;
  end;
end;
{ @end $59A32C }

{ @routine $59B130 TXArrowBrush_DefaultGetLineNode }
procedure TXArrowBrush.DefaultGetLineNode(const X, Z: Single; var Height: Single);
begin
  Height := 0;
end;
{ @end $59B130 }

{ @routine $59B13C TXArrowBrush_GetAngle }
function TXArrowBrush.GetAngle: Single;
var
  Axis, Direction, Cross: TAffineVector;
  SquaredLength: Single;
begin
  SetVector(Axis, 0, 0, 1);
  Direction := VectorSubtract(FDrawStart, FDrawEnd);
  Direction[1] := 0;
  SquaredLength := VectorNorm(Direction);
  if SquaredLength > 0.00001 then
  begin
    Result := RadToDeg(ArcCos(VectorAngleCosine(Axis, VectorScale(Direction, 1 / Sqrt(SquaredLength)))));
    Cross := VectorCrossProduct(Direction, Axis);
    if Cross[1] >= 0 then Result := 360 - Result;
  end
  else Result := 0;
end;
{ @end $59B13C }

{ @routine $59B22C TXArrowBrush_SetProcedural }
procedure TXArrowBrush.SetProcedural(Value: Boolean);
begin
  if FProcedural <> Value then FProcedural := Value;
end;
{ @end $59B22C }

{ @routine $59B23C TXArrowBrush_LoadFromFile }
procedure TXArrowBrush.LoadFromFile(FileName: AnsiString);
var
  Parser: TOSWParserEx;
begin
  Parser := TOSWParserEx.Create;
  if Parser.LoadFromFile(FileName) then LoadFromStruct(Parser.GetSection(0));
  Parser.Free;
end;
{ @end $59B23C }

{ @routine $59B2B4 TXArrowBrush_LoadFromStruct }
procedure TXArrowBrush.LoadFromStruct(Node: TOSWParserStruct);
begin
  if Node <> nil then
  begin
    FArrowWidth := Node.ReadAsSingle('ArrowWidth', 0.1);
    FArrowHeight := Node.ReadAsSingle('ArrowHeight', 0.3);
    FArrowThickBase := Node.ReadAsSingle('ArrowThickBase', 0.05);
    FArrowThickMiddle := Node.ReadAsSingle('ArrowThickMiddle', 0.05);
    FArrowThickTop := Node.ReadAsSingle('ArrowThickTop', 0.05);
    FArrowMaterialWidth := Node.ReadAsSingle('ArrowMaterialWidth', 1);
    FArrowOffsetBase := Node.ReadAsSingle('ArrowOffsetBase', 0.05);
    FArrowOffsetTop := Node.ReadAsSingle('ArrowOffsetTop', 0.05);
    SetProcedural(Node.ReadAsBoolean('Procedural', True));
    SetMaterialName(Node.ReadAsString('MaterialName', ''));
    FOutline.LoadFromStruct(Node.GetChild('LineSetup'));
  end;
end;
{ @end $59B2B4 }

procedure TXArrowBrush.SaveToFile(FileName: AnsiString);
var
  Parser: TOSWParserEx;
begin
  Parser := TOSWParserEx.Create;
  SaveToStruct(Parser.AddSection(nil, '', '', ''));
  Parser.SaveToFile(FileName);
  Parser.Free;
end;

procedure TXArrowBrush.SaveToStruct(Node: TOSWParserStruct);
begin
  if Node <> nil then
    with Node do
    begin
      WriteAsSingle('ArrowWidth', FArrowWidth);
      WriteAsSingle('ArrowHeight', FArrowHeight);
      WriteAsSingle('ArrowThickBase', FArrowThickBase);
      WriteAsSingle('ArrowThickMiddle', FArrowThickMiddle);
      WriteAsSingle('ArrowThickTop', FArrowThickTop);
      WriteAsSingle('ArrowMaterialWidth', FArrowMaterialWidth);
      WriteAsSingle('ArrowOffsetBase', FArrowOffsetBase);
      WriteAsSingle('ArrowOffsetTop', FArrowOffsetTop);
      WriteAsBoolean('Procedural', FProcedural);
      WriteAsString('MaterialName', FMaterialName);
      FOutline.SaveToStruct(AddChild('LineSetup'));
    end;
end;

{ @routine $59B504 TXArrowBrush_SetMaterialName }
procedure TXArrowBrush.SetMaterialName(const Value: AnsiString);
begin
  if not SameText(FMaterialName, Value) then
  begin
    FMaterialName := Value;
    if FMaterialLibrary <> nil then
      FMaterial := FMaterialLibrary.GetMaterialLib(FMaterialName)
    else FMaterial := nil;
  end;
end;
{ @end $59B504 }

{ @routine $59B554 TXArrowBrush_SetMatLibrary }
procedure TXArrowBrush.SetMatLibrary(const Value: TXMaterialLibraryInterface);
begin
  FMaterialLibrary := Value;
  if FMaterialLibrary <> nil then FMaterial := FMaterialLibrary.GetMaterialLib(FMaterialName)
  else FMaterial := nil;
end;
{ @end $59B554 }

// @unit-initialization $59B5B8
// @unit-finalization $59B588
initialization
end.
