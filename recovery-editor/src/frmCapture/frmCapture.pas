unit frmCapture;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, Buttons, StdCtrls, Spin, Gauges,
  ComCtrls, XProject, OSWGraphics, OSWSerializer, OSWPersistentClasses, jpeg;

type
  TCaptureMode = (cmNone, cmCapturing, cmPaused);

  TFormCapture = class(TForm)
    SpeedButtonCaptureStart: TSpeedButton;
    GroupBoxCaptureFormat: TGroupBox;
    SpinEditCaptureFrameRate: TSpinEdit;
    LabelCaptureFrameRate: TLabel;
    CheckBoxCaptureGUI: TCheckBox;
    CheckBoxUseBatchFile: TCheckBox;
    SpinEditCaptureJpegQuality: TSpinEdit;
    RadioButtonCaptureAsJpeg: TRadioButton;
    RadioButtonCaptureAsBitmap: TRadioButton;
    LabelCaptureDestRoot: TLabel;
    StaticTextCaptureDestRoot: TStaticText;
    SpeedButtonCaptureSelectDestRoot: TSpeedButton;
    SpeedButtonCapturePause: TSpeedButton;
    CapturingGauge: TGauge;
    OpenDialog: TOpenDialog;
    StatusBar: TStatusBar;
    LabelCaptureScale: TLabel;
    SpinEditCaptureScale: TSpinEdit;
    CheckBoxCapturingAutoPause: TCheckBox;
    SpinEditCaptureFreeDiskSpace: TSpinEdit;
    ButtonSnapshot: TButton;
    CheckBoxLinearDepth: TCheckBox;
    CheckBoxDiffuse: TCheckBox;
    CheckBoxCameraInfo: TCheckBox;
    CheckBoxObjectsInfo: TCheckBox;
    ButtonObjectsInfoGetSelected: TButton;
    LabelObjectsInfoCount: TLabel;
    CheckBoxObjectsMask: TCheckBox;
    ButtonObjectsMaskGetSelected: TButton;
    LabelObjectsMaskCount: TLabel;
    CheckBoxLight: TCheckBox;
    CheckBoxLightNoShadow: TCheckBox;
    procedure RadioButtonCaptureAsJpegClick(Sender: TObject);
    procedure RadioButtonCaptureAsBitmapClick(Sender: TObject);
    procedure SpeedButtonCaptureStartClick(Sender: TObject);
    procedure SpeedButtonCapturePauseClick(Sender: TObject);
    procedure SpeedButtonCaptureSelectDestRootClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure ButtonSnapshotClick(Sender: TObject);
    procedure ButtonObjectsInfoGetSelectedClick(Sender: TObject);
    procedure ButtonObjectsMaskGetSelectedClick(Sender: TObject);
  private
    FBitmap32: TOSWBitmap32;
    FBitmap: TBitmap;
    FScaledBitmap: TBitmap;
    FJpeg: TJPEGImage;
    FFrame: Integer;
    FCaptureRoot: string;
    FCapturePath: string;
    FDrive: Byte;
    FMode: TCaptureMode;
    FProject: TXProject;
    FLastCadencerFrame: Int64;
    FSnapshot: Boolean;
    FParser: TOSWParserEx;
    FCameraInfo: TOSWParserStruct;
    FObjectsInfo: TOSWParserStruct;
    FInfoObjects: TPersistentObjectList;
    FMaskObjects: TPersistentObjectList;
    FHiddenObjects: TPersistentObjectList;
  public
    constructor Create(AOwner: TComponent; AProject: TXProject); reintroduce; virtual;
    destructor Destroy; override;
    procedure PauseCapture(Value: Boolean);
    procedure StartCapture;
    procedure StopCapture;
    procedure DoRenderBuffer;
    procedure DoSaveSnapshot(const Prefix, TimeStamp, FrameIndex: string);
    procedure OnEndFrame(Sender: TObject);
    procedure UpdateStatusBar;
  end;

implementation

uses
  FileCtrl, OSWVectorTypes, OSWGeometry, OSWOpenGL, OSWApplicationFileIO, OSWTexture, OSWScene, OSWCadencer, XTypes,
  XGameObject;

