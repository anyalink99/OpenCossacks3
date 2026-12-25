unit frmPFXTracer;

{ Interface of the recovered unit with empty bodies, made by tools/editor_decl.py. }

{$WARNINGS OFF}{$HINTS OFF}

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

procedure TFormPFXTracer.EditFloatKeyPress(Sender: TObject; var Key: Char); {@006629C0}
begin
end;

procedure TFormPFXTracer.ButtonApplyClick(Sender: TObject); {@006629D4}
begin
end;

procedure TFormPFXTracer.SpeedButtonOffsetClick(Sender: TObject); {@00662DD4}
begin
end;

procedure TFormPFXTracer.SpeedButtonUpVectorClick(Sender: TObject); {@00662EBC}
begin
end;

procedure TFormPFXTracer.EditDispersionFrequencyChange(Sender: TObject); {@00662F30}
begin
end;

procedure TFormPFXTracer.SpeedButtonAddPresetClick(Sender: TObject); {@00662F74}
begin
end;

procedure TFormPFXTracer.SpeedButtonDeletePresetClick(Sender: TObject); {@00662FC8}
begin
end;

procedure TFormPFXTracer.SpeedButtonDispersionOffsetClick(Sender: TObject); {@00662E48}
begin
end;

procedure TFormPFXTracer.SetTracerFXManager(Value: TXTracerFXManager); {@00662444}
begin
end;

constructor TFormPFXTracer.Create(AOwner: TComponent); {@00662380}
begin
end;

destructor TFormPFXTracer.Destroy; {@00662410}
begin
end;

function FormPFXTracer: TFormPFXTracer; {@0066235C}
begin
end;

end.
