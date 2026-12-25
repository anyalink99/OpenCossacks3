unit frmPFXTracer;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, StdCtrls, ComCtrls, Buttons,
  framePFXTracePreset, FRColorEditor, XTracerFX, OSWVectorTypes;

type
  TFormPFXTracer = class(TForm)
    ButtonApply: TButton;
    EditMaxPoints: TEdit;
    LabelMaxPoints: TLabel;
    EditMinStep: TEdit;
    LabelMinStep: TLabel;
    LabelOffset: TLabel;
    EditOffset: TEdit;
    SpeedButtonOffset: TSpeedButton;
    ComboBoxFXMode: TComboBox;
    LabelFXRenderMode: TLabel;
    CheckBoxAutoDivideParticle: TCheckBox;
    CheckBoxRayCast: TCheckBox;
    LabelUpVector: TLabel;
    SpeedButtonUpVector: TSpeedButton;
    EditUpVector: TEdit;
    LabelUpVectorCameraFactor: TLabel;
    EditUpVectorCameraFactor: TEdit;
    LabelMaterialName: TLabel;
    EditMaterialName: TEdit;
    CheckBoxRepeatable: TCheckBox;
    CheckBoxUseSorting: TCheckBox;
    CheckBoxWriteZ: TCheckBox;
    SpeedButtonAddPreset: TSpeedButton;
    SpeedButtonDeletePreset: TSpeedButton;
    PageControlPresets: TPageControl;
    LabelMatScrollSpeed: TLabel;
    EditMatScrollSpeed: TEdit;
    LabelFrequency: TLabel;
    EditFrequency: TEdit;
    LabelLineWidth: TLabel;
    EditLineWidth: TEdit;
    GroupBoxDispersion: TGroupBox;
    FramePFXTraceParticlePresetDispersion: TFramePFXTraceParticlePreset;
    LabelDispersionFreq: TLabel;
    EditDispersionFrequency: TEdit;
    LabelDispersionOffset: TLabel;
    SpeedButtonDispersionOffset: TSpeedButton;
    EditDispersionOffset: TEdit;
    LabelDispersionMatScrollSpeed: TLabel;
    EditDispersionMatScrollSpeed: TEdit;
    LabelDispersionLineWidth: TLabel;
    EditDispersionLineWidth: TEdit;
    LabelDispersionPhaseOffset: TLabel;
    EditDispersionPhaseOffset: TEdit;
    LabelDispersionMatOffset: TLabel;
    EditDispersionMatOffset: TEdit;
    LabelSmoothAlphaStartLength: TLabel;
    EditSmoothAlphaStartLength: TEdit;
    LabelSmoothAlphaEndLength: TLabel;
    EditSmoothAlphaEndLength: TEdit;
    RColorEditorSmoothAlphaStartColor: TRColorEditor;
    RColorEditorSmoothAlphaEndColor: TRColorEditor;
    CheckBoxUseInternSorting: TCheckBox;
    procedure EditFloatKeyPress(Sender: TObject; var Key: Char);
    procedure ButtonApplyClick(Sender: TObject);
    procedure SpeedButtonOffsetClick(Sender: TObject);
    procedure SpeedButtonUpVectorClick(Sender: TObject);
    procedure EditDispersionFrequencyChange(Sender: TObject);
    procedure SpeedButtonAddPresetClick(Sender: TObject);
    procedure SpeedButtonDeletePresetClick(Sender: TObject);
    procedure SpeedButtonDispersionOffsetClick(Sender: TObject);
  private
    FTracerFXManager: TXTracerFXManager;
    FOffset: TAffineVector;
    FDispersionOffset: TAffineVector;
    FUpVector: TAffineVector;
    procedure SetTracerFXManager(Value: TXTracerFXManager);
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    property TracerFXManager: TXTracerFXManager read FTracerFXManager write SetTracerFXManager;
  end;

function FormPFXTracer: TFormPFXTracer;

implementation

uses
  Math, frmTools, XMisc, FVectorEditor;

