unit OSWGraph;

interface

uses OSWState, OSWMisc, OSWScene, OSWGeometry, Classes, OSWObjects, OSWVectorTypes, OSWTexture;

type
  TXYZGridPart = (gpX, gpY, gpZ); // @size $01
  TXYZGridParts = set of TXYZGridPart; // @size $01
  TXYZGridLinesStyle = (glsLine, glsSegments); // @size $01

  TOSWSamplingScale = class(TOSWUpdateAbleObject) // @size $28
  public
    Minimum: Single; // @offset $18
    Maximum: Single; // @offset $1C
    FOrigin: Single; // @offset $20
    FStep: Single; // @offset $24
    constructor Create(AOwner: TPersistent); override; // @addr $541DF8 @slot $0C
    destructor Destroy; override; // @addr $541E34
    procedure Assign(Source: TPersistent); override; // @addr $541E5C @slot $08
    procedure SetMin(Value: Single); // @addr $541EA8
    procedure SetMax(Value: Single); // @addr $541ED0
    procedure SetOrigin(Value: Single); // @addr $541EF8
    procedure SetStep(Value: Single); // @addr $541F0C
    procedure SetBaseStepMaxToVars(var Base, Step, Max: Single; SamplingEnabled: Boolean); // @unbound
    function StepBase: Single; // @addr $541F40
    function MaxStepCount: Integer; // @addr $541FB8
    function IsValid: Boolean; // @addr $541FD8
  published
    property Min: Single read Minimum write SetMin;
    property Max: Single read Maximum write SetMax;
    property Origin: Single read FOrigin write SetOrigin;
    property Step: Single read FStep write SetStep;
  end;

  THeightFieldTexCoord = TTexPoint;
  THeightFieldGetHeightEvent = procedure(const x, y: Single; var z: Single; var color: TVector4f; var texPoint: TTexPoint) of object;
  THeightFieldGetHeight2Event = procedure(Sender: TObject; const x, y: Single; var z: Single; var color: TVector4f; var texPoint: TTexPoint) of object;
  THeightFieldOption = (hfoTextureCoordinates, hfoTwoSided); // @size $01
  THeightFieldOptions = set of THeightFieldOption; // @size $01
  THeightFieldColorMode = (hfcmNone, hfcmEmission, hfcmAmbient, hfcmDiffuse, hfcmAmbientAndDiffuse); // @size $01
  TRowData = packed record // @size $28
    Color: TVector4f; // @offset $00
    Height: Single; // @offset $10
    TexCoord: THeightFieldTexCoord; // @offset $14
    Normal: TAffineVector; // @offset $1C
  end;
  THeightFieldRow = array[0..33554431] of TRowData;
  PRowData = ^THeightFieldRow;

  TOSWHeightField = class(TOSWSceneObject) // @size $D4
  private
    FOnGetHeight: THeightFieldGetHeightEvent; // @offset $A8
    FOnGetHeight2: THeightFieldGetHeight2Event; // @offset $B0
  public
    XSampling: TOSWSamplingScale; // @offset $B8
    YSampling: TOSWSamplingScale; // @offset $BC
    XSamplingUnbounded: TOSWSamplingScale; // @offset $C0
    YSamplingUnbounded: TOSWSamplingScale; // @offset $C4
  private
    FOptions: THeightFieldOptions; // @offset $C8
    FTriangleCount: Integer; // @offset $CC
    FColorMode: THeightFieldColorMode; // @offset $D0
    procedure DefaultHeightField(const X, Y: Single; var Height: Single; var Color: TVector4f; var TexCoord: THeightFieldTexCoord); // @addr $542994
    procedure Height2Field(const X, Y: Single; var Height: Single; var Color: TVector4f; var TexCoord: THeightFieldTexCoord); // @addr $542A00
  public
    constructor Create(AOwner: TComponent); override; // @addr $541FE8 @slot $2C
    destructor Destroy; override; // @addr $542088
    procedure Assign(Source: TPersistent); override; // @addr $5420DC @slot $08
    procedure NotifyChange(Sender: TObject); override; // @addr $54216C @slot $34
    procedure BuildList(var RCI: TRenderContextInfo); override; // @addr $5422C0 @slot $90
    procedure SetXSamplingScale(Value: TOSWSamplingScale); // @addr $5428DC
    procedure SetYSamplingScale(Value: TOSWSamplingScale); // @addr $5428E8
    procedure SetXSamplingScaleUnbounded(Value: TOSWSamplingScale); // @addr $5428F4
    procedure SetYSamplingScaleUnbounded(Value: TOSWSamplingScale); // @addr $542900
    procedure SetOptions(const Value: THeightFieldOptions); // @addr $54290C
    procedure SetOnGetHeight(const Value: THeightFieldGetHeightEvent); // @addr $542934
    procedure SetOnGetHeight2(const Value: THeightFieldGetHeight2Event); // @addr $542958
    procedure SetColorMode(Value: THeightFieldColorMode); // @addr $54297C
  published
    property XSamplingScale: TOSWSamplingScale read XSampling write SetXSamplingScale;
    property YSamplingScale: TOSWSamplingScale read YSampling write SetYSamplingScale;
    property ColorMode: THeightFieldColorMode read FColorMode write SetColorMode default hfcmNone;
    property Options: THeightFieldOptions read FOptions write SetOptions default [hfoTwoSided];
    property OnGetHeight: THeightFieldGetHeightEvent read FOnGetHeight write SetOnGetHeight;
    property OnGetHeight2: THeightFieldGetHeight2Event read FOnGetHeight2 write SetOnGetHeight2;
    property XSamplingScaleUnbounded: TOSWSamplingScale read XSamplingUnbounded write SetXSamplingScaleUnbounded;
    property YSamplingScaleUnbounded: TOSWSamplingScale read YSamplingUnbounded write SetYSamplingScaleUnbounded;
  end;

  TOSWXYZGrid = class(TOSWLineBase) // @size $EC
  private
    FXSamplingScale: TOSWSamplingScale; // @offset $DC
    FYSamplingScale: TOSWSamplingScale; // @offset $E0
    FZSamplingScale: TOSWSamplingScale; // @offset $E4
    FParts: TXYZGridParts; // @offset $E8
    FLinesStyle: TXYZGridLinesStyle; // @offset $E9
    FLinesSmoothing: Boolean; // @offset $EA
    procedure SetXSamplingScale(const Value: TOSWSamplingScale); // @unbound
    procedure SetYSamplingScale(const Value: TOSWSamplingScale); // @unbound
    procedure SetZSamplingScale(const Value: TOSWSamplingScale); // @unbound
    procedure SetParts(const Value: TXYZGridParts); // @unbound
    procedure SetLinesStyle(const Value: TXYZGridLinesStyle); // @unbound
    procedure SetLinesSmoothing(const Value: Boolean); // @unbound
  public
    constructor Create(AOwner: TComponent); override; // @unbound
    destructor Destroy; override; // @unbound
    procedure Assign(Source: TPersistent); override; // @unbound
    procedure NotifyChange(Sender: TObject); override; // @unbound
    procedure BuildList(var RCI: TRenderContextInfo); override; // @unbound
  published
    property XSamplingScale: TOSWSamplingScale read FXSamplingScale write SetXSamplingScale;
    property YSamplingScale: TOSWSamplingScale read FYSamplingScale write SetYSamplingScale;
    property ZSamplingScale: TOSWSamplingScale read FZSamplingScale write SetZSamplingScale;
    property Parts: TXYZGridParts read FParts write SetParts default [gpX, gpY];
    property LinesStyle: TXYZGridLinesStyle read FLinesStyle write SetLinesStyle default glsSegments;
    property LinesSmoothing: Boolean read FLinesSmoothing write SetLinesSmoothing;
  end;

