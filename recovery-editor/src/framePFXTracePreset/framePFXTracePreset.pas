unit framePFXTracePreset;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, StdCtrls, FRColorEditor, XTracerFX;

type
  TFramePFXTraceParticlePreset = class(TFrame)
    LabelMatTileLength: TLabel;
    LabelWaveLength: TLabel;
    LabelTraceSize: TLabel;
    LabelAmplitude: TLabel;
    EditMatTileLength: TEdit;
    EditWaveLength: TEdit;
    EditTraceSize: TEdit;
    EditAmplitude: TEdit;
    ColorEditorColor: TRColorEditor;
    LabelLifeTime: TLabel;
    EditLifeTime: TEdit;
    LabelRotation: TLabel;
    EditRotation: TEdit;
    LabelScaleRotation: TLabel;
    EditScaleRotation: TEdit;
    procedure EditFloatKeyPress(Sender: TObject; var Key: Char);
    procedure EditChange(Sender: TObject);
  private
    FPreset: TXTracerFXLifePreset;
  public
    procedure SetPreset(Value: TXTracerFXLifePreset);
    procedure PresetApply;
    property Preset: TXTracerFXLifePreset read FPreset write SetPreset;
  end;

implementation

uses
  frmTools;

{$R *.dfm}

procedure TFramePFXTraceParticlePreset.EditFloatKeyPress(Sender: TObject; var Key: Char);
begin
  if Key in [',', '.'] then
    Key := DecimalSeparator;
end;

procedure TFramePFXTraceParticlePreset.SetPreset(Value: TXTracerFXLifePreset);
begin
  FPreset := Value;
  if Assigned(FPreset) then
  begin
    ColorEditorColor.Color := FPreset.Color;
    TXFrmTools.SetFloatValue(EditTraceSize, FPreset.TraceSize, '%0.4f');
    TXFrmTools.SetFloatValue(EditWaveLength, FPreset.WaveLength, '%0.4f');
    TXFrmTools.SetFloatValue(EditAmplitude, FPreset.Amplitude, '%0.4f');
    TXFrmTools.SetFloatValue(EditMatTileLength, FPreset.MatTileLength, '%0.4f');
    TXFrmTools.SetFloatValue(EditLifeTime, FPreset.LifeTime, '%0.4f');
    TXFrmTools.SetFloatValue(EditScaleRotation, FPreset.ScaleRotation, '%0.4f');
    TXFrmTools.SetFloatValue(EditRotation, FPreset.Rotation, '%0.4f');
    TXFrmTools.SetColorByTag(Self, clWindow, -1);
  end;
end;

procedure TFramePFXTraceParticlePreset.PresetApply;
begin
  if Assigned(FPreset) then
  begin
    FPreset.Color := ColorEditorColor.Color;
    FPreset.TraceSize := TXFrmTools.GetFloatValue(EditTraceSize, FPreset.TraceSize);
    FPreset.WaveLength := TXFrmTools.GetFloatValue(EditWaveLength, FPreset.WaveLength);
    FPreset.Amplitude := TXFrmTools.GetFloatValue(EditAmplitude, FPreset.Amplitude);
    FPreset.MatTileLength := TXFrmTools.GetFloatValue(EditMatTileLength, FPreset.MatTileLength);
    FPreset.LifeTime := TXFrmTools.GetFloatValue(EditLifeTime, FPreset.LifeTime);
    FPreset.ScaleRotation := TXFrmTools.GetFloatValue(EditScaleRotation, FPreset.ScaleRotation);
    FPreset.Rotation := TXFrmTools.GetFloatValue(EditRotation, FPreset.Rotation);
    SetPreset(FPreset);
  end;
end;

procedure TFramePFXTraceParticlePreset.EditChange(Sender: TObject);
begin
  if Sender is TEdit then
    TEdit(Sender).Color := clGray
  else if Sender is TComboBox then
    TComboBox(Sender).Color := clGray;
end;

end.
