unit frmAnimationPreview;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, ComCtrls, StdCtrls, Buttons, Spin,
  OSWMisc, XBaseActor, XGameObject, XProject;

type
  TFormAnimationPreview = class(TForm)
    TrackBarAnimationFrame: TTrackBar;
    ListBoxFramesList: TListBox;
    ComboBoxACL_or_AAF: TComboBox;
    SpeedButtonBackward: TSpeedButton;
    SpeedButtonForward: TSpeedButton;
    SpeedButtonNextFrame: TSpeedButton;
    SpeedButtonPrevFrame: TSpeedButton;
    LabelFPS: TLabel;
    SpinEditFPS: TSpinEdit;
    SpeedButtonAddToList: TSpeedButton;
    EditRangeFrom: TEdit;
    EditRangeTo: TEdit;
    SpeedButtonDelete: TSpeedButton;
    SpeedButtonUp: TSpeedButton;
    SpeedButtonDown: TSpeedButton;
    procedure SpeedButtonPrevFrameClick(Sender: TObject);
    procedure SpeedButtonNextFrameClick(Sender: TObject);
    procedure ComboBoxACL_or_AAFKeyPress(Sender: TObject; var Key: Char);
    procedure SpeedButtonAddToListClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure SpeedButtonDeleteClick(Sender: TObject);
    procedure TrackBarAnimationFrameChange(Sender: TObject);
  private
    FAnimateObject: TXGameObject;
    FAnimations: TXAnimations;
    FOldAnimationIndex: Integer;
    FOldStartFrame: Integer;
    FOldEndFrame: Integer;
    FOldCurrentFrame: Integer;
    FFramesElapsed: Single;
    FCurrentAnimation: TXAnimation;
    FCurrentFrame: Integer;
    FProject: TXProject;
    FCadenceProxy: TOSWCadenceAbleComponentProxy;
    procedure DoProgress(const ProgressTime: TProgressTimes);
    procedure AddFrameAnimation(const AName: string);
    procedure AddFrameRange(AFrom, ATo: Integer);
    function GetFrameCount: Integer;
    function CalcCurrentFrame: Boolean;
    procedure SetAnimateObject(Value: TXGameObject);
    procedure NextFrame;
    procedure PrevFrame;
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    procedure SetProject(Value: TXProject);
    property AnimateObject: TXGameObject read FAnimateObject write SetAnimateObject;
    property Project: TXProject read FProject write SetProject;
  end;

function FormAnimationPreview: TFormAnimationPreview;

implementation

uses
  Math;

{$R *.dfm}

var
  gTheFormanimationpreview: TFormAnimationPreview;

function FormAnimationPreview: TFormAnimationPreview;
begin
  if gTheFormanimationpreview = nil then
    gTheFormanimationpreview := TFormAnimationPreview.Create(nil);
  Result := gTheFormanimationpreview;
end;

constructor TFormAnimationPreview.Create(AOwner: TComponent);
begin
  FAnimations := TXAnimations.Create;
  FCadenceProxy := TOSWCadenceAbleComponentProxy.Create(nil);
  FCadenceProxy.OnProgress := DoProgress;
  inherited;
end;

destructor TFormAnimationPreview.Destroy;
begin
  if Self = gTheFormanimationpreview then
    gTheFormanimationpreview := nil;
  FAnimations.Free;
  FCadenceProxy.Free;
  inherited;
end;

procedure TFormAnimationPreview.DoProgress(const ProgressTime: TProgressTimes);
var
  Animation: TXAnimation;