implementation
// @unit-initialization $542A58
// @unit-finalization $542A28

uses OSWOpenGL, OSWXOpenGL;

const
  HeightFieldColorMaterial: array[1..4] of Cardinal = ($1600, $1200, $1201, $1602); // @addr $8F6148
  HeightFieldPolygonMode: array[0..2] of Cardinal = ($1B02, $1B01, $1B00); // @addr $8F6158

{ @routine $541DF8 TOSWSamplingScale_Create }
constructor TOSWSamplingScale.Create(AOwner: TPersistent);
begin
  inherited Create(AOwner);
  FStep := 0.1;
end;
{ @end $541DF8 }

{ @routine $541E34 TOSWSamplingScale_Destroy }
destructor TOSWSamplingScale.Destroy;
begin
  inherited Destroy;
end;
{ @end $541E34 }

{ @routine $541E5C TOSWSamplingScale_Assign }
procedure TOSWSamplingScale.Assign(Source: TPersistent);
begin
  if Source is TOSWSamplingScale then
  begin
    Minimum := TOSWSamplingScale(Source).Minimum;
    Maximum := TOSWSamplingScale(Source).Maximum;
    FOrigin := TOSWSamplingScale(Source).Origin;
    FStep := TOSWSamplingScale(Source).Step;
    NotifyChange(Self);
  end
  else
    inherited Assign(Source);