{$R *.dfm}

constructor TFormCapture.Create(AOwner: TComponent; AProject: TXProject);
begin
  inherited Create(AOwner);
  FBitmap32 := TOSWBitmap32.Create;
  FBitmap := TBitmap.Create;
  FScaledBitmap := TBitmap.Create;
  FJpeg := TJPEGImage.Create;
  FFrame := 0;
  FProject := AProject;
  FProject.Viewer.Buffer.PostRender := OnEndFrame;
  FParser := TOSWParserEx.Create;
  FInfoObjects := TPersistentObjectList.Create;
  FMaskObjects := TPersistentObjectList.Create;
  FHiddenObjects := TPersistentObjectList.Create;
  UpdateStatusBar;
end;

destructor TFormCapture.Destroy;
begin
  FBitmap32.Free;
  FBitmap.Free;
  FScaledBitmap.Free;
  FJpeg.Free;
  FParser.Free;
  FInfoObjects.Free;
  FMaskObjects.Free;
  FHiddenObjects.Free;
  if FProject <> nil then
    FProject.Viewer.Buffer.PostRender := nil;
  inherited Destroy;
end;

procedure TFormCapture.RadioButtonCaptureAsJpegClick(Sender: TObject);
begin
  SpinEditCaptureJpegQuality.Enabled := True;
end;

procedure TFormCapture.RadioButtonCaptureAsBitmapClick(Sender: TObject);
begin
  SpinEditCaptureJpegQuality.Enabled := False;
end;

procedure TFormCapture.SpeedButtonCaptureStartClick(Sender: TObject);
begin
  if FMode = cmNone then
    StartCapture
  else
    StopCapture;
end;

procedure TFormCapture.SpeedButtonCaptureSelectDestRootClick(Sender: TObject);
begin
  if FMode = cmNone then
  begin
    SelectDirectory('Select root for capturing', FCaptureRoot, FCaptureRoot);
    StaticTextCaptureDestRoot.Caption := FCaptureRoot;
  end;
end;

procedure TFormCapture.SpeedButtonCapturePauseClick(Sender: TObject);
begin
  PauseCapture(FMode = cmCapturing);
end;

procedure TFormCapture.PauseCapture(Value: Boolean);
begin
  if FMode <> cmNone then
  begin
    if (FMode = cmCapturing) and Value then
    begin
      FMode := cmPaused;
      SpeedButtonCapturePause.Down := True;
      FProject.RenderTree.RenderGUI := True;
    end
    else if (FMode = cmPaused) and not Value then
    begin
      FMode := cmCapturing;
      SpeedButtonCapturePause.Down := False;
      FProject.RenderTree.RenderGUI := CheckBoxCaptureGUI.Checked;
    end;
    UpdateStatusBar;
  end;
end;

procedure TFormCapture.StartCapture;
var
  I: Integer;
  Drive: string;
  Struct: TOSWParserStruct;
  Obj: TXGameObject;