begin
  if FAnimateObject <> nil then
  begin
    FFramesElapsed := StrToIntDef(SpinEditFPS.Text, 0) * ProgressTime.DeltaTime + FFramesElapsed;
    while FFramesElapsed >= 1 do
    begin
      FFramesElapsed := FFramesElapsed - 1;
      if SpeedButtonForward.Down then
        NextFrame
      else if SpeedButtonBackward.Down then
        PrevFrame;
    end;
    FAnimateObject.Actor.IntervalFactor := 0;
    if CalcCurrentFrame then
    begin
      Animation := FAnimateObject.Actor.MasterObject.Animations.FindName(FCurrentAnimation.Name);
      if Animation <> nil then
      begin
        if (FAnimateObject.Actor.StartFrame <> Animation.StartFrame) or
          (FAnimateObject.Actor.EndFrame <> Animation.EndFrame) then
          FAnimateObject.Actor.SwitchToAnimation(Animation.Index, False);
      end
      else
      begin
        FAnimateObject.Actor.StartFrame := Min(FCurrentAnimation.StartFrame, FAnimateObject.Actor.FrameCount);
        FAnimateObject.Actor.EndFrame := Min(FCurrentAnimation.EndFrame, FAnimateObject.Actor.FrameCount);
      end;
      FAnimateObject.Actor.CurrentFrame := FCurrentFrame;
    end;
  end;
end;

procedure TFormAnimationPreview.AddFrameAnimation(const AName: string);
var
  Source, Animation: TXAnimation;
begin
  Source := FAnimateObject.Actor.MasterObject.Animations.FindName(AName);
  if Source <> nil then
  begin
    Animation := FAnimations.Add;
    Animation.Assign(Source);
    ListBoxFramesList.AddItem(Animation.DisplayName, Animation);
    TrackBarAnimationFrame.Min := 0;
    TrackBarAnimationFrame.Max := GetFrameCount;
  end;
end;

procedure TFormAnimationPreview.AddFrameRange(AFrom, ATo: Integer);
var
  Animation: TXAnimation;
begin
  if AFrom <> ATo then
  begin
    Animation := FAnimations.Add;
    Animation.Name := '';
    Animation.StartFrame := Min(AFrom, ATo);
    Animation.EndFrame := Max(AFrom, ATo);
    ListBoxFramesList.AddItem(Animation.DisplayName, Animation);
    TrackBarAnimationFrame.Min := 0;
    TrackBarAnimationFrame.Max := GetFrameCount;
  end;
end;

function TFormAnimationPreview.GetFrameCount: Integer;
var
  I: Integer;
begin
  Result := 0;
  for I := 0 to FAnimations.Count - 1 do
    with FAnimations[I] do
      Inc(Result, EndFrame - StartFrame);
end;

function TFormAnimationPreview.CalcCurrentFrame: Boolean;
var
  I: Integer;
begin
  FCurrentFrame := 0;
  for I := 0 to FAnimations.Count - 1 do
  begin
    FCurrentAnimation := FAnimations[I];
    if FCurrentAnimation.EndFrame - FCurrentAnimation.StartFrame + FCurrentFrame >= TrackBarAnimationFrame.Position then
    begin
      FCurrentFrame := FCurrentAnimation.StartFrame + (TrackBarAnimationFrame.Position - FCurrentFrame);
      Result := True;
      Exit;
    end;
    Inc(FCurrentFrame, FCurrentAnimation.EndFrame - FCurrentAnimation.StartFrame);
  end;
  FCurrentAnimation := nil;
  FCurrentFrame := 0;
  Result := False;
end;

procedure TFormAnimationPreview.SetAnimateObject(Value: TXGameObject);
var
  I: Integer;
