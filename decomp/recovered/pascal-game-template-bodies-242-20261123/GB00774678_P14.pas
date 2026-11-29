unit GB00774678_P14;
{ XMiniMap.TXMiniMap.DoProgress (VMT slot 30h, override of TOSWSprite.DoProgress): after the
  inherited progress it keeps the frame's delta time and, when frame or pixel buffer objects are
  available and the map is not frozen, recreates the off-screen memory viewer (white ambient
  colour, no fog, smooth shading) inside a silent try/except before redrawing the map. }
interface
uses Classes, GC008F590C_P14;
type
  TProgressTimes = record
    deltaTime, newTime: Double;
  end;
  TOSWShadeModel = (smDefault, smSmooth, smFlat);
  TOSWCadenceAbleComponent = class(TComponent)
  public
    procedure DoProgress(const progressTime: TProgressTimes); virtual;
  end;
  { OSWTexture.TOSWColor }
  TOSWColor = class(TObject)
  public
    procedure dep_004E9A90(const aColor: TVector);   { SetColor }
  end;
  { OSWScene.TOSWSceneBuffer }
  TOSWSceneBuffer = class(TObject)
  private
    FInherited: array[4..$11B] of Byte;
    FAmbientColor: TOSWColor;
  public
    procedure dep_004D285C(Value: TOSWShadeModel);   { SetShadeModel }
    procedure dep_004D286C(Value: Boolean);          { SetFogEnable }
  end;
  { OSWScene.TOSWMemoryViewer (TOSWNonVisualViewer: the scene buffer is its first field) }
  TC004C9270 = class(TComponent)
  private
    FBuffer: TOSWSceneBuffer;
  public
    constructor dep_004D2C0C(AOwner: TComponent);
  end;
  THorizonRender = class(TObject)
  public
    procedure dep_00778268;
  end;
  TXHorizon = class(TObject)
  private
    FInherited: array[4..$143] of Byte;
    FRender: THorizonRender;
  end;
  { OSWObjects.TOSWSprite: its fields end at 17Ch }
  TOSWSprite = class(TOSWCadenceAbleComponent)
  private
    FInherited: array[$30..$17B] of Byte;
  public
    procedure DoProgress(const progressTime: TProgressTimes); override;
  end;
  TXMiniMap = class(TOSWSprite)
  private
    F17C: Integer;
    FHorizon: TXHorizon;
    FViewer: TC004C9270;
    F188, F18C: Integer;
    FFrozen: Boolean;
    F194: array[$194..$247] of Byte;
    FDeltaTime: Double;
  public
    function dep_00771C38: Boolean;   { GetFBOEnable }
    function dep_007763F0: Boolean;   { GetPBOEnable }
    procedure dep_00773848;
    procedure DoProgress(const progressTime: TProgressTimes); override;
  end;
function dep_004B004C: Byte;  { render path of the OpenGL driver }
implementation
procedure TOSWCadenceAbleComponent.DoProgress(const progressTime: TProgressTimes); begin end;
procedure TOSWColor.dep_004E9A90(const aColor: TVector); begin end;
procedure TOSWSceneBuffer.dep_004D285C(Value: TOSWShadeModel); begin end;
procedure TOSWSceneBuffer.dep_004D286C(Value: Boolean); begin end;
constructor TC004C9270.dep_004D2C0C(AOwner: TComponent); begin end;
procedure THorizonRender.dep_00778268; begin end;
procedure TOSWSprite.DoProgress(const progressTime: TProgressTimes); begin end;
function TXMiniMap.dep_00771C38: Boolean; begin Result := False; end;
function TXMiniMap.dep_007763F0: Boolean; begin Result := False; end;
procedure TXMiniMap.dep_00773848; begin end;
function dep_004B004C: Byte; begin Result := 0; end;
procedure TXMiniMap.DoProgress(const progressTime: TProgressTimes);
begin
  inherited DoProgress(progressTime);
  FDeltaTime := progressTime.deltaTime;
  if dep_00771C38 or dep_007763F0 then
  begin
    if FHorizon <> nil then
      FHorizon.FRender.dep_00778268;
    if not FFrozen then
    begin
      if (dep_004B004C = 1) and (FViewer <> nil) then
        try
          FViewer.Free;
          FViewer := TC004C9270.dep_004D2C0C(Self);
          FViewer.FBuffer.FAmbientColor.dep_004E9A90(dep_008F590C);
          FViewer.FBuffer.dep_004D286C(False);
          FViewer.FBuffer.dep_004D285C(smSmooth);
        except
        end;
      dep_00773848;
    end;
  end;
end;
end.