end;
{ @end $541E5C }

{ @routine $541EA8 TOSWSamplingScale_SetMin }
procedure TOSWSamplingScale.SetMin(Value: Single);
begin
  Minimum := Value;
  if Maximum < Minimum then
    Maximum := Minimum;
  NotifyChange(Self);
end;
{ @end $541EA8 }

{ @routine $541ED0 TOSWSamplingScale_SetMax }
procedure TOSWSamplingScale.SetMax(Value: Single);
begin
  Maximum := Value;
  if Minimum > Maximum then
    Minimum := Maximum;
  NotifyChange(Self);
end;
{ @end $541ED0 }

{ @routine $541EF8 TOSWSamplingScale_SetOrigin }
procedure TOSWSamplingScale.SetOrigin(Value: Single);
begin
  FOrigin := Value;
  NotifyChange(Self);
end;
{ @end $541EF8 }

{ @routine $541F0C TOSWSamplingScale_SetStep }
procedure TOSWSamplingScale.SetStep(Value: Single);
begin
  if Value > 0 then
    FStep := Value
  else
    FStep := 1;
  NotifyChange(Self);
end;
{ @end $541F0C }

{ @routine $541F40 TOSWSamplingScale_StepBase }
function TOSWSamplingScale.StepBase: Single;
begin
  if Origin <> Minimum then
  begin
    Result := (Origin - Minimum) / Step;
    if Result >= 0 then
      Result := OSWGeometry.Trunc(Result)
    else
      Result := OSWGeometry.Trunc(Result) - 1;
    Result := Origin - Step * Result;
  end
  else
    Result := Minimum;
end;
{ @end $541F40 }

{ @routine $541FB8 TOSWSamplingScale_MaxStepCount }
function TOSWSamplingScale.MaxStepCount: Integer;
begin
  Result := OSWGeometry.Round(0.5 + (Maximum - Minimum) / Step);
end;
{ @end $541FB8 }

{ @routine $541FD8 TOSWSamplingScale_IsValid }
function TOSWSamplingScale.IsValid: Boolean;
begin
  Result := Maximum <> Minimum;
end;
{ @end $541FD8 }

procedure TOSWSamplingScale.SetBaseStepMaxToVars(var Base, Step, Max: Single; SamplingEnabled: Boolean);
begin
  Step := FStep;
  if SamplingEnabled then
  begin
    Base := StepBase;
    Max := Maximum + ((Maximum - Base) / Step) * 1E-6;
  end
  else
  begin
    Base := FOrigin;
    Max := Base;
  end;
end;

{ @routine $541FE8 TOSWHeightField_Create }
constructor TOSWHeightField.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  ObjectStyle := ObjectStyle + [osDoesTemperWithColorsOrFaceWinding];
  XSampling := TOSWSamplingScale.Create(Self);
  YSampling := TOSWSamplingScale.Create(Self);
  XSamplingUnbounded := TOSWSamplingScale.Create(Self);
  YSamplingUnbounded := TOSWSamplingScale.Create(Self);
  FOptions := [hfoTwoSided];
end;
{ @end $541FE8 }

