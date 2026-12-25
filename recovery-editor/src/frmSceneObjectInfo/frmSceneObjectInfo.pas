unit frmSceneObjectInfo;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, StdCtrls, Buttons, ComCtrls, OSWMisc,
  OSWScene, OSWCadencer;

type
  TFrmCadenceAble = class(TOSWCadenceAbleComponent)
  public
    procedure Notification(AComponent: TComponent; Operation: TOperation); override;
    procedure DoProgress(const ProgressTime: TProgressTimes); override;
  end;

  TFormSceneObjectInfo = class(TForm)
    LabelPositionX: TLabel;
    EditPositionX: TEdit;
    LabelPositionY: TLabel;
    EditPositionY: TEdit;
    LabelPositionZ: TLabel;
    EditPositionZ: TEdit;
    LabelUpX: TLabel;
    EditUpX: TEdit;
    LabelUpY: TLabel;
    EditUpY: TEdit;
    LabelUpZ: TLabel;
    EditUpZ: TEdit;
    LabelDirectionX: TLabel;
    EditDirectionX: TEdit;
    LabelDirectionY: TLabel;
    EditDirectionY: TEdit;
    LabelDirectionZ: TLabel;
    EditDirectionZ: TEdit;
    SpeedButtonRefresh: TSpeedButton;
    SpeedButtonApply: TSpeedButton;
    CheckBoxShowAxis: TCheckBox;
    SpeedButtonInteractive: TSpeedButton;
    TrackBarSpeed: TTrackBar;
    LabelChangeSpeed: TLabel;
    SpeedButtonPositionXY: TSpeedButton;
    SpeedButtonPositionYZ: TSpeedButton;
    SpeedButtonPositionXZ: TSpeedButton;
    Label1: TLabel;
    SpeedButtonUpXY: TSpeedButton;
    SpeedButtonUpYZ: TSpeedButton;
    SpeedButtonUpXZ: TSpeedButton;
    Label2: TLabel;
    SpeedButtonDirXY: TSpeedButton;
    SpeedButtonDirYZ: TSpeedButton;
    SpeedButtonDirXZ: TSpeedButton;
    Label3: TLabel;
    LabelScaleX: TLabel;
    EditScaleX: TEdit;
    LabelScaleY: TLabel;
    EditScaleY: TEdit;
    LabelScaleZ: TLabel;
    EditScaleZ: TEdit;
    Label4: TLabel;
    procedure EditKeyPress(Sender: TObject; var Key: Char);
    procedure SpeedButtonRefreshClick(Sender: TObject);
    procedure SpeedButtonApplyClick(Sender: TObject);
    procedure CheckBoxShowAxisClick(Sender: TObject);
    procedure EditChange(Sender: TObject);
    procedure SpeedButtonInteractiveClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    FSceneObject: TOSWBaseSceneObject;
    FCadenceAble: TFrmCadenceAble;
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    class procedure Execute(ASceneObject: TOSWBaseSceneObject; ACadencer: TOSWCadencer);
    procedure DoProgress(const ProgressTime: TProgressTimes);
  end;

implementation

uses
  OSWVectorTypes, OSWGeometry, OSWKeyboard, frmTools;

{$R *.dfm}

var
  gTheFormsceneobjectinfo: TFormSceneObjectInfo;

procedure TFrmCadenceAble.DoProgress(const ProgressTime: TProgressTimes);
begin
  TFormSceneObjectInfo(Owner).DoProgress(ProgressTime);
end;

procedure TFrmCadenceAble.Notification(AComponent: TComponent; Operation: TOperation);
begin
  inherited Notification(AComponent, Operation);
end;

procedure TFormSceneObjectInfo.EditKeyPress(Sender: TObject; var Key: Char);
begin
  if Key in [',', '.'] then
    Key := DecimalSeparator;
end;

