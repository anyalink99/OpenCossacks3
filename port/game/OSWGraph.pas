unit OSWGraph;
{$I oc3.inc}

{ The height field graph object of the native unit OSWGraph (the OSW fork of GLScene's GLGraph):
  TOSWSamplingScale (VMT 0x5418B4, parent OSWMisc.TOSWUpdateAbleObject, size 0x28) and TOSWHeightField (VMT
  0x541BC4, parent OSWScene.TOSWSceneObject, size 0xD4). Ported from this repository's decomp/ recovery and the
  disassembly of decomp/game-g/cossacks.exe (image base 0x400000); field and published property offsets from the
  game RTTI.

  Virtual slots (VMT offset: own body / introducing body; an override keeps the name of the slot's introducing
  method, see port/game/OSWScene.pas):
    TOSWSamplingScale: $08 Assign 0x541E5C, $0C Create 0x541DF8
    TOSWHeightField:   $08 Assign 0x5420DC, $2C Create 0x541FE8, $34 NotifyChange 0x54216C / 0x890854 (empty),
                       $90 BuildList 0x5422C0 / 0x4C9A0C
  Routines without a native name are Sub_<VA8>. }

interface

uses
  Classes, OSWVectorTypes, OSWMisc, OSWScene, OSWTexture;

type
  TOSWSamplingScale = class(TOSWUpdateAbleObject)
  private
    FMin: Single;                                                                { 18 }
    FMax: Single;                                                                { 1C }
    FOrigin: Single;                                                             { 20 }
    FStep: Single;                                                               { 24 }
    procedure SetMin(Value: Single);                                             { 0x541EA8 }
    procedure SetMax(Value: Single);                                             { 0x541ED0 }
    procedure SetOrigin(Value: Single);                                          { 0x541EF8 }
    procedure SetStep(Value: Single);                                            { 0x541F0C }
  public
    constructor Create(AOwner: TPersistent); override;                           { 0x541DF8 }
    destructor Destroy; override;                                                { 0x541E34 }
    procedure Assign(Source: TPersistent); override;                             { 0x541E5C }
    function Sub_00541F40: Single;                                               { StepBase }
    function Sub_00541FB8: Integer;                                              { MaxStepCount }
    function Sub_00541FD8: Boolean;                                              { IsValid }
    property StepBase: Single read Sub_00541F40;
    property MaxStepCount: Integer read Sub_00541FB8;
    property IsValid: Boolean read Sub_00541FD8;
  published
    property Min: Single read FMin write SetMin;
    property Max: Single read FMax write SetMax;
    property Origin: Single read FOrigin write SetOrigin;
    property Step: Single read FStep write SetStep;
  end;

  THeightFieldGetHeightEvent = procedure(const X, Y: Single; var Z: Single; var Color: TColorVector;
    var TexPoint: TTexPoint) of object;
  THeightFieldGetHeight2Event = procedure(Sender: TObject; const X, Y: Single; var Z: Single;
    var Color: TColorVector; var TexPoint: TTexPoint) of object;

  THeightFieldOption = (hfoTextureCoordinates, hfoTwoSided);
  THeightFieldOptions = set of THeightFieldOption;
  TOSWHeightFieldOption = THeightFieldOption;
  TOSWHeightFieldOptions = THeightFieldOptions;

  THeightFieldColorMode = (hfcmNone, hfcmEmission, hfcmAmbient, hfcmDiffuse, hfcmAmbientAndDiffuse);

  TOSWHeightField = class(TOSWSceneObject)
  private
    FOnGetHeight: THeightFieldGetHeightEvent;                                    { A8 }
    FOnGetHeight2: THeightFieldGetHeight2Event;                                  { B0 }
    FXSamplingScale: TOSWSamplingScale;                                          { B8 }
    FYSamplingScale: TOSWSamplingScale;                                          { BC }
    FXSamplingScaleUnbounded: TOSWSamplingScale;                                 { C0 }
    FYSamplingScaleUnbounded: TOSWSamplingScale;                                 { C4 }
    FOptions: THeightFieldOptions;                                               { C8 }
    FTriangleCount: Integer;                                                     { CC }
    FColorMode: THeightFieldColorMode;                                           { D0 }
    procedure SetXSamplingScale(const Value: TOSWSamplingScale);                 { 0x5428DC }
    procedure SetYSamplingScale(const Value: TOSWSamplingScale);                 { 0x5428E8 }
    procedure SetXSamplingScaleUnbounded(const Value: TOSWSamplingScale);        { 0x5428F4 }
    procedure SetYSamplingScaleUnbounded(const Value: TOSWSamplingScale);        { 0x542900 }
    procedure SetOptions(const Value: THeightFieldOptions);                      { 0x54290C }
    procedure SetOnGetHeight(const Value: THeightFieldGetHeightEvent);           { 0x542934 }
    procedure SetOnGetHeight2(const Value: THeightFieldGetHeight2Event);         { 0x542958 }
    procedure SetColorMode(const Value: THeightFieldColorMode);                  { 0x54297C }
  protected
    procedure Sub_00542994(const X, Y: Single; var Z: Single; var Color: TColorVector;
      var TexPoint: TTexPoint);                                                  { DefaultHeightField }
    procedure Sub_00542A00(const X, Y: Single; var Z: Single; var Color: TColorVector;
      var TexPoint: TTexPoint);                                                  { Height2Field }
  public
    constructor Create(AOwner: TComponent); override;                            { 0x541FE8 }
    destructor Destroy; override;                                                { 0x542088 }
    procedure Assign(Source: TPersistent); override;                             { 0x5420DC }
    procedure Sub_00890854(Sender: TObject); override;                           { 0x54216C NotifyChange }
    procedure Sub_004C9A0C(var rci: TRenderContextInfo); override;               { 0x5422C0 BuildList }
    property TriangleCount: Integer read FTriangleCount;
  published
    property XSamplingScale: TOSWSamplingScale read FXSamplingScale write SetXSamplingScale;
    property YSamplingScale: TOSWSamplingScale read FYSamplingScale write SetYSamplingScale;
    property ColorMode: THeightFieldColorMode read FColorMode write SetColorMode default hfcmNone;
    property Options: THeightFieldOptions read FOptions write SetOptions default [hfoTwoSided];
    property OnGetHeight: THeightFieldGetHeightEvent read FOnGetHeight write SetOnGetHeight;
    property OnGetHeight2: THeightFieldGetHeight2Event read FOnGetHeight2 write SetOnGetHeight2;
    property XSamplingScaleUnbounded: TOSWSamplingScale read FXSamplingScaleUnbounded write SetXSamplingScaleUnbounded;
    property YSamplingScaleUnbounded: TOSWSamplingScale read FYSamplingScaleUnbounded write SetYSamplingScaleUnbounded;
  end;

implementation

uses
  OSWOpenGL, OSWXOpenGL, OSWGeometry, OSWState;

type
  { one sample of a row (40 bytes) }
  TRowData = packed record
    Color: TColorVector;                                                         { 00 }
    Z: Single;                                                                   { 10 }
    TexPoint: TTexPoint;                                                         { 14 }
    Normal: TAffineVector;                                                       { 1C }
  end;
  TRowDataArray = array[0..MaxInt shr 6] of TRowData;
  PRowData = ^TRowDataArray;

const
  { 0x008F6158: TPolygonMode -> GL polygon mode }
  cPolygonModes: array[0..2] of LongWord = (GL_FILL, GL_LINE, GL_POINT);
  { 0x008F6148: colour mode -> GL colour material mode (the table starts at hfcmEmission) }
  cHFCMtoEnum: array[hfcmEmission..hfcmAmbientAndDiffuse] of LongWord = (GL_EMISSION, GL_AMBIENT, GL_DIFFUSE,
    GL_AMBIENT_AND_DIFFUSE);
  { OSWTexture's colours read through the pointer table (0x008FC9DC, 0x008FCAC0, 0x008FBD2C) }
  cClrBlack: TColorVector = (0, 0, 0, 1);                                        { 0x008F58CC }
  cClrGray20: TColorVector = (0.2, 0.2, 0.2, 1);                                 { 0x008F58DC }
  cClrGray80: TColorVector = (0.8, 0.8, 0.8, 1);                                 { 0x008F58FC }

{ -------------------------------------------------------------------------------------- TOSWSamplingScale }

{ 0x541DF8 }
constructor TOSWSamplingScale.Create(AOwner: TPersistent);
begin
  inherited Create(AOwner);
  FStep := 0.1;
end;

{ 0x541E34 }
destructor TOSWSamplingScale.Destroy;
begin
  inherited Destroy;
end;

{ 0x541E5C }
procedure TOSWSamplingScale.Assign(Source: TPersistent);
begin
  if Source is TOSWSamplingScale then
  begin
    FMin := TOSWSamplingScale(Source).FMin;
    FMax := TOSWSamplingScale(Source).FMax;
    FOrigin := TOSWSamplingScale(Source).FOrigin;
    FStep := TOSWSamplingScale(Source).FStep;
    Sub_008907BC(Self);
  end
  else
    inherited Assign(Source);
end;

{ 0x541EA8 }
procedure TOSWSamplingScale.SetMin(Value: Single);
begin
  FMin := Value;
  if FMax < FMin then
    FMax := FMin;
  Sub_008907BC(Self);
end;

{ 0x541ED0 }
procedure TOSWSamplingScale.SetMax(Value: Single);
begin
  FMax := Value;
  if FMin > FMax then
    FMin := FMax;
  Sub_008907BC(Self);
end;

{ 0x541EF8 }
procedure TOSWSamplingScale.SetOrigin(Value: Single);
begin
  FOrigin := Value;
  Sub_008907BC(Self);
end;

{ 0x541F0C }
procedure TOSWSamplingScale.SetStep(Value: Single);
begin
  if Value > 0 then
    FStep := Value
  else
    FStep := 1;
  Sub_008907BC(Self);
end;

{ 0x541F40 StepBase: the intermediate is kept as Single, as in the game }
function TOSWSamplingScale.Sub_00541F40: Single;
begin
  if FOrigin <> FMin then
  begin
    Result := (FOrigin - FMin) / FStep;
    if Result >= 0 then
      Result := OSWGeometry.Sub_004A698C(Result)
    else
      Result := OSWGeometry.Sub_004A698C(Result) - 1;
    Result := FOrigin - FStep * Result;
  end
  else
    Result := FMin;
end;

{ 0x541FB8 MaxStepCount }
function TOSWSamplingScale.Sub_00541FB8: Integer;
begin
  Result := OSWGeometry.Sub_004A6A5C((FMax - FMin) / FStep + 0.5);
end;

{ 0x541FD8 IsValid }
function TOSWSamplingScale.Sub_00541FD8: Boolean;
begin
  Result := FMax <> FMin;
end;

{ ---------------------------------------------------------------------------------------- TOSWHeightField }

{ 0x541FE8: the object style gets the element of ordinal 1 (the native set constant 0x542084 = 2, shared with the
  default options [hfoTwoSided]) }
constructor TOSWHeightField.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  ObjectStyle := ObjectStyle + [TOSWObjectStyle(1)];
  FXSamplingScale := TOSWSamplingScale.Create(Self);
  FYSamplingScale := TOSWSamplingScale.Create(Self);
  FXSamplingScaleUnbounded := TOSWSamplingScale.Create(Self);
  FYSamplingScaleUnbounded := TOSWSamplingScale.Create(Self);
  FOptions := [hfoTwoSided];
end;

{ 0x542088 }
destructor TOSWHeightField.Destroy;
begin
  FXSamplingScale.Free;
  FYSamplingScale.Free;
  FXSamplingScaleUnbounded.Free;
  FYSamplingScaleUnbounded.Free;
  inherited Destroy;
end;

{ 0x5420DC: no inherited call when Source is a height field }
procedure TOSWHeightField.Assign(Source: TPersistent);
begin
  if Source is TOSWHeightField then
  begin
    SetXSamplingScale(TOSWHeightField(Source).FXSamplingScale);
    SetYSamplingScale(TOSWHeightField(Source).FYSamplingScale);
    SetXSamplingScaleUnbounded(TOSWHeightField(Source).FXSamplingScaleUnbounded);
    SetYSamplingScaleUnbounded(TOSWHeightField(Source).FYSamplingScaleUnbounded);
    FOnGetHeight := TOSWHeightField(Source).FOnGetHeight;
    FOptions := TOSWHeightField(Source).FOptions;
    FColorMode := TOSWHeightField(Source).FColorMode;
  end
  else
    inherited Assign(Source);
end;

{ 0x54216C: empty }
procedure TOSWHeightField.Sub_00890854(Sender: TObject);
begin
end;

{ 0x5422C0 BuildList: samples the height function row by row (three rotating row buffers), computes the
  normals from the neighbour heights and emits every row pair into one GL_TRIANGLE_STRIP joined by repeated
  (degenerate) vertices. }
procedure TOSWHeightField.Sub_004C9A0C(var rci: TRenderContextInfo);
var
  X: Single;                      { ebp-08 }
  Y1: Single;                     { ebp-0C previous row }
  Y2: Single;                     { ebp-10 row before the previous one }
  XBase: Single;                  { ebp-14 }
  M: Integer;                     { ebp-18 samples per row }
  XStep: Single;                  { ebp-1C }
  OldPolygonMode, OldPolygonBackMode: LongWord;
  OldColorMaterialFace, OldColorMaterialMode: LongWord;
  OldCullFace, OldColorMaterial: Boolean;
  K: Integer;                     { ebp-38 rows done }
  Y: Single;                      { ebp-3C }
  YStep: Single;                  { ebp-44 }
  DX, DY: Single;
  InvXStep, InvYStep: Single;
  RowBottom, RowMid, RowTop: PRowData;
  Func: THeightFieldGetHeightEvent;
  Row: array[0..2] of PRowData;
  RowSize, I: Integer;
  N: TAffineVector;

  procedure IssuePoint(var PX, PY: Single; const Pt: TRowData);              { 0x542170 }
  begin
    glNormal3fv(@Pt.Normal);
    if FColorMode <> hfcmNone then
      glColor4fv(@Pt.Color);
    if hfoTextureCoordinates in FOptions then
      xglTexCoord2fv(@Pt.TexPoint);
    glVertex4f(PX, PY, Pt.Z, 1);
  end;

  procedure RenderRow(PLowRow, PHighRow: PRowData);                          { 0x5421CC }
  var
    J: Integer;
  begin
    X := XBase;
    IssuePoint(X, Y1, PHighRow^[0]);
    IssuePoint(X, Y1, PHighRow^[0]);
    for J := 0 to M - 1 do
    begin
      IssuePoint(X, Y1, PHighRow^[J]);
      IssuePoint(X, Y2, PLowRow^[J]);
      X := X + XStep;
    end;
    X := X - XStep;
    IssuePoint(X, Y2, PLowRow^[M - 1]);
    IssuePoint(X, Y2, PLowRow^[M - 1]);
  end;

begin
  if not FXSamplingScale.Sub_00541FD8 then
    Exit;
  if not FYSamplingScale.Sub_00541FD8 then
    Exit;
  if Assigned(FOnGetHeight) and not (csDesigning in ComponentState) then
    Func := FOnGetHeight
  else if Assigned(FOnGetHeight2) and not (csDesigning in ComponentState) then
    Func := Sub_00542A00
  else
    Func := Sub_00542994;
  RowSize := (FXSamplingScale.Sub_00541FB8 + 1) * SizeOf(TRowData);
  for I := 0 to 2 do
  begin
    GetMem(Row[I], RowSize);
    FillChar(Row[I]^, RowSize, 0);
  end;
  try
    XBase := FXSamplingScale.Sub_00541F40;
    XStep := FXSamplingScale.FStep;
    InvXStep := 1 / XStep;
    YStep := FYSamplingScale.FStep;
    InvYStep := 1 / YStep;
    if (hfoTwoSided in FOptions) or (FColorMode <> hfcmNone) then
    begin
      if hfoTwoSided in FOptions then
      begin
        OldPolygonMode := TOSWStateCache(rci.GLStates).PolygonMode;
        OldPolygonBackMode := TOSWStateCache(rci.GLStates).PolygonBackMode;
        OldCullFace := stCullFace in TOSWStateCache(rci.GLStates).States;
        TOSWStateCache(rci.GLStates).Sub_0088EFE8(stCullFace);
        TOSWStateCache(rci.GLStates).Sub_0088F35C(GL_FRONT_AND_BACK,
          cPolygonModes[Ord(Material.FrontProperties.PolygonMode)]);
      end;
      if FColorMode <> hfcmNone then
      begin
        OldColorMaterial := stColorMaterial in TOSWStateCache(rci.GLStates).States;
        OldColorMaterialFace := TOSWStateCache(rci.GLStates).ColorMaterialFace;
        OldColorMaterialMode := TOSWStateCache(rci.GLStates).ColorMaterialMode;
        TOSWStateCache(rci.GLStates).Sub_0088EF90(stColorMaterial);
        TOSWStateCache(rci.GLStates).Sub_0088FC8C(GL_FRONT_AND_BACK, cHFCMtoEnum[FColorMode]);
        TOSWStateCache(rci.GLStates).Sub_0088F3E8(GL_FRONT, cClrBlack, cClrGray20, cClrGray80, cClrBlack, 0);
        TOSWStateCache(rci.GLStates).Sub_0088F3E8(GL_BACK, cClrBlack, cClrGray20, cClrGray80, cClrBlack, 0);
      end;
    end;
    glBegin(GL_TRIANGLE_STRIP);
    RowTop := nil;
    RowMid := nil;
    K := 0;
    Y := FYSamplingScale.Sub_00541F40;
    Y1 := Y;
    Y2 := Y;
    while Y <= FYSamplingScale.FMax do
    begin
      RowBottom := RowMid;
      RowMid := RowTop;
      RowTop := Row[K mod 3];
      X := XBase;
      M := 0;
      while X < FXSamplingScale.FMax do
      begin
        with RowTop^[M] do
        begin
          TexPoint.S := X;
          TexPoint.T := Y;
          Func(X, Y, Z, Color, TexPoint);
        end;
        Inc(M);
        X := X + XStep;
      end;
      if RowMid <> nil then
        for I := 0 to M - 1 do
        begin
          if I > 0 then
            DX := (RowMid^[I - 1].Z - RowMid^[I].Z) * InvXStep
          else
            DX := 0;
          if I < M - 1 then
            DX := (RowMid^[I].Z - RowMid^[I + 1].Z) * InvXStep + DX;
          if RowBottom <> nil then
            DY := (RowBottom^[I].Z - RowMid^[I].Z) * InvYStep
          else
            DY := 0;
          if RowTop <> nil then
            DY := (RowMid^[I].Z - RowTop^[I].Z) * InvYStep + DY;
          N := OSWGeometry.Sub_004A3308(OSWGeometry.Sub_004A2144(DX, DY, 1));
          RowMid^[I].Normal := N;
        end;
      if K > 1 then
        RenderRow(RowBottom, RowMid);
      Inc(K);
      Y2 := Y1;
      Y1 := Y;
      Y := Y + YStep;
    end;
    for I := 0 to M - 1 do
    begin
      if I > 0 then
        DX := (RowTop^[I - 1].Z - RowTop^[I].Z) * InvXStep
      else
        DX := 0;
      if I < M - 1 then
        DX := (RowTop^[I].Z - RowTop^[I + 1].Z) * InvXStep + DX;
      if RowMid <> nil then
        DY := (RowMid^[I].Z - RowTop^[I].Z) * InvYStep
      else
        DY := 0;
      N := OSWGeometry.Sub_004A3308(OSWGeometry.Sub_004A2144(DX, DY, 1));
      RowTop^[I].Normal := N;
    end;
    if (RowMid <> nil) and (RowTop <> nil) then
      RenderRow(RowMid, RowTop);
    glEnd;
    FTriangleCount := (K - 1) * 2 * (M - 1);
    if (hfoTwoSided in FOptions) or (FColorMode <> hfcmNone) then
    begin
      if hfoTwoSided in FOptions then
      begin
        TOSWStateCache(rci.GLStates).Sub_0088F0E0(stCullFace, OldCullFace);
        TOSWStateCache(rci.GLStates).Sub_0088F35C(GL_FRONT, OldPolygonMode);
        TOSWStateCache(rci.GLStates).Sub_0088F35C(GL_BACK, OldPolygonBackMode);
      end;
      if FColorMode <> hfcmNone then
      begin
        TOSWStateCache(rci.GLStates).Sub_0088F0E0(stColorMaterial, OldColorMaterial);
        TOSWStateCache(rci.GLStates).Sub_0088FC8C(OldColorMaterialFace, OldColorMaterialMode);
      end;
    end;
  finally
    FreeMem(Row[0]);
    FreeMem(Row[1]);
    FreeMem(Row[2]);
  end;
end;

{ 0x5428DC }
procedure TOSWHeightField.SetXSamplingScale(const Value: TOSWSamplingScale);
begin
  FXSamplingScale.Assign(Value);
end;

{ 0x5428E8 }
procedure TOSWHeightField.SetYSamplingScale(const Value: TOSWSamplingScale);
begin
  FYSamplingScale.Assign(Value);
end;

{ 0x5428F4 }
procedure TOSWHeightField.SetXSamplingScaleUnbounded(const Value: TOSWSamplingScale);
begin
  FXSamplingScaleUnbounded.Assign(Value);
end;

{ 0x542900 }
procedure TOSWHeightField.SetYSamplingScaleUnbounded(const Value: TOSWSamplingScale);
begin
  FYSamplingScaleUnbounded.Assign(Value);
end;

{ 0x54290C }
procedure TOSWHeightField.SetOptions(const Value: THeightFieldOptions);
begin
  if FOptions <> Value then
  begin
    FOptions := Value;
    Sub_004CB85C;
  end;
end;

{ 0x542934 }
procedure TOSWHeightField.SetOnGetHeight(const Value: THeightFieldGetHeightEvent);
begin
  FOnGetHeight := Value;
  Sub_004CB85C;
end;

{ 0x542958 }
procedure TOSWHeightField.SetOnGetHeight2(const Value: THeightFieldGetHeight2Event);
begin
  FOnGetHeight2 := Value;
  Sub_004CB85C;
end;

{ 0x54297C }
procedure TOSWHeightField.SetColorMode(const Value: THeightFieldColorMode);
begin
  if FColorMode <> Value then
  begin
    FColorMode := Value;
    Sub_004CB85C;
  end;
end;

{ 0x542994 DefaultHeightField: the 6.28 factor is an Extended constant in the game }
procedure TOSWHeightField.Sub_00542994(const X, Y: Single; var Z: Single; var Color: TColorVector;
  var TexPoint: TTexPoint);
const
  c628: Extended = 6.28;
begin
  Z := OSWGeometry.Sub_004A323C(X, Y);
  Z := Cos(Z * 12) / ((c628 * Z + 1) * 2);
  Color := cClrGray80;
end;

{ 0x542A00 Height2Field }
procedure TOSWHeightField.Sub_00542A00(const X, Y: Single; var Z: Single; var Color: TColorVector;
  var TexPoint: TTexPoint);
begin
  FOnGetHeight2(Self, X, Y, Z, Color, TexPoint);
end;

{ 0x542A58 / 0x542A28: the unit's initialization and finalization only count the unit's init counter
  (0x0090304C); nothing to port. }

end.