{ @routine $542088 TOSWHeightField_Destroy }
destructor TOSWHeightField.Destroy;
begin
  XSampling.Free;
  YSampling.Free;
  XSamplingUnbounded.Free;
  YSamplingUnbounded.Free;
  inherited Destroy;
end;
{ @end $542088 }

{ @routine $5420DC TOSWHeightField_Assign }
procedure TOSWHeightField.Assign(Source: TPersistent);
begin
  if Source is TOSWHeightField then
  begin
    SetXSamplingScale(TOSWHeightField(Source).XSampling);
    SetYSamplingScale(TOSWHeightField(Source).YSampling);
    SetXSamplingScaleUnbounded(TOSWHeightField(Source).XSamplingUnbounded);
    SetYSamplingScaleUnbounded(TOSWHeightField(Source).YSamplingUnbounded);
    FOnGetHeight := TOSWHeightField(Source).FOnGetHeight;
    FOptions := TOSWHeightField(Source).FOptions;
    FColorMode := TOSWHeightField(Source).FColorMode;
  end
  else
    inherited Assign(Source);
end;
{ @end $5420DC }

{ @routine $54216C TOSWHeightField_NotifyChange }
procedure TOSWHeightField.NotifyChange(Sender: TObject);
begin
end;
{ @end $54216C }

{ @routine $5422C0 TOSWHeightField_BuildList }
procedure TOSWHeightField.BuildList(var RCI: TRenderContextInfo);
var
  SavedFrontMode, SavedBackMode, SavedMaterialFace, SavedMaterialMode: Cardinal;
  SavedCullFace, SavedColorMaterial: Boolean;
  NX, M, K: Integer;
  X, Y, X1, Y1, Y2, XStep, YStep, XBase, DX, DY: Single;
  InvXStep, InvYStep: Single;
  Row: array[0..2] of PRowData;
  RowTop, RowMid, RowBottom: PRowData;
  Sample: THeightFieldGetHeightEvent;

  // @nested $542170 IssuePoint
  procedure IssuePoint(var X, Y: Single; const Point: TRowData); // @addr $542170
  begin
    with Point do
    begin
      glNormal3fv(@Normal);
      if FColorMode <> hfcmNone then
        glColor4fv(@Color);
      if hfoTextureCoordinates in FOptions then
        xglTexCoord2fv(@TexCoord);
      glVertex4f(X, Y, Height, 1);
    end;
  end;

  // @nested $5421CC RenderRow
  procedure RenderRow(HighRow, LowRow: PRowData); // @addr $5421CC
  var
    K: Integer;
  begin
    X := XBase;
    IssuePoint(X, Y1, LowRow^[0]);
    IssuePoint(X, Y1, LowRow^[0]);
    for K := 0 to M - 1 do
    begin
      IssuePoint(X, Y1, LowRow^[K]);
      IssuePoint(X, Y2, HighRow^[K]);
      X := X + XStep;
    end;
    X := X - XStep;
    IssuePoint(X, Y2, HighRow^[M - 1]);
    IssuePoint(X, Y2, HighRow^[M - 1]);
  end;