{$R *.dfm}

var
  vFormPFXTracer: TFormPFXTracer;

function FormPFXTracer: TFormPFXTracer;
begin
  if not Assigned(vFormPFXTracer) then
    vFormPFXTracer := TFormPFXTracer.Create(nil);
  Result := vFormPFXTracer;
end;

constructor TFormPFXTracer.Create(AOwner: TComponent);
var
  I: TXTracerFXRenderMode;
begin
  inherited Create(AOwner);
  ComboBoxFXMode.Clear;
  for I := Low(TXTracerFXRenderMode) to High(TXTracerFXRenderMode) do
    ComboBoxFXMode.AddItem(XTracerFXRenderModeNames[I], nil);
  ComboBoxFXMode.ItemIndex := 0;
end;

destructor TFormPFXTracer.Destroy;
begin
  if Self = vFormPFXTracer then
    vFormPFXTracer := nil;
  inherited Destroy;
end;

procedure TFormPFXTracer.SetTracerFXManager(Value: TXTracerFXManager);
var
  I: Integer;
  TabSheet: TTabSheet;
  Frame: TFramePFXTraceParticlePreset;
begin
  FTracerFXManager := Value;
  if Assigned(FTracerFXManager) then
  begin
    for I := PageControlPresets.PageCount - 1 downto FTracerFXManager.PresetsCount do
      PageControlPresets.Pages[I].Free;
    for I := 0 to FTracerFXManager.PresetsCount - 1 do
    begin
      if I >= PageControlPresets.PageCount then
      begin
        TabSheet := TTabSheet.Create(PageControlPresets);
        TabSheet.PageControl := PageControlPresets;
        TabSheet.ParentWindow := PageControlPresets.Handle;
        TabSheet.Parent := PageControlPresets;
        Frame := TFramePFXTraceParticlePreset.Create(TabSheet);
        Frame.ParentWindow := TabSheet.Handle;
        Frame.Parent := TabSheet;
        TabSheet.Tag := Integer(Frame);
      end
      else
      begin
        TabSheet := PageControlPresets.Pages[I];
        Frame := TFramePFXTraceParticlePreset(TabSheet.Tag);
      end;
      TabSheet.Caption := 'Preset ' + IntToStr(I);
      Frame.Preset := FTracerFXManager.PresetByIndex[I];
    end;
    TXFrmTools.SetIntValue(EditMaxPoints, FTracerFXManager.MaxPoints);
    TXFrmTools.SetFloatValue(EditMinStep, FTracerFXManager.MinStep, '%0.4f');
    FOffset := FTracerFXManager.Offset;
    TXFrmTools.SetValue(EditOffset, VectorAsString(FOffset));
    CheckBoxAutoDivideParticle.Checked := FTracerFXManager.AutoDivide;
    FUpVector := FTracerFXManager.UpVector;
    TXFrmTools.SetValue(EditUpVector, VectorAsString(FUpVector));
    TXFrmTools.SetFloatValue(EditUpVectorCameraFactor, FTracerFXManager.UpVectorCameraFactor, '%0.4f');
    TXFrmTools.SetFloatValue(EditFrequency, FTracerFXManager.Frequency, '%0.4f');
    TXFrmTools.SetFloatValue(EditLineWidth, FTracerFXManager.LineWidth, '%0.4f');
    CheckBoxRayCast.Checked := FTracerFXManager.RayCast;
    CheckBoxRepeatable.Checked := FTracerFXManager.Repeatable;
    CheckBoxUseSorting.Checked := FTracerFXManager.UseSorting;
    CheckBoxUseInternSorting.Checked := FTracerFXManager.InternSorting;
    CheckBoxWriteZ.Checked := FTracerFXManager.WriteZ;
    ComboBoxFXMode.ItemIndex := Integer(FTracerFXManager.RenderMode);
    EditMaterialName.Text := FTracerFXManager.MaterialName;
    TXFrmTools.SetFloatValue(EditMatScrollSpeed, FTracerFXManager.MatScrollSpeed, '%0.4f');
    TXFrmTools.SetFloatValue(EditDispersionLineWidth, FTracerFXManager.DispersionLineWidth, '%0.4f');
    TXFrmTools.SetFloatValue(EditDispersionMatScrollSpeed, FTracerFXManager.DispersionMatScrollSpeed, '%0.4f');
    TXFrmTools.SetFloatValue(EditDispersionFrequency, FTracerFXManager.DispersionFrequency, '%0.4f');
    FDispersionOffset := FTracerFXManager.DispersionOffset;
    TXFrmTools.SetValue(EditDispersionOffset, VectorAsString(FDispersionOffset));
    FramePFXTraceParticlePresetDispersion.Preset := FTracerFXManager.DispersionPresset;
    TXFrmTools.SetFloatValue(EditDispersionMatOffset, FTracerFXManager.DispersionMatOffset, '%0.4f');
    TXFrmTools.SetFloatValue(EditDispersionPhaseOffset, FTracerFXManager.DispersionPhaseOffset, '%0.4f');
    TXFrmTools.SetFloatValue(EditSmoothAlphaStartLength, FTracerFXManager.SmoothAlphaStartLength, '%0.4f');
    TXFrmTools.SetFloatValue(EditSmoothAlphaEndLength, FTracerFXManager.SmoothAlphaEndLength, '%0.4f');
    RColorEditorSmoothAlphaStartColor.Color := FTracerFXManager.SmoothStartColor;
    RColorEditorSmoothAlphaEndColor.Color := FTracerFXManager.SmoothEndColor;
    TXFrmTools.SetColorByTag(Self, clWindow, -1);
  end
  else
  begin
    for I := PageControlPresets.PageCount - 1 downto 0 do
      PageControlPresets.Pages[I].Free;
  end;