begin
  if FMode = cmNone then
  begin
    ButtonSnapshot.Enabled := False;
    CheckBoxLinearDepth.Enabled := False;
    CheckBoxDiffuse.Enabled := False;
    CheckBoxLight.Enabled := False;
    CheckBoxLightNoShadow.Enabled := False;
    CheckBoxCameraInfo.Enabled := False;
    CheckBoxObjectsInfo.Enabled := False;
    ButtonObjectsInfoGetSelected.Enabled := False;
    CheckBoxObjectsMask.Enabled := False;
    ButtonObjectsMaskGetSelected.Enabled := False;
    GroupBoxCaptureFormat.Enabled := False;
    RadioButtonCaptureAsBitmap.Enabled := False;
    RadioButtonCaptureAsJpeg.Enabled := False;
    SpinEditCaptureJpegQuality.Enabled := False;
    SpinEditCaptureFrameRate.Enabled := False;
    LabelCaptureFrameRate.Enabled := SpinEditCaptureFrameRate.Enabled;
    SpinEditCaptureScale.Enabled := False;
    LabelCaptureScale.Enabled := SpinEditCaptureScale.Enabled;
    CheckBoxCaptureGUI.Enabled := False;
    CheckBoxUseBatchFile.Enabled := False;
    StaticTextCaptureDestRoot.Enabled := False;
    SpeedButtonCaptureStart.Enabled := True;
    SpeedButtonCaptureStart.Down := True;
    SpeedButtonCapturePause.Enabled := True;
    SpeedButtonCapturePause.Down := False;
    SpeedButtonCaptureSelectDestRoot.Enabled := False;
    FMode := cmCapturing;
    FFrame := 0;
    if FCaptureRoot = '' then
      FCapturePath := ExtractFilePath(Application.ExeName) + '\' + 'capturings' + '\'
    else
      FCapturePath := FCaptureRoot;
    if FSnapshot then
      FCapturePath := ExpandFileName(FCapturePath + '\')
    else
      FCapturePath := ExpandFileName(FCapturePath + '\' + FormatDateTime('yy.mm.dd.hh.nn.ss', Now) + '\');
    Drive := LowerCase(ExtractFileDrive(FCapturePath));
    if Length(Drive) = 2 then
      FDrive := Ord(Drive[1]) - Ord('a') + 1
    else
      FDrive := 0;
    CreateDirectories(FCapturePath);
    StaticTextCaptureDestRoot.Caption := FCapturePath;
    StatusBar.Panels[2].Text := ExtractFileName(ExcludeTrailingPathDelimiter(FCapturePath));
    FProject.Cadencer.Mode := cmASAP;
    FProject.Cadencer.FPS := SpinEditCaptureFrameRate.Value;
    FLastCadencerFrame := FProject.Cadencer.Frames - 1;
    FJpeg.CompressionQuality := SpinEditCaptureJpegQuality.Value;
    FParser.Clear;
    FCameraInfo := nil;
    FObjectsInfo := nil;
    try
      FParser.AddSection(nil, '', '', '');
      FParser.GetSection(0).WriteAsString('FrameRate', SpinEditCaptureFrameRate.Text);
      if RadioButtonCaptureAsBitmap.Checked then
        FParser.GetSection(0).WriteAsString('CapturingMode', 'Bitmap')
      else
      begin
        FParser.GetSection(0).WriteAsString('CapturingMode', 'Jpeg');
        FParser.GetSection(0).WriteAsString('CapturingMode.Quality', SpinEditCaptureJpegQuality.Text);
      end;
      FParser.GetSection(0).WriteAsString('Scale', SpinEditCaptureScale.Text);
      if CheckBoxCameraInfo.Checked then
        FCameraInfo := FParser.GetSection(0).AddChild('Camera');
      if CheckBoxObjectsInfo.Checked then
      begin
        FObjectsInfo := FParser.GetSection(0).AddChild('Objects');
        for I := 0 to FInfoObjects.Count - 1 do
        begin
          Obj := TXGameObject(FInfoObjects.List[I]);
          Struct := FObjectsInfo.AddChild('*');
          Struct.WriteAsInteger('Index', I);
          Struct.WriteAsInteger('UniqId', Obj.UniqueID);
          Struct.WriteAsString('CustomName', Obj.CustomName);
          Struct.WriteAsString('BaseName', Obj.BaseName);
          Struct.WriteAsString('PlayerName', Obj.PlayerName);
          Struct.AddChild('Frames');
        end;
      end;
    finally
    end;
    FProject.RenderTree.RenderGUI := CheckBoxCaptureGUI.Checked;
    UpdateStatusBar;
  end;
end;

procedure TFormCapture.StopCapture;
begin
  if FMode <> cmNone then
  begin
    ButtonSnapshot.Enabled := True;
    CheckBoxLinearDepth.Enabled := True;
    CheckBoxDiffuse.Enabled := True;
    CheckBoxLight.Enabled := True;
    CheckBoxLightNoShadow.Enabled := True;
    CheckBoxCameraInfo.Enabled := True;
    CheckBoxObjectsInfo.Enabled := True;
    ButtonObjectsInfoGetSelected.Enabled := True;
    CheckBoxObjectsMask.Enabled := True;
    ButtonObjectsMaskGetSelected.Enabled := True;
    GroupBoxCaptureFormat.Enabled := True;
    RadioButtonCaptureAsBitmap.Enabled := True;
    RadioButtonCaptureAsJpeg.Enabled := True;
    SpinEditCaptureJpegQuality.Enabled := RadioButtonCaptureAsJpeg.Checked;
    SpinEditCaptureFrameRate.Enabled := True;
    LabelCaptureFrameRate.Enabled := SpinEditCaptureFrameRate.Enabled;
    SpinEditCaptureScale.Enabled := True;
    LabelCaptureScale.Enabled := SpinEditCaptureScale.Enabled;
    CheckBoxCaptureGUI.Enabled := True;
    CheckBoxUseBatchFile.Enabled := True;
    StaticTextCaptureDestRoot.Enabled := True;
    SpeedButtonCaptureStart.Enabled := True;
    SpeedButtonCaptureStart.Down := False;
    SpeedButtonCapturePause.Enabled := True;
    SpeedButtonCapturePause.Down := False;
    SpeedButtonCaptureSelectDestRoot.Enabled := True;
    FSnapshot := False;
    FMode := cmNone;
    FProject.Cadencer.Mode := cmASAP;
    FProject.Cadencer.FPS := -1;
    FProject.RenderTree.RenderGUI := True;
    FHiddenObjects.Clear;
    try
      FParser.GetSection(0).WriteAsInteger('FrameCount', FFrame);
      FParser.SaveToFile(FCapturePath + 'frames.cfg');
    finally
      FParser.Clear;
      FCameraInfo := nil;
      FObjectsInfo := nil;
    end;
    UpdateStatusBar;
  end;
end;

procedure TFormCapture.DoRenderBuffer;
var
  Color: TVector;
begin
  FProject.Viewer.Buffer.SetupRenderingContext;
  Color := ConvertWinColor(FProject.Viewer.Buffer.BackgroundColor, FProject.Viewer.Buffer.BackgroundAlpha);
  glClearColor(Color[0], Color[1], Color[2], Color[3]);
  FProject.Viewer.Buffer.ClearBuffers;
  FProject.Viewer.Buffer.DoBaseRender(FProject.Viewer.Buffer.ViewPort, FProject.Viewer.Buffer.RenderDPI,
    FProject.Viewer.Buffer.DrawState, nil);
end;

procedure TFormCapture.DoSaveSnapshot(const Prefix, TimeStamp, FrameIndex: string);
begin
  if RadioButtonCaptureAsJpeg.Checked then
  begin
    if SpinEditCaptureScale.Value < 99 then
    begin
      FScaledBitmap.Canvas.StretchDraw(Rect(0, 0, FScaledBitmap.Width, FScaledBitmap.Height), FBitmap);
      FJpeg.Assign(FScaledBitmap);
    end
    else
      FJpeg.Assign(FBitmap);
    if FSnapshot then
      FJpeg.SaveToFile(FCapturePath + Prefix + TimeStamp + '.jpg')
    else
      FJpeg.SaveToFile(FCapturePath + Prefix + FrameIndex + '.jpg');
  end
  else if SpinEditCaptureScale.Value < 99 then
  begin
    FScaledBitmap.Canvas.StretchDraw(Rect(0, 0, FScaledBitmap.Width - 1, FScaledBitmap.Height - 1), FBitmap);
    if FSnapshot then
      FScaledBitmap.SaveToFile(FCapturePath + Prefix + TimeStamp + '.bmp')
    else
      FScaledBitmap.SaveToFile(FCapturePath + Prefix + FrameIndex + '.bmp');
  end
  else if FSnapshot then
    FBitmap.SaveToFile(FCapturePath + Prefix + TimeStamp + '.bmp')
  else
    FBitmap.SaveToFile(FCapturePath + Prefix + FrameIndex + '.bmp');
end;

procedure TFormCapture.OnEndFrame(Sender: TObject);
var
  TimeStamp, FrameIndex: string;
  OldPostRender: TNotifyEvent;
  OldHDRType: TXHDRType;
  OldShadowEnable, OldLightShader, OldLighting, OldFogEnable: Boolean;
  Struct, Child, Matrix: TOSWParserStruct;
  Dimension, FieldOfView, VAperture, HAperture: Single;
  Obj: TXGameObject;
  OldDrawMode: Byte;
  OldFieldVisible, OldFieldFlag, OldHorizon: Boolean;
  V: TAffineVector;
  AbsMatrix, ProjMatrix, ViewMatrix: TMatrix;
  I: Integer;
begin
  if (FMode = cmCapturing) and (FProject.Cadencer.Frames >= FLastCadencerFrame) then
  try
    Inc(FFrame);
    TimeStamp := FormatDateTime('yy.mm.dd.hh.nn.ss', Now);
    FrameIndex := Format('%.8d', [FFrame]);
    FLastCadencerFrame := FProject.Cadencer.Frames;
    FBitmap32.Width := FProject.Viewer.Buffer.ViewPort.Width;
    FBitmap32.Height := FProject.Viewer.Buffer.ViewPort.Height;
    FScaledBitmap.PixelFormat := pf32bit;
    FScaledBitmap.Width := Round(SpinEditCaptureScale.Value * FBitmap32.Width / 100);
    FScaledBitmap.Height := Round(SpinEditCaptureScale.Value * FBitmap32.Height / 100);
    FBitmap32.ReadPixels(Rect(0, 0, FProject.Viewer.Buffer.ViewPort.Width, FProject.Viewer.Buffer.ViewPort.Height));
    FBitmap32.Create32BitsBitmap(FBitmap);
    DoSaveSnapshot('', TimeStamp, FrameIndex);
    if CheckBoxLinearDepth.Checked or CheckBoxDiffuse.Checked or CheckBoxLight.Checked or
      CheckBoxLightNoShadow.Checked or (CheckBoxObjectsMask.Checked and (FMaskObjects.Count > 0)) then
    begin
      OldPostRender := FProject.Viewer.Buffer.PostRender;
      FProject.Viewer.Buffer.PostRender := nil;
      OldHDRType := FProject.RenderTree.HDRType;
      OldShadowEnable := FProject.RenderTree.ShadowEnable;
      OldLightShader := FProject.RenderTree.ShadowMap.LightShader.Enabled;
      OldLighting := FProject.Viewer.Buffer.Lighting;
      OldFogEnable := FProject.Viewer.Buffer.FogEnable;
      if CheckBoxLinearDepth.Checked or CheckBoxDiffuse.Checked then
      begin
        FProject.RenderTree.HDRType := htNone;
        FProject.RenderTree.ShadowEnable := False;
        FProject.RenderTree.ShadowMap.LightShader.Enabled := False;
        FProject.Viewer.Buffer.Lighting := False;
        FProject.Viewer.Buffer.FogEnable := False;
        DoRenderBuffer;
        if CheckBoxLinearDepth.Checked then
        begin
          FBitmap32.ReadDepth(Rect(0, 0, FProject.Viewer.Buffer.ViewPort.Width, FProject.Viewer.Buffer.ViewPort.Height));
          FBitmap32.DepthToLinearized(FProject.Camera.ZNear, FProject.Camera.ZFar);
          FBitmap32.Create32BitsBitmap(FBitmap);
          DoSaveSnapshot('depth.', TimeStamp, FrameIndex);
        end;
        if CheckBoxDiffuse.Checked then
        begin
          FBitmap32.ReadPixels(Rect(0, 0, FProject.Viewer.Buffer.ViewPort.Width, FProject.Viewer.Buffer.ViewPort.Height));
          FBitmap32.Create32BitsBitmap(FBitmap);
          DoSaveSnapshot('diffuse.', TimeStamp, FrameIndex);
        end;
      end;
      if CheckBoxLight.Checked then
      begin
        FProject.RenderTree.HDRType := htNone;
        FProject.RenderTree.ShadowEnable := OldShadowEnable;
        FProject.RenderTree.ShadowMap.LightShader.Enabled := OldLightShader;
        FProject.Viewer.Buffer.Lighting := OldLighting;
        FProject.Viewer.Buffer.FogEnable := OldFogEnable;
        DoRenderBuffer;
        FBitmap32.ReadPixels(Rect(0, 0, FProject.Viewer.Buffer.ViewPort.Width, FProject.Viewer.Buffer.ViewPort.Height));
        FBitmap32.Create32BitsBitmap(FBitmap);
        DoSaveSnapshot('light.', TimeStamp, FrameIndex);
      end;
      if CheckBoxLightNoShadow.Checked then
      begin
        FProject.RenderTree.HDRType := htNone;
        FProject.RenderTree.ShadowEnable := False;
        FProject.RenderTree.ShadowMap.LightShader.Enabled := OldLightShader;
        FProject.Viewer.Buffer.Lighting := OldLighting;
        FProject.Viewer.Buffer.FogEnable := OldFogEnable;
        DoRenderBuffer;
        FBitmap32.ReadPixels(Rect(0, 0, FProject.Viewer.Buffer.ViewPort.Width, FProject.Viewer.Buffer.ViewPort.Height));
        FBitmap32.Create32BitsBitmap(FBitmap);
        DoSaveSnapshot('lightnoshadow.', TimeStamp, FrameIndex);
      end;
      if CheckBoxObjectsMask.Checked and (FMaskObjects.Count > 0) then
      begin
        FHiddenObjects.Clear;
        for I := 0 to FProject.SpacePartition.Count - 1 do
          if not FProject.SpacePartition.Get(I).Visible then
            FHiddenObjects.Add(FProject.SpacePartition.Get(I))
          else
            FProject.SpacePartition.Get(I).Visible := False;
        for I := 0 to FMaskObjects.Count - 1 do
          TOSWBaseSceneObject(FMaskObjects.List[I]).Visible := True;
        OldDrawMode := FProject.Terrain.HeightField.DrawMode;
        OldFieldVisible := FProject.Terrain.HeightField.Visible;
        OldFieldFlag := FProject.RenderTree.Terrain.HeightField.Flag180;
        OldHorizon := FProject.RenderTree.HorizonRender.Enabled;
        FProject.Terrain.HeightField.DrawMode := 2;
        FProject.Terrain.HeightField.Visible := False;
        FProject.RenderTree.Terrain.HeightField.Flag180 := False;
        FProject.RenderTree.HorizonRender.Enabled := False;
        FProject.RenderTree.HDRType := htNone;
        FProject.RenderTree.ShadowEnable := False;
        FProject.RenderTree.ShadowMap.LightShader.Enabled := False;
        FProject.Viewer.Buffer.Lighting := False;
        FProject.Viewer.Buffer.FogEnable := False;
        DoRenderBuffer;
        FProject.Terrain.HeightField.DrawMode := OldDrawMode;
        FProject.Terrain.HeightField.Visible := OldFieldVisible;
        FProject.RenderTree.Terrain.HeightField.Flag180 := OldFieldFlag;
        FProject.RenderTree.HorizonRender.Enabled := OldHorizon;
        FBitmap32.ReadDepth(Rect(0, 0, FProject.Viewer.Buffer.ViewPort.Width, FProject.Viewer.Buffer.ViewPort.Height));
        FBitmap32.DepthToLinearized(FProject.Camera.ZNear, FProject.Camera.ZFar);
        FBitmap32.LinearizedDepthToMask;
        FBitmap32.Create32BitsBitmap(FBitmap);
        DoSaveSnapshot('mask.', TimeStamp, FrameIndex);
        for I := 0 to FProject.SpacePartition.Count - 1 do
          FProject.SpacePartition.Get(I).Visible := True;
        for I := 0 to FHiddenObjects.Count - 1 do
          TOSWBaseSceneObject(FHiddenObjects.List[I]).Visible := False;
      end;
      FProject.RenderTree.HDRType := OldHDRType;
      FProject.RenderTree.ShadowEnable := OldShadowEnable;
      FProject.RenderTree.ShadowMap.LightShader.Enabled := OldLightShader;
      FProject.Viewer.Buffer.Lighting := OldLighting;
      FProject.Viewer.Buffer.FogEnable := OldFogEnable;
      DoRenderBuffer;
      FProject.Viewer.Buffer.PostRender := OldPostRender;
    end;
    if FCameraInfo <> nil then
    begin
      Struct := FCameraInfo.AddChild('*');
      Struct.WriteAsInteger('Frame', FFrame - 1);
      SetVector(V, FProject.Camera.AbsolutePosition);
      Struct.WriteAsAffineVector('Position', V);
      SetVector(V, FProject.Camera.AbsoluteAngleX, FProject.Camera.AbsoluteAngleY, FProject.Camera.AbsoluteAngleZ);
      Struct.WriteAsAffineVector('Rotation', V);
      Struct.WriteAsVector('Direction', FProject.Camera.AbsoluteDirection);
      Struct.WriteAsVector('Up', FProject.Camera.AbsoluteUp);
      Struct.WriteAsVector('Right', FProject.Camera.AbsoluteRight);
      Struct.WriteAsVector('DirectionToTarget', FProject.Camera.AbsoluteVectorToTarget);
      Struct.WriteAsVector('UpToTarget', FProject.Camera.AbsoluteUpVectorToTarget);
      Struct.WriteAsVector('RightToTarget', FProject.Camera.AbsoluteRightVectorToTarget);
      SetVector(V, FProject.Camera.TargetObject.AbsolutePosition);
      Struct.WriteAsAffineVector('TargetPosition', V);
      Dimension := MinInteger(FProject.Viewer.Buffer.ViewPort.Width, FProject.Viewer.Buffer.ViewPort.Height);
      Struct.WriteAsSingle('ViewportDimension', Dimension);
      Struct.WriteAsInteger('ViewPortWidth', FProject.Viewer.Buffer.ViewPort.Width);
      Struct.WriteAsInteger('ViewPortHeight', FProject.Viewer.Buffer.ViewPort.Height);
      FieldOfView := FProject.Camera.GetFieldOfView(Dimension);
      Struct.WriteAsSingle('FieldOfView', FieldOfView);
      Struct.WriteAsSingle('ZNear', FProject.Camera.ZNear);
      Struct.WriteAsSingle('ZFar', FProject.Camera.ZFar);
      Struct.WriteAsSingle('DepthOfView', FProject.Camera.DepthOfView);
      Struct.WriteAsSingle('FocalLength', FProject.Camera.FocalLength);
      Struct.WriteAsSingle('SceneScaleX', FProject.Camera.SceneScaleX);
      Struct.WriteAsSingle('SceneScaleY', FProject.Camera.SceneScaleY);
      Struct.WriteAsSingle('NearPlaneBias', FProject.Camera.NearPlaneBias);
      Struct.WriteAsSingle('NearPlane', FProject.Camera.NearPlane);
      VAperture := FProject.Camera.FocalLength * 2 * Tan(FieldOfView / 2 / 180 / Pi);
      HAperture := VAperture / (MaxInteger(FProject.Viewer.Buffer.ViewPort.Width,
        FProject.Viewer.Buffer.ViewPort.Height) / Dimension);
      Struct.WriteAsSingle('VAperture', VAperture);
      Struct.WriteAsSingle('HAperture', HAperture);
      AbsMatrix := FProject.Camera.AbsoluteMatrix;
      Matrix := Struct.AddChild('Matrix');
      Matrix.WriteAsVector('row0', AbsMatrix[0]);
      Matrix.WriteAsVector('row1', AbsMatrix[1]);
      Matrix.WriteAsVector('row2', AbsMatrix[2]);
      Matrix.WriteAsVector('row3', AbsMatrix[3]);
      glGetFloatv(GL_PROJECTION_MATRIX, @ProjMatrix);
      glGetFloatv(GL_MODELVIEW_MATRIX, @ViewMatrix);
      Matrix := Struct.AddChild('ModelViewMatrix');
      Matrix.WriteAsVector('row0', ViewMatrix[0]);
      Matrix.WriteAsVector('row1', ViewMatrix[1]);
      Matrix.WriteAsVector('row2', ViewMatrix[2]);
      Matrix.WriteAsVector('row3', ViewMatrix[3]);
      Matrix := Struct.AddChild('ProjectionMatrix');
      Matrix.WriteAsVector('row0', ProjMatrix[0]);
      Matrix.WriteAsVector('row1', ProjMatrix[1]);
      Matrix.WriteAsVector('row2', ProjMatrix[2]);
      Matrix.WriteAsVector('row3', ProjMatrix[3]);
    end;
    if FObjectsInfo <> nil then
      for I := 0 to FObjectsInfo.Count - 1 do
      begin
        Child := FObjectsInfo.GetChildByIndex(I);
        if (Child <> nil) and (I < FInfoObjects.Count) then
        begin
          Obj := TXGameObject(FInfoObjects.List[I]);
          Child := Child.GetChild('Frames');
          if (Child <> nil) and (Obj <> nil) then
          begin
            Struct := Child.AddChild('*');
            Struct.WriteAsInteger('Frame', FFrame - 1);
            SetVector(V, Obj.AbsolutePosition);
            Struct.WriteAsAffineVector('Position', V);
            SetVector(V, Obj.AbsoluteAngleX, Obj.AbsoluteAngleY, Obj.AbsoluteAngleZ);
            Struct.WriteAsAffineVector('Rotation', V);
            Struct.WriteAsVector('Direction', Obj.AbsoluteDirection);
            Struct.WriteAsVector('Up', Obj.AbsoluteUp);
            Struct.WriteAsVector('Right', Obj.AbsoluteRight);
            SetVector(V, Obj.AbsoluteScale);
            Struct.WriteAsAffineVector('Scale', V);
            AbsMatrix := Obj.AbsoluteMatrix;
            Matrix := Struct.AddChild('Matrix');
            Matrix.WriteAsVector('row0', AbsMatrix[0]);
            Matrix.WriteAsVector('row1', AbsMatrix[1]);
            Matrix.WriteAsVector('row2', AbsMatrix[2]);
            Matrix.WriteAsVector('row3', AbsMatrix[3]);
          end;
        end;
      end;
    if CheckBoxCapturingAutoPause.Checked and (FDrive > 0) then
      if DiskFree(FDrive) div 1024 < StrToInt64Def(SpinEditCaptureFreeDiskSpace.Text, 20) * 1024 then
      begin
        PauseCapture(True);
        ShowMessage('!! AutoPause low disk space !!');
      end;
    UpdateStatusBar;
    if FSnapshot then
      StopCapture;
  except
    StopCapture;
    ShowMessage('Exception occure while capturing.'#13'!! Stop capturing !!');
  end;
end;

procedure TFormCapture.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if FMode <> cmNone then
    Action := caNone
  else
    Action := caHide;
end;

procedure TFormCapture.UpdateStatusBar;
begin
  case FMode of
    cmCapturing: StatusBar.Panels[0].Text := 'Mode: cmCapturing';
    cmPaused: StatusBar.Panels[0].Text := 'Mode: cmPaused';
  else
    StatusBar.Panels[0].Text := 'Mode: cmNone';
  end;
  StatusBar.Panels[1].Text := 'Frame: ' + IntToStr(FFrame);
end;

procedure TFormCapture.ButtonSnapshotClick(Sender: TObject);
begin
  if FMode = cmNone then
  begin
    FSnapshot := True;
    StartCapture;
  end;
end;

procedure TFormCapture.ButtonObjectsInfoGetSelectedClick(Sender: TObject);
var
  I: Integer;
begin
  FInfoObjects.Clear;
  for I := 0 to FProject.EditManager.PickedObjects.Count - 1 do
    if FProject.EditManager.PickedObjects.Objects.Get(I) is TXGameObject then
      FInfoObjects.Add(FProject.EditManager.PickedObjects.Objects.Get(I));
  LabelObjectsInfoCount.Caption := IntToStr(FInfoObjects.Count);
end;

procedure TFormCapture.ButtonObjectsMaskGetSelectedClick(Sender: TObject);
var
  I: Integer;
begin
  FMaskObjects.Clear;
  for I := 0 to FProject.EditManager.PickedObjects.Count - 1 do
    if FProject.EditManager.PickedObjects.Objects.Get(I) is TXGameObject then
      FMaskObjects.Add(FProject.EditManager.PickedObjects.Objects.Get(I));
  LabelObjectsMaskCount.Caption := IntToStr(FMaskObjects.Count);
end;

end.