begin
  if not (XSampling.IsValid and YSampling.IsValid) then
    Exit;
  if Assigned(FOnGetHeight) and not (csDesigning in ComponentState) then
    Sample := FOnGetHeight
  else if Assigned(FOnGetHeight2) and not (csDesigning in ComponentState) then
    Sample := Height2Field
  else
    Sample := DefaultHeightField;

  NX := (XSampling.MaxStepCount + 1) * SizeOf(TRowData);
  for K := 0 to 2 do
  begin
    GetMem(Row[K], NX);
    FillChar(Row[K]^[0], NX, 0);
  end;
  try
    XBase := XSampling.StepBase;
    XStep := XSampling.Step;
    InvXStep := 1 / XStep;
    YStep := YSampling.Step;
    InvYStep := 1 / YStep;
    if (hfoTwoSided in FOptions) or (FColorMode <> hfcmNone) then
    begin
      if hfoTwoSided in FOptions then
      begin
        SavedFrontMode := RCI.States.FrontPolygonMode;
        SavedBackMode := RCI.States.BackPolygonMode;
        SavedCullFace := stCullFace in RCI.States.EnabledStates;
        RCI.States.Disable(stCullFace);
        RCI.States.SetGLPolygonMode($0408, HeightFieldPolygonMode[Ord(Material.FrontProperties.PolygonMode)]);
      end;
      if FColorMode <> hfcmNone then
      begin
        SavedColorMaterial := stColorMaterial in RCI.States.EnabledStates;
        SavedMaterialFace := RCI.States.ColorMaterialFace;
        SavedMaterialMode := RCI.States.ColorMaterialMode;
        RCI.States.Enable(stColorMaterial);
        RCI.States.SetGLColorMaterial($0408, HeightFieldColorMaterial[Ord(FColorMode)]);
        RCI.States.SetGLMaterialColors($0404, OSWTexture.clrBlack, OSWTexture.clrGray20,
          OSWTexture.clrGray80, OSWTexture.clrBlack, 0);
        RCI.States.SetGLMaterialColors($0405, OSWTexture.clrBlack, OSWTexture.clrGray20,
          OSWTexture.clrGray80, OSWTexture.clrBlack, 0);
      end;
    end;

    glBegin($0005);
    RowBottom := nil;
    RowMid := nil;
    NX := 0;
    Y := YSampling.StepBase;
    Y1 := Y;
    Y2 := Y;
    while Y <= YSampling.Maximum do
    begin
      RowTop := RowMid;
      RowMid := RowBottom;
      RowBottom := Row[NX mod 3];
      X := XBase;
      M := 0;
      while X < XSampling.Maximum do
      begin
        with RowBottom^[M] do
        begin
          with TexCoord do
          begin
            S := X;
            T := Y;
          end;
          Sample(X, Y, Height, Color, TexCoord);
        end;
        Inc(M);
        X := X + XStep;
      end;

      if Assigned(RowMid) then
        for K := 0 to M - 1 do
        begin
          if K > 0 then DX := (RowMid^[K - 1].Height - RowMid^[K].Height) * InvXStep else DX := 0;
          if K < M - 1 then DX := DX + (RowMid^[K].Height - RowMid^[K + 1].Height) * InvXStep;
          if Assigned(RowTop) then DY := (RowTop^[K].Height - RowMid^[K].Height) * InvYStep else DY := 0;
          if Assigned(RowBottom) then DY := DY + (RowMid^[K].Height - RowBottom^[K].Height) * InvYStep;
          RowMid^[K].Normal := VectorNormalize(AffineVectorMake(DX, DY, 1));
        end;
      if NX > 1 then
        RenderRow(RowTop, RowMid);
      Inc(NX);
      Y2 := Y1;
      Y1 := Y;
      Y := Y + YStep;
    end;

    for K := 0 to M - 1 do
    begin
      if K > 0 then DX := (RowBottom^[K - 1].Height - RowBottom^[K].Height) * InvXStep else DX := 0;
      if K < M - 1 then DX := DX + (RowBottom^[K].Height - RowBottom^[K + 1].Height) * InvXStep;
      if Assigned(RowMid) then DY := (RowMid^[K].Height - RowBottom^[K].Height) * InvYStep else DY := 0;
      RowBottom^[K].Normal := VectorNormalize(AffineVectorMake(DX, DY, 1));
    end;
    if Assigned(RowMid) and Assigned(RowBottom) then
      RenderRow(RowMid, RowBottom);
    glEnd;

    FTriangleCount := 2 * (NX - 1) * (M - 1);
    if (hfoTwoSided in FOptions) or (FColorMode <> hfcmNone) then
    begin
      if hfoTwoSided in FOptions then
      begin
        RCI.States.SetGLState(stCullFace, SavedCullFace);
        RCI.States.SetGLPolygonMode($0404, SavedFrontMode);
        RCI.States.SetGLPolygonMode($0405, SavedBackMode);
      end;
      if FColorMode <> hfcmNone then
      begin
        RCI.States.SetGLState(stColorMaterial, SavedColorMaterial);
        RCI.States.SetGLColorMaterial(SavedMaterialFace, SavedMaterialMode);
      end;
    end;
  finally
    FreeMem(Row[0]);
    FreeMem(Row[1]);
    FreeMem(Row[2]);
  end;