procedure TFormSceneObjectInfo.SpeedButtonRefreshClick(Sender: TObject);
begin
  if FSceneObject <> nil then
  begin
    EditPositionX.Color := clWindow;
    EditPositionY.Color := clWindow;
    EditPositionZ.Color := clWindow;
    EditScaleX.Color := clWindow;
    EditScaleY.Color := clWindow;
    EditScaleZ.Color := clWindow;
    EditUpX.Color := clWindow;
    EditUpY.Color := clWindow;
    EditUpZ.Color := clWindow;
    EditDirectionX.Color := clWindow;
    EditDirectionY.Color := clWindow;
    EditDirectionZ.Color := clWindow;
    TXFrmTools.SetValue(EditPositionX, FSceneObject.Position.X, '%0.4f');
    TXFrmTools.SetValue(EditPositionY, FSceneObject.Position.Y, '%0.4f');
    TXFrmTools.SetValue(EditPositionZ, FSceneObject.Position.Z, '%0.4f');
    TXFrmTools.SetValue(EditScaleX, FSceneObject.Scale.X, '%0.4f');
    TXFrmTools.SetValue(EditScaleY, FSceneObject.Scale.Y, '%0.4f');
    TXFrmTools.SetValue(EditScaleZ, FSceneObject.Scale.Z, '%0.4f');
    TXFrmTools.SetValue(EditUpX, FSceneObject.Up.X, '%0.4f');
    TXFrmTools.SetValue(EditUpY, FSceneObject.Up.Y, '%0.4f');
    TXFrmTools.SetValue(EditUpZ, FSceneObject.Up.Z, '%0.4f');
    TXFrmTools.SetValue(EditDirectionX, FSceneObject.Direction.X, '%0.4f');
    TXFrmTools.SetValue(EditDirectionY, FSceneObject.Direction.Y, '%0.4f');
    TXFrmTools.SetValue(EditDirectionZ, FSceneObject.Direction.Z, '%0.4f');
    TXFrmTools.SetValue(CheckBoxShowAxis, FSceneObject.ShowAxes);
  end;
end;

procedure TFormSceneObjectInfo.SpeedButtonApplyClick(Sender: TObject);
begin
  if FSceneObject <> nil then
  begin
    FSceneObject.Position.X := TXFrmTools.GetValue(EditPositionX, FSceneObject.Position.X);
    FSceneObject.Position.Y := TXFrmTools.GetValue(EditPositionY, FSceneObject.Position.Y);
    FSceneObject.Position.Z := TXFrmTools.GetValue(EditPositionZ, FSceneObject.Position.Z);
    FSceneObject.Scale.X := TXFrmTools.GetValue(EditScaleX, FSceneObject.Scale.X);
    FSceneObject.Scale.Y := TXFrmTools.GetValue(EditScaleY, FSceneObject.Scale.Y);
    FSceneObject.Scale.Z := TXFrmTools.GetValue(EditScaleZ, FSceneObject.Scale.Z);
    FSceneObject.Up.X := TXFrmTools.GetValue(EditUpX, FSceneObject.Up.X);
    FSceneObject.Up.Y := TXFrmTools.GetValue(EditUpY, FSceneObject.Up.Y);
    FSceneObject.Up.Z := TXFrmTools.GetValue(EditUpZ, FSceneObject.Up.Z);
    FSceneObject.Direction.X := TXFrmTools.GetValue(EditDirectionX, FSceneObject.Direction.X);
    FSceneObject.Direction.Y := TXFrmTools.GetValue(EditDirectionY, FSceneObject.Direction.Y);
    FSceneObject.Direction.Z := TXFrmTools.GetValue(EditDirectionZ, FSceneObject.Direction.Z);
    SpeedButtonRefresh.Click;
  end;
end;

class procedure TFormSceneObjectInfo.Execute(ASceneObject: TOSWBaseSceneObject; ACadencer: TOSWCadencer);
begin
  if ASceneObject = nil then
    gTheFormsceneobjectinfo.Free
  else
  begin
    if gTheFormsceneobjectinfo = nil then
      gTheFormsceneobjectinfo := TFormSceneObjectInfo.Create(nil);
    ACadencer.Subscribe(gTheFormsceneobjectinfo.FCadenceAble);
    gTheFormsceneobjectinfo.FSceneObject := ASceneObject;
    gTheFormsceneobjectinfo.SpeedButtonRefresh.Click;
    gTheFormsceneobjectinfo.Caption := 'Catch Object - [' + ASceneObject.ToString + ']';
    gTheFormsceneobjectinfo.SpeedButtonInteractive.Down := False;
    gTheFormsceneobjectinfo.Show;
  end;
end;

destructor TFormSceneObjectInfo.Destroy;
begin
  if Self = gTheFormsceneobjectinfo then
    gTheFormsceneobjectinfo := nil;
  FCadenceAble.Free;
  inherited Destroy;
end;

procedure TFormSceneObjectInfo.CheckBoxShowAxisClick(Sender: TObject);
begin
  if FSceneObject <> nil then
    FSceneObject.ShowAxes := CheckBoxShowAxis.Checked;
end;

procedure TFormSceneObjectInfo.EditChange(Sender: TObject);
begin
  TEdit(Sender).Color := clSilver;
end;

constructor TFormSceneObjectInfo.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FCadenceAble := TFrmCadenceAble.Create(Self);
end;

procedure TFormSceneObjectInfo.DoProgress(const ProgressTime: TProgressTimes);
var
  DX, DY: Single;
  Changed: Boolean;
