unit GB00875734_RA2;
interface
uses Classes, SysUtils;
type
TColorVector = array[0..3] of Single;
PColorVector = ^TColorVector;
TVector = array[0..3] of Single;

{ OSWMisc: GLScene's TGLUpdateAbleObject (+4..+17 hold owner, update count and change event) }
TOSWUpdateAbleObject = class(TPersistent)
  private
  F4: array[$4..$17] of Byte;
  public
  constructor Create(AOwner: TPersistent); virtual;
  procedure NotifyChange(Sender: TObject); virtual;
end;

{ OSWTexture: GLScene's TGLColor (RGBA colour at +18, default colour pointer at +28) }
TOSWColor = class(TOSWUpdateAbleObject)
  private
  FColor: TColorVector;
  FPDefaultColor: PColorVector;
  procedure SetColorVector(const aColor: TColorVector);
  procedure SetColorComponent(index: Integer; value: Single);
  function GetColorComponent(const index: Integer): Single;
  procedure SetAsWinColor(const val: Integer);
  function GetAsWinColor: Integer;
  protected
  procedure DefineProperties(Filer: TFiler); override;
  procedure ReadData(Stream: TStream);
  procedure WriteData(Stream: TStream);
  function GetHSVA: TVector;
  procedure SetHSVA(const hsva: TVector);
  public
  constructor Create(AOwner: TPersistent); override;
  constructor CreateInitialized(AOwner: TPersistent; const color: TColorVector; changeEvent: TNotifyEvent = nil);
  destructor Destroy; override;
  procedure NotifyChange(Sender: TObject); override;
  procedure Assign(Source: TPersistent); override;
  property Color: TColorVector read FColor write SetColorVector;
  property AsWinColor: Integer read GetAsWinColor write SetAsWinColor;
  property HSVA: TVector read GetHSVA write SetHSVA;
  published
  property Red: Single index 0 read GetColorComponent write SetColorComponent stored False;
  property Green: Single index 1 read GetColorComponent write SetColorComponent stored False;
  property Blue: Single index 2 read GetColorComponent write SetColorComponent stored False;
  property Alpha: Single index 3 read GetColorComponent write SetColorComponent stored False;
end;
TOSWCadenceAbleComponent = class(TComponent)
  public
  procedure dep_00890850; virtual; // slot $30 OSWMisc.sub_00890850
end;
TOSWUpdateAbleComponent = class(TOSWCadenceAbleComponent)
  public
  procedure dep_00890854; virtual; // slot $34 OSWMisc.sub_00890854
end;
TOSWBaseSceneObject = class(TOSWUpdateAbleComponent)
  public
  F30: array[$30..$9F] of Byte;
  procedure dep_004CC3A4; virtual; // slot $38 OSWScene.TOSWImmaterialSceneObject.SetVisible
  procedure dep_004CC3B0; virtual; // slot $3C OSWScene.sub_004CC3B0
  procedure dep_004C99A8; virtual; // slot $40 OSWScene.sub_004C99A8
  procedure dep_004CAB0C; virtual; // slot $44 OSWScene.sub_004CAB0C
  procedure dep_004C99EC; virtual; // slot $48 OSWScene.sub_004C99EC
  procedure dep_004C9928; virtual; // slot $4C OSWScene.sub_004C9928
  procedure dep_004CA590; virtual; // slot $50 OSWScene.sub_004CA590
  procedure dep_004CA690; virtual; // slot $54 OSWScene.sub_004CA690
  procedure dep_004CA6AC; virtual; // slot $58 OSWScene.sub_004CA6AC
  procedure dep_004CA740; virtual; // slot $5C OSWScene.sub_004CA740
  procedure dep_004CA884; virtual; // slot $60 OSWScene.sub_004CA884
  procedure dep_004CA8F4; virtual; // slot $64 OSWScene.sub_004CA8F4
  procedure dep_004CA980; virtual; // slot $68 OSWScene.sub_004CA980
  procedure dep_004C9EE4; virtual; // slot $6C OSWScene.sub_004C9EE4
  procedure dep_004C9F04; virtual; // slot $70 OSWScene.sub_004C9F04
  procedure dep_004C9E8C; virtual; // slot $74 OSWScene.sub_004C9E8C
  procedure dep_004C9A64; virtual; // slot $78 OSWScene.sub_004C9A64
  procedure dep_004CBBA0; virtual; // slot $7C OSWScene.sub_004CBBA0
  procedure dep_004CBC20; virtual; // slot $80 OSWScene.sub_004CBC20
  procedure dep_004CB90C; virtual; // slot $84 OSWScene.sub_004CB90C
  procedure dep_004C99F0; virtual; // slot $88 OSWScene.sub_004C99F0
  procedure dep_004C99F4; virtual; // slot $8C OSWScene.sub_004C99F4
  procedure dep_004C9A0C; virtual; // slot $90 OSWScene.sub_004C9A0C
  procedure dep_004CBD30; virtual; // slot $94 OSWScene.sub_004CBD30
  procedure dep_004CBF58; virtual; // slot $98 OSWScene.sub_004CBF58
  procedure dep_004CBFB4; virtual; // slot $9C OSWScene.sub_004CBFB4
  procedure StructureChanged; virtual; // slot $A0 (dep_004CB85C) OSWScene.sub_004CB85C
  procedure dep_004CB948; virtual; // slot $A4 OSWScene.sub_004CB948
  procedure dep_004CB8DC; virtual; // slot $A8 OSWScene.sub_004CB8DC
  procedure dep_004CC514; virtual; // slot $AC OSWScene.sub_004CC514
end;
TOSWCustomSceneObject = class(TOSWBaseSceneObject)
  public
  FA0: array[$A0..$A7] of Byte;
end;
TOSWImmaterialSceneObject = class(TOSWCustomSceneObject)
  public
end;
TOSWCameraInvariantObject = class(TOSWImmaterialSceneObject)
  public
  FA8: array[$A8..$AB] of Byte;
end;
TOSWDummyCube = class(TOSWCameraInvariantObject)
  public
  FAC: Integer;
  FCubeSize: Single;
  FEdgeColor: TOSWColor;
  FVisibleAtRunTime: Boolean;
  FAmalgamate: Boolean;
  FGroupList: TObject;
  FOnVisibilityDetermination: TMethod;
  procedure SetCubeSize(const val: Single);
  procedure SetEdgeColor(const val: TOSWColor);
  procedure SetVisibleAtRunTime(const val: Boolean);
  procedure SetAmalgamate(const val: Boolean);
  public
  constructor Create(AOwner: TComponent); override;
  destructor Destroy; override;
  procedure Assign(Source: TPersistent); override;
  procedure dep_004CA590; override;
  procedure dep_004CA690; override;
  procedure dep_004CA8F4; override;
  procedure dep_004C9A0C; override;
  procedure StructureChanged; override;
  procedure dep_004CBF58; override;
end;
implementation
constructor TOSWUpdateAbleObject.Create(AOwner: TPersistent); begin end;
procedure TOSWUpdateAbleObject.NotifyChange(Sender: TObject); begin end;
procedure TOSWColor.SetColorVector(const aColor: TColorVector); begin end;
procedure TOSWColor.SetColorComponent(index: Integer; value: Single); begin end;
function TOSWColor.GetColorComponent(const index: Integer): Single; begin Result := 0; end;
procedure TOSWColor.SetAsWinColor(const val: Integer); begin end;
function TOSWColor.GetAsWinColor: Integer; begin Result := 0; end;
procedure TOSWColor.DefineProperties(Filer: TFiler); begin end;
procedure TOSWColor.ReadData(Stream: TStream); begin end;
procedure TOSWColor.WriteData(Stream: TStream); begin end;
function TOSWColor.GetHSVA: TVector; begin end;
procedure TOSWColor.SetHSVA(const hsva: TVector); begin end;
constructor TOSWColor.Create(AOwner: TPersistent); begin end;
constructor TOSWColor.CreateInitialized(AOwner: TPersistent; const color: TColorVector; changeEvent: TNotifyEvent); begin end;
destructor TOSWColor.Destroy; begin end;
procedure TOSWColor.NotifyChange(Sender: TObject); begin end;
procedure TOSWCadenceAbleComponent.dep_00890850; begin end;
procedure TOSWUpdateAbleComponent.dep_00890854; begin end;
procedure TOSWBaseSceneObject.dep_004CC3A4; begin end;
procedure TOSWBaseSceneObject.dep_004CC3B0; begin end;
procedure TOSWBaseSceneObject.dep_004C99A8; begin end;
procedure TOSWBaseSceneObject.dep_004CAB0C; begin end;
procedure TOSWBaseSceneObject.dep_004C99EC; begin end;
procedure TOSWBaseSceneObject.dep_004C9928; begin end;
procedure TOSWBaseSceneObject.dep_004CA590; begin end;
procedure TOSWBaseSceneObject.dep_004CA690; begin end;
procedure TOSWBaseSceneObject.dep_004CA6AC; begin end;
procedure TOSWBaseSceneObject.dep_004CA740; begin end;
procedure TOSWBaseSceneObject.dep_004CA884; begin end;
procedure TOSWBaseSceneObject.dep_004CA8F4; begin end;
procedure TOSWBaseSceneObject.dep_004CA980; begin end;
procedure TOSWBaseSceneObject.dep_004C9EE4; begin end;
procedure TOSWBaseSceneObject.dep_004C9F04; begin end;
procedure TOSWBaseSceneObject.dep_004C9E8C; begin end;
procedure TOSWBaseSceneObject.dep_004C9A64; begin end;
procedure TOSWBaseSceneObject.dep_004CBBA0; begin end;
procedure TOSWBaseSceneObject.dep_004CBC20; begin end;
procedure TOSWBaseSceneObject.dep_004CB90C; begin end;
procedure TOSWBaseSceneObject.dep_004C99F0; begin end;
procedure TOSWBaseSceneObject.dep_004C99F4; begin end;
procedure TOSWBaseSceneObject.dep_004C9A0C; begin end;
procedure TOSWBaseSceneObject.dep_004CBD30; begin end;
procedure TOSWBaseSceneObject.dep_004CBF58; begin end;
procedure TOSWBaseSceneObject.dep_004CBFB4; begin end;
procedure TOSWBaseSceneObject.StructureChanged; begin end;
procedure TOSWBaseSceneObject.dep_004CB948; begin end;
procedure TOSWBaseSceneObject.dep_004CB8DC; begin end;
procedure TOSWBaseSceneObject.dep_004CC514; begin end;
procedure TOSWDummyCube.SetCubeSize(const val: Single); begin end;
procedure TOSWDummyCube.SetVisibleAtRunTime(const val: Boolean); begin end;
procedure TOSWDummyCube.SetAmalgamate(const val: Boolean); begin end;
constructor TOSWDummyCube.Create(AOwner: TComponent); begin end;
destructor TOSWDummyCube.Destroy; begin end;
procedure TOSWDummyCube.Assign(Source: TPersistent); begin end;
procedure TOSWDummyCube.dep_004CA590; begin end;
procedure TOSWDummyCube.dep_004CA690; begin end;
procedure TOSWDummyCube.dep_004CA8F4; begin end;
procedure TOSWDummyCube.dep_004C9A0C; begin end;
procedure TOSWDummyCube.StructureChanged; begin end;
procedure TOSWDummyCube.dep_004CBF58; begin end;
procedure TOSWColor.Assign(Source: TPersistent); begin end;
procedure TOSWDummyCube.SetEdgeColor(const val: TOSWColor);
begin
  if val <> FEdgeColor then
  begin
    FEdgeColor.Assign(val);
    StructureChanged;
  end;
end;
end.