end;
{ @end $5422C0 }

{ @routine $5428DC TOSWHeightField_SetXSamplingScale }
procedure TOSWHeightField.SetXSamplingScale(Value: TOSWSamplingScale);
begin
  XSampling.Assign(Value);
end;
{ @end $5428DC }

{ @routine $5428E8 TOSWHeightField_SetYSamplingScale }
procedure TOSWHeightField.SetYSamplingScale(Value: TOSWSamplingScale);
begin
  YSampling.Assign(Value);
end;
{ @end $5428E8 }

{ @routine $5428F4 TOSWHeightField_SetXSamplingScaleUnbounded }
procedure TOSWHeightField.SetXSamplingScaleUnbounded(Value: TOSWSamplingScale);
begin
  XSamplingUnbounded.Assign(Value);
end;
{ @end $5428F4 }

{ @routine $542900 TOSWHeightField_SetYSamplingScaleUnbounded }
procedure TOSWHeightField.SetYSamplingScaleUnbounded(Value: TOSWSamplingScale);
begin
  YSamplingUnbounded.Assign(Value);
end;
{ @end $542900 }

{ @routine $54290C TOSWHeightField_SetOptions }
procedure TOSWHeightField.SetOptions(const Value: THeightFieldOptions);
begin
  if FOptions <> Value then
  begin
    FOptions := Value;
    StructureChanged;
  end;
end;
{ @end $54290C }

{ @routine $542934 TOSWHeightField_SetOnGetHeight }
procedure TOSWHeightField.SetOnGetHeight(const Value: THeightFieldGetHeightEvent);
begin
  FOnGetHeight := Value;
  StructureChanged;
end;
{ @end $542934 }

{ @routine $542958 TOSWHeightField_SetOnGetHeight2 }
procedure TOSWHeightField.SetOnGetHeight2(const Value: THeightFieldGetHeight2Event);
begin
  FOnGetHeight2 := Value;
  StructureChanged;
end;
{ @end $542958 }

{ @routine $54297C TOSWHeightField_SetColorMode }
procedure TOSWHeightField.SetColorMode(Value: THeightFieldColorMode);
begin
  if Value <> FColorMode then
  begin
    FColorMode := Value;
    StructureChanged;
  end;
end;
{ @end $54297C }

{ @routine $542994 TOSWHeightField_DefaultHeightField }
procedure TOSWHeightField.DefaultHeightField(const X, Y: Single; var Height: Single;
  var Color: TVector4f; var TexCoord: THeightFieldTexCoord);
begin
  Height := VectorNorm(X, Y);
  Height := Cos(Height * 12) / (2 * (Height * 6.28 + 1));
  Color := OSWTexture.clrGray80;
end;
{ @end $542994 }

{ @routine $542A00 TOSWHeightField_Height2Field }
procedure TOSWHeightField.Height2Field(const X, Y: Single; var Height: Single;
  var Color: TVector4f; var TexCoord: THeightFieldTexCoord);
begin
  FOnGetHeight2(Self, X, Y, Height, Color, TexCoord);
end;
{ @end $542A00 }

constructor TOSWXYZGrid.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FXSamplingScale := TOSWSamplingScale.Create(Self);
  FYSamplingScale := TOSWSamplingScale.Create(Self);
  FZSamplingScale := TOSWSamplingScale.Create(Self);
  FParts := [gpX, gpY];
  FLinesStyle := glsSegments;
end;

destructor TOSWXYZGrid.Destroy;
begin
  FXSamplingScale.Free;
  FYSamplingScale.Free;
  FZSamplingScale.Free;
  inherited Destroy;
end;

procedure TOSWXYZGrid.Assign(Source: TPersistent);
begin
  if Source is TOSWXYZGrid then
  begin
    XSamplingScale := TOSWXYZGrid(Source).XSamplingScale;
    YSamplingScale := TOSWXYZGrid(Source).YSamplingScale;
    ZSamplingScale := TOSWXYZGrid(Source).ZSamplingScale;
    FParts := TOSWXYZGrid(Source).FParts;
    FLinesStyle := TOSWXYZGrid(Source).FLinesStyle;
  end;
  inherited Assign(Source);