begin
  if SpeedButtonInteractive.Down then
  begin
    if FSceneObject = nil then
    begin
      SpeedButtonInteractive.Down := False;
      Exit;
    end;
    TOSWKeyboard.UpdateKeys;
    DX := 0;
    DY := 0;
    Changed := False;
    if TOSWKeyboard.IsKeyDown(VK_LEFT) then
      DX := DX - TrackBarSpeed.Position / 100;
    if TOSWKeyboard.IsKeyDown(VK_RIGHT) then
      DX := DX + TrackBarSpeed.Position / 100;
    if TOSWKeyboard.IsKeyDown(VK_DOWN) then
      DY := DY - TrackBarSpeed.Position / 100;
    if TOSWKeyboard.IsKeyDown(VK_UP) then
      DY := DY + TrackBarSpeed.Position / 100;
    DX := DX * ProgressTime.DeltaTime;
    DY := DY * ProgressTime.DeltaTime;
    if TOSWKeyboard.IsKeyDown(VK_CONTROL) and TOSWKeyboard.IsKeyDown(VK_SHIFT) then
    begin
      Changed := True;
      FSceneObject.Scale.X := FSceneObject.Scale.X + DY;
      FSceneObject.Scale.Y := FSceneObject.Scale.Y + DY;
      FSceneObject.Scale.Z := FSceneObject.Scale.Z + DY;
    end
    else if TOSWKeyboard.IsKeyDown(VK_CONTROL) then
    begin
      if SpeedButtonPositionXY.Down then
      begin
        Changed := True;
        FSceneObject.Position.X := FSceneObject.Position.X + DX;
        FSceneObject.Position.Y := FSceneObject.Position.Y + DY;
      end
      else if SpeedButtonPositionYZ.Down then
      begin
        Changed := True;
        FSceneObject.Position.Y := FSceneObject.Position.Y + DX;
        FSceneObject.Position.Z := FSceneObject.Position.Z + DY;
      end
      else if SpeedButtonPositionXZ.Down then
      begin
        Changed := True;
        FSceneObject.Position.X := FSceneObject.Position.X + DX;
        FSceneObject.Position.Z := FSceneObject.Position.Z + DY;
      end;
    end
    else if TOSWKeyboard.IsKeyDown(VK_SHIFT) then
    begin
      if SpeedButtonUpXY.Down then
      begin
        Changed := True;
        FSceneObject.Up.AsVector := VectorRotate(FSceneObject.Up.AsVector, XVector, DX);
        FSceneObject.Up.AsVector := VectorRotate(FSceneObject.Up.AsVector, YVector, DY);
      end
      else if SpeedButtonUpYZ.Down then
      begin
        Changed := True;
        FSceneObject.Up.AsVector := VectorRotate(FSceneObject.Up.AsVector, YVector, DX);
        FSceneObject.Up.AsVector := VectorRotate(FSceneObject.Up.AsVector, ZVector, DY);
      end
      else if SpeedButtonUpXZ.Down then
      begin
        Changed := True;
        FSceneObject.Up.AsVector := VectorRotate(FSceneObject.Up.AsVector, XVector, DX);
        FSceneObject.Up.AsVector := VectorRotate(FSceneObject.Up.AsVector, ZVector, DY);
      end;
    end
    else if TOSWKeyboard.IsKeyDown(VK_MENU) then
    begin
      if SpeedButtonDirXY.Down then
      begin
        Changed := True;
        FSceneObject.Direction.AsVector := VectorRotate(FSceneObject.Direction.AsVector, XVector, DX);
        FSceneObject.Direction.AsVector := VectorRotate(FSceneObject.Direction.AsVector, YVector, DY);
      end
      else if SpeedButtonDirYZ.Down then
      begin
        Changed := True;
        FSceneObject.Direction.AsVector := VectorRotate(FSceneObject.Direction.AsVector, YVector, DX);
        FSceneObject.Direction.AsVector := VectorRotate(FSceneObject.Direction.AsVector, ZVector, DY);
      end
      else if SpeedButtonDirXZ.Down then
      begin
        Changed := True;
        FSceneObject.Direction.AsVector := VectorRotate(FSceneObject.Direction.AsVector, XVector, DX);
        FSceneObject.Direction.AsVector := VectorRotate(FSceneObject.Direction.AsVector, ZVector, DY);
      end;
    end;
    if Changed then
    begin
      SpeedButtonRefresh.Click;
      ActiveControl := nil;
    end;
  end;
end;

procedure TFormSceneObjectInfo.SpeedButtonInteractiveClick(Sender: TObject);
begin
  ActiveControl := nil;
end;

procedure TFormSceneObjectInfo.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  FSceneObject := nil;
  SpeedButtonInteractive.Down := False;
  Action := caFree;
end;

end.