end;

procedure TFormPFXTracer.EditFloatKeyPress(Sender: TObject; var Key: Char);
begin
  if Key in [',', '.'] then
    Key := DecimalSeparator;
end;

procedure TFormPFXTracer.ButtonApplyClick(Sender: TObject);
var
  I: Integer;
begin

  if Assigned(FTracerFXManager) then
  begin
    FTracerFXManager.MaxPoints := TXFrmTools.GetIntValue(EditMaxPoints, FTracerFXManager.MaxPoints);
    FTracerFXManager.MinStep := TXFrmTools.GetFloatValue(EditMinStep, FTracerFXManager.MinStep);
    FTracerFXManager.Offset := FOffset;
    FTracerFXManager.UpVector := FUpVector;
    FTracerFXManager.UpVectorCameraFactor := TXFrmTools.GetFloatValue(EditUpVectorCameraFactor, FTracerFXManager.UpVectorCameraFactor);
    FTracerFXManager.RayCast := CheckBoxRayCast.Checked;
    FTracerFXManager.Repeatable := CheckBoxRepeatable.Checked;
    FTracerFXManager.UseSorting := CheckBoxUseSorting.Checked;
    FTracerFXManager.InternSorting := CheckBoxUseInternSorting.Checked;
    FTracerFXManager.AutoDivide := CheckBoxAutoDivideParticle.Checked;
    FTracerFXManager.WriteZ := CheckBoxWriteZ.Checked;
    FTracerFXManager.RenderMode := TXTracerFXRenderMode(ComboBoxFXMode.ItemIndex);
    FTracerFXManager.MaterialName := Trim(EditMaterialName.Text);
    FTracerFXManager.MatScrollSpeed := TXFrmTools.GetFloatValue(EditMatScrollSpeed, FTracerFXManager.MatScrollSpeed);
    FTracerFXManager.Frequency := TXFrmTools.GetFloatValue(EditFrequency, FTracerFXManager.Frequency);
    FTracerFXManager.LineWidth := TXFrmTools.GetFloatValue(EditLineWidth, FTracerFXManager.LineWidth);
    for I := 0 to PageControlPresets.PageCount - 1 do
      TFramePFXTraceParticlePreset(PageControlPresets.Pages[I].Tag).PresetApply;
    for I := 0 to FTracerFXManager.ParticlesCount - 1 do
      FTracerFXManager.SetupTracerPartice(FTracerFXManager.ParticleByIndex[I]);
    FTracerFXManager.DispersionLineWidth := TXFrmTools.GetFloatValue(EditDispersionLineWidth, FTracerFXManager.DispersionLineWidth);
    FTracerFXManager.DispersionMatScrollSpeed := TXFrmTools.GetFloatValue(EditDispersionMatScrollSpeed, FTracerFXManager.DispersionMatScrollSpeed);
    FTracerFXManager.DispersionFrequency := TXFrmTools.GetFloatValue(EditDispersionFrequency, FTracerFXManager.DispersionFrequency);
    FTracerFXManager.DispersionOffset := FDispersionOffset;
    FTracerFXManager.DispersionMatOffset := TXFrmTools.GetFloatValue(EditDispersionMatOffset, FTracerFXManager.DispersionMatOffset);
    FTracerFXManager.DispersionPhaseOffset := TXFrmTools.GetFloatValue(EditDispersionPhaseOffset, FTracerFXManager.DispersionPhaseOffset);
    FramePFXTraceParticlePresetDispersion.PresetApply;
    FTracerFXManager.SmoothAlphaStartLength := TXFrmTools.GetFloatValue(EditSmoothAlphaStartLength, FTracerFXManager.SmoothAlphaStartLength);
    FTracerFXManager.SmoothAlphaEndLength := TXFrmTools.GetFloatValue(EditSmoothAlphaEndLength, FTracerFXManager.SmoothAlphaEndLength);
    FTracerFXManager.SmoothStartColor := RColorEditorSmoothAlphaStartColor.Color;
    FTracerFXManager.SmoothEndColor := RColorEditorSmoothAlphaEndColor.Color;
    TracerFXManager := FTracerFXManager;
  end;