end;

procedure TOSWXYZGrid.SetXSamplingScale(const Value: TOSWSamplingScale);
begin
  FXSamplingScale.Assign(Value);
end;

procedure TOSWXYZGrid.SetYSamplingScale(const Value: TOSWSamplingScale);
begin
  FYSamplingScale.Assign(Value);
end;

procedure TOSWXYZGrid.SetZSamplingScale(const Value: TOSWSamplingScale);
begin
  FZSamplingScale.Assign(Value);
end;

procedure TOSWXYZGrid.SetParts(const Value: TXYZGridParts);
begin
  if FParts <> Value then
  begin
    FParts := Value;
    StructureChanged;
  end;
end;

procedure TOSWXYZGrid.SetLinesStyle(const Value: TXYZGridLinesStyle);
begin
  if FLinesStyle <> Value then
  begin
    FLinesStyle := Value;
    StructureChanged;
  end;
end;

procedure TOSWXYZGrid.SetLinesSmoothing(const Value: Boolean);
begin
  if FLinesSmoothing <> Value then
  begin
    FLinesSmoothing := Value;
    StructureChanged;
  end;
end;

procedure TOSWXYZGrid.NotifyChange(Sender: TObject);
begin
  if Sender is TOSWSamplingScale then
    StructureChanged;
  inherited NotifyChange(Sender);
end;

procedure TOSWXYZGrid.BuildList(var RCI: TRenderContextInfo);
var
  XBase, X, XStep, XMax, YBase, Y, YStep, YMax, ZBase, Z, ZStep, ZMax: Single;
begin
  SetupLineStyle(RCI);
  XSamplingScale.SetBaseStepMaxToVars(XBase, XStep, XMax, (gpX in Parts));
  YSamplingScale.SetBaseStepMaxToVars(YBase, YStep, YMax, (gpY in Parts));
  ZSamplingScale.SetBaseStepMaxToVars(ZBase, ZStep, ZMax, (gpZ in Parts));
  if gpX in Parts then
  begin
    Y := YBase;
    while Y <= YMax do
    begin
      Z := ZBase;
      while Z <= ZMax do
      begin
        glBegin($0003);
        if LinesStyle = glsSegments then
        begin
          X := XBase;
          while X <= XMax do
          begin
            glVertex3f(X, Y, Z);
            X := X + XStep;
          end;
        end
        else
        begin
          glVertex3f(XSamplingScale.Min, Y, Z);
          glVertex3f(XSamplingScale.Max, Y, Z);
        end;
        glEnd;
        Z := Z + ZStep;
      end;
      Y := Y + YStep;
    end;
  end;
  if gpY in Parts then
  begin
    X := XBase;
    while X <= XMax do
    begin
      Z := ZBase;
      while Z <= ZMax do
      begin
        glBegin($0003);
        if LinesStyle = glsSegments then
        begin
          Y := YBase;
          while Y <= YMax do
          begin
            glVertex3f(X, Y, Z);
            Y := Y + YStep;
          end;
        end
        else
        begin
          glVertex3f(X, YSamplingScale.Min, Z);
          glVertex3f(X, YSamplingScale.Max, Z);
        end;
        glEnd;
        Z := Z + ZStep;
      end;
      X := X + XStep;
    end;
  end;
  if gpZ in Parts then
  begin
    X := XBase;
    while X <= XMax do
    begin
      Y := YBase;
      while Y <= YMax do
      begin
        glBegin($0003);
        if LinesStyle = glsSegments then
        begin
          Z := ZBase;
          while Z <= ZMax do
          begin
            glVertex3f(X, Y, Z);
            Z := Z + ZStep;
          end;
        end
        else
        begin
          glVertex3f(X, Y, ZSamplingScale.Min);
          glVertex3f(X, Y, ZSamplingScale.Max);
        end;
        glEnd;
        Y := Y + YStep;
      end;
      X := X + XStep;
    end;
  end;
  RestoreLineStyle(RCI);
end;

initialization
end.
