unit framePFXTracePreset;

{ Interface of the recovered unit with empty bodies, made by tools/editor_decl.py. }

{$WARNINGS OFF}{$HINTS OFF}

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

procedure TFramePFXTraceParticlePreset.EditFloatKeyPress(Sender: TObject; var Key: Char); {@00661864}
begin
end;

procedure TFramePFXTraceParticlePreset.EditChange(Sender: TObject); {@00661AA0}
begin
end;

procedure TFramePFXTraceParticlePreset.SetPreset(Value: TXTracerFXLifePreset); {@00661878}
begin
end;

procedure TFramePFXTraceParticlePreset.PresetApply; {@00661990}
begin
end;

end.