end;

procedure TFormPFXTracer.SpeedButtonOffsetClick(Sender: TObject);
begin
  if VectorEditorForm.Execute(FOffset[0], FOffset[1], FOffset[2]) then
    EditOffset.Text := VectorAsString(FOffset);
end;

procedure TFormPFXTracer.SpeedButtonDispersionOffsetClick(Sender: TObject);
begin
  if VectorEditorForm.Execute(FDispersionOffset[0], FDispersionOffset[1], FDispersionOffset[2]) then
    EditDispersionOffset.Text := VectorAsString(FDispersionOffset);
end;

procedure TFormPFXTracer.SpeedButtonUpVectorClick(Sender: TObject);
begin
  if VectorEditorForm.Execute(FUpVector[0], FUpVector[1], FUpVector[2]) then
    EditUpVector.Text := VectorAsString(FUpVector);
end;

procedure TFormPFXTracer.EditDispersionFrequencyChange(Sender: TObject);
begin
  if (Sender is TEdit) then
    TEdit(Sender).Color := clGray
  else if (Sender is TComboBox) then
    TComboBox(Sender).Color := clGray;
end;

procedure TFormPFXTracer.SpeedButtonAddPresetClick(Sender: TObject);
begin
  if Assigned(FTracerFXManager) then
  begin
    ButtonApply.Click;
    FTracerFXManager.AddPreset(-1);
    TracerFXManager := FTracerFXManager;
    PageControlPresets.ActivePageIndex := PageControlPresets.PageCount - 1;
  end;
end;

procedure TFormPFXTracer.SpeedButtonDeletePresetClick(Sender: TObject);
var
  Index: Integer;
begin
  if Assigned(FTracerFXManager) and Assigned(PageControlPresets.ActivePage) then
  begin
    Index := PageControlPresets.ActivePageIndex;
    PageControlPresets.ActivePage.Free;
    FTracerFXManager.DeletePreset(Index);
    PageControlPresets.ActivePageIndex := Min(Index, PageControlPresets.PageCount - 1);
  end;
end;

end.