begin
  if Value = FAnimateObject then
    Exit;
  Caption := 'No GameObject Attached';
  ComboBoxACL_or_AAF.Clear;
  ListBoxFramesList.Clear;
  FAnimations.Clear;
  if FAnimateObject <> nil then
  begin
    FAnimateObject.Actor.SwitchToAnimation(FOldAnimationIndex, False);
    FAnimateObject.Actor.StartFrame := FOldStartFrame;
    FAnimateObject.Actor.EndFrame := FOldEndFrame;
    FAnimateObject.Actor.CurrentFrame := FOldCurrentFrame;
    FAnimateObject.Actor.IntervalFactor := 1;
  end;
  FAnimateObject := Value;
  if FAnimateObject <> nil then
  begin
    Caption := FAnimateObject.ToString;
    for I := 0 to FAnimateObject.Actor.MasterObject.Animations.Count - 1 do
      ComboBoxACL_or_AAF.AddItem(FAnimateObject.Actor.MasterObject.Animations[I].Name,
        FAnimateObject.Actor.MasterObject.Animations[I]);
    FOldAnimationIndex := FAnimateObject.Actor.AnimationIndex;
    FOldStartFrame := FAnimateObject.Actor.StartFrame;
    FOldEndFrame := FAnimateObject.Actor.EndFrame;
    FOldCurrentFrame := FAnimateObject.Actor.CurrentFrame;
    FAnimateObject.Actor.IntervalFactor := 0;
    AddFrameAnimation(FAnimateObject.Actor.FrameAnimationName);
    TrackBarAnimationFrame.Position := 0;
    FFramesElapsed := 0;
  end;
end;

procedure TFormAnimationPreview.NextFrame;
begin
  if TrackBarAnimationFrame.Position + 1 >= GetFrameCount then
    TrackBarAnimationFrame.Position := 0
  else
    TrackBarAnimationFrame.Position := TrackBarAnimationFrame.Position + 1;
end;

procedure TFormAnimationPreview.PrevFrame;
begin
  if TrackBarAnimationFrame.Position = 0 then
    TrackBarAnimationFrame.Position := Max(0, GetFrameCount - 1)
  else
    TrackBarAnimationFrame.Position := TrackBarAnimationFrame.Position - 1;
end;

procedure TFormAnimationPreview.SpeedButtonPrevFrameClick(Sender: TObject);
begin
  SpeedButtonBackward.Down := False;
  SpeedButtonForward.Down := False;
  PrevFrame;
end;

procedure TFormAnimationPreview.SpeedButtonNextFrameClick(Sender: TObject);
begin
  SpeedButtonBackward.Down := False;
  SpeedButtonForward.Down := False;
  NextFrame;
end;

procedure TFormAnimationPreview.SetProject(Value: TXProject);
begin
  if Value <> FProject then
  begin
    if FProject <> nil then
      FProject.Cadencer.UnSubscribe(FCadenceProxy);
    FProject := Value;
    if FProject <> nil then
      FProject.Cadencer.Subscribe(FCadenceProxy);
  end;
end;

procedure TFormAnimationPreview.ComboBoxACL_or_AAFKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then
  begin
    Key := #0;
    AddFrameAnimation(ComboBoxACL_or_AAF.Text);
  end;
end;

procedure TFormAnimationPreview.SpeedButtonAddToListClick(Sender: TObject);
begin
  AddFrameRange(StrToIntDef(EditRangeFrom.Text, 0), StrToIntDef(EditRangeTo.Text, 0));
end;

procedure TFormAnimationPreview.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caHide;
  AnimateObject := nil;
end;

procedure TFormAnimationPreview.SpeedButtonDeleteClick(Sender: TObject);
begin
  if ListBoxFramesList.ItemIndex >= 0 then
  begin
    ListBoxFramesList.Items.Objects[ListBoxFramesList.ItemIndex].Free;
    ListBoxFramesList.Items.Delete(ListBoxFramesList.ItemIndex);
    TrackBarAnimationFrame.Min := 0;
    TrackBarAnimationFrame.Max := GetFrameCount;
  end;
end;

procedure TFormAnimationPreview.TrackBarAnimationFrameChange(Sender: TObject);
begin
  if CalcCurrentFrame then
  begin
    ListBoxFramesList.ItemIndex := ListBoxFramesList.Items.IndexOfObject(FCurrentAnimation);
    if FAnimateObject = nil then
      Caption := 'No GameObject Attached  [Frame: ' + IntToStr(FCurrentFrame) + ']'
    else
      Caption := FAnimateObject.ToString + '  [Frame: ' + IntToStr(FCurrentFrame) + ']';
  end;
end;

end.
