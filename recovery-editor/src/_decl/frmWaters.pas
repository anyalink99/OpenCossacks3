unit frmWaters;

{ Interface of the recovered unit with empty bodies, made by tools/editor_decl.py. }

{$WARNINGS OFF}{$HINTS OFF}

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, StdCtrls, Buttons, XWater;

type
  TFormWaters = class(TForm)
    ListBoxWaters: TListBox;
    LabelWaters: TLabel;
    LabelCurrentWater: TLabel;
    ComboBoxCurrentWater: TComboBox;
    ButtonAddWater: TButton;
    ButtonRemoveWater: TButton;
    GroupBoxWater: TGroupBox;
    LabelReflectionAmount: TLabel;
    EditReflectionAmount: TEdit;
    LabelWaterAmount: TLabel;
    EditWaterAmount: TEdit;
    LabelFresnelPower: TLabel;
    EditFresnelPower: TEdit;
    LabelFresnelBias: TLabel;
    EditFresnelBias: TEdit;
    LabelhdrMultiplier: TLabel;
    EdithdrMultiplier: TEdit;
    LabelWaveFreq: TLabel;
    EditWaveFreq: TEdit;
    LabelWaveAmp: TLabel;
    EditWaveAmp: TEdit;
    LabeldistFactor: TLabel;
    EditdistFactor: TEdit;
    LabelbumpFactor: TLabel;
    EditBumpFactor: TEdit;
    LabeltexScaleS: TLabel;
    EditTexScaleS: TEdit;
    LabeltexScaleT: TLabel;
    EditTexScaleT: TEdit;
    LabelWaveDir0_X: TLabel;
    EditWaveDir0_X: TEdit;
    LabelWaveDir0_Y: TLabel;
    EditWaveDir0_Y: TEdit;
    LabelWaveDir1_X: TLabel;
    EditWaveDir1_X: TEdit;
    LabelWaveDir1_Y: TLabel;
    EditWaveDir1_Y: TEdit;
    LabelSpeed: TLabel;
    EditSpeed: TEdit;
    LabelName: TLabel;
    EditName: TEdit;
    LabelMaxDepth: TLabel;
    EditMaxDepth: TEdit;
    LabelMinDepth: TLabel;
    EditMinDepth: TEdit;
    LabelMaxAlpha: TLabel;
    EditMaxAlpha: TEdit;
    LabelMinAlpha: TLabel;
    EditMinAlpha: TEdit;
    LabelDeepColor: TLabel;
    EditDeepColor: TEdit;
    ButtonDeepColor: TButton;
    EditShallowColor: TEdit;
    LabelShallowColor: TLabel;
    ButtonShallowColor: TButton;
    LabelNormalMapLibMaterialName: TLabel;
    EditNormalMapLibMaterialName: TEdit;
    LabelDiffuseMapLibMaterialName: TLabel;
    EditDiffuseMapLibMaterialName: TEdit;
    LabelWidth: TLabel;
    EditWidth: TEdit;
    LabelHeight: TLabel;
    EditHeight: TEdit;
    LabelOffset: TLabel;
    EditOffset: TEdit;
    LabelLayerCount: TLabel;
    EditLayerCount: TEdit;
    LabelClipPlane: TLabel;
    EditClipPlane: TEdit;
    ButtonClipPlane: TButton;
    CheckBoxClipPlaneEnable: TCheckBox;
    LabelMaterialLibraryFileName: TLabel;
    EditMaterialLibraryFileName: TEdit;
    ButtonMaterialLibrary: TButton;
    ButtonOpen: TButton;
    ButtonSave: TButton;
    OpenDialog: TOpenDialog;
    SaveDialog: TSaveDialog;
    ButtonVP: TButton;
    ButtonFP: TButton;
    ButtonSerialize: TButton;
    ButtonCode: TButton;
    ButtonReloadShader: TButton;
    ButtonReloadLib: TButton;
    SpeedButtonStayOnTop: TSpeedButton;
    procedure FormCreate(Sender: TObject);
    procedure ButtonAddWaterClick(Sender: TObject);
    procedure ListBoxWatersClick(Sender: TObject);
    procedure ButtonRemoveWaterClick(Sender: TObject);
    procedure ComboBoxCurrentWaterChange(Sender: TObject);
    procedure ButtonMaterialLibraryClick(Sender: TObject);
    procedure ButtonOpenClick(Sender: TObject);
    procedure ButtonSaveClick(Sender: TObject);
    procedure EditMaterialLibraryFileNameChange(Sender: TObject);
    procedure EditNameChange(Sender: TObject);
    procedure EditReflectionAmountChange(Sender: TObject);
    procedure EditWaterAmountChange(Sender: TObject);
    procedure EditFresnelPowerChange(Sender: TObject);
    procedure EditFresnelBiasChange(Sender: TObject);
    procedure EdithdrMultiplierChange(Sender: TObject);
    procedure EditWaveFreqChange(Sender: TObject);
    procedure EditWaveAmpChange(Sender: TObject);
    procedure EditdistFactorChange(Sender: TObject);
    procedure EditBumpFactorChange(Sender: TObject);
    procedure EditTexScaleSChange(Sender: TObject);
    procedure EditTexScaleTChange(Sender: TObject);
    procedure ButtonDeepColorClick(Sender: TObject);
    procedure ButtonShallowColorClick(Sender: TObject);
    procedure EditWaveDir0_XChange(Sender: TObject);
    procedure EditWaveDir0_YChange(Sender: TObject);
    procedure EditWaveDir1_XChange(Sender: TObject);
    procedure EditWaveDir1_YChange(Sender: TObject);
    procedure EditSpeedChange(Sender: TObject);
    procedure EditMaxDepthChange(Sender: TObject);
    procedure EditMinDepthChange(Sender: TObject);
    procedure EditMaxAlphaChange(Sender: TObject);
    procedure EditMinAlphaChange(Sender: TObject);
    procedure EditLayerCountChange(Sender: TObject);
    procedure EditNormalMapLibMaterialNameChange(Sender: TObject);
    procedure EditDiffuseMapLibMaterialNameChange(Sender: TObject);
    procedure EditWidthChange(Sender: TObject);
    procedure EditHeightChange(Sender: TObject);
    procedure EditOffsetChange(Sender: TObject);
    procedure ButtonClipPlaneClick(Sender: TObject);
    procedure CheckBoxClipPlaneEnableClick(Sender: TObject);
    procedure ButtonVPClick(Sender: TObject);
    procedure ButtonFPClick(Sender: TObject);
    procedure ButtonSerializeClick(Sender: TObject);
    procedure ButtonCodeClick(Sender: TObject);
    procedure ButtonReloadShaderClick(Sender: TObject);
    procedure ButtonReloadLibClick(Sender: TObject);
    procedure SpeedButtonStayOnTopClick(Sender: TObject);
  private
    FWaterManager: TXWaterManager;
    procedure SetWaterManager(Value: TXWaterManager);
    function GetCurrentWater: TXWaterItem;
    procedure SetCurrentWater(Value: TXWaterItem);
    function GetCurrentWaterIndex: Integer;
    procedure SetCurrentWaterIndex(Value: Integer);
    procedure ResetGroupBoxWater;
    procedure ResetWaterManager;
    procedure FillGroupBoxWater;
    procedure FillWaterManager;
    procedure EnableGroupBoxWater;
    procedure EnableWaterManager;
    procedure DisableGroupBoxWater;
    procedure DisableWaterManager;
    function CurrentWaterEdit: TXWaterItem;
    procedure DoSerializeApply(Sender: TObject);
  published
    property WaterManager: TXWaterManager read FWaterManager write SetWaterManager;
    property CurrentWater: TXWaterItem read GetCurrentWater write SetCurrentWater;
    property CurrentWaterIndex: Integer read GetCurrentWaterIndex write SetCurrentWaterIndex;
  end;

var
  vFormWaters: TFormWaters;

function FormWaters: TFormWaters;
procedure ReleaseFormWaters;

implementation

procedure TFormWaters.FormCreate(Sender: TObject); {@00723D64}
begin
end;

procedure TFormWaters.ButtonAddWaterClick(Sender: TObject); {@00724938}
begin
end;

procedure TFormWaters.ListBoxWatersClick(Sender: TObject); {@00724A30}
begin
end;

procedure TFormWaters.ButtonRemoveWaterClick(Sender: TObject); {@00724A80}
begin
end;

procedure TFormWaters.ComboBoxCurrentWaterChange(Sender: TObject); {@00724AC4}
begin
end;

procedure TFormWaters.ButtonMaterialLibraryClick(Sender: TObject); {@00724AE0}
begin
end;

procedure TFormWaters.ButtonOpenClick(Sender: TObject); {@00724B14}
begin
end;

procedure TFormWaters.ButtonSaveClick(Sender: TObject); {@00724B8C}
begin
end;

procedure TFormWaters.EditMaterialLibraryFileNameChange(Sender: TObject); {@00724BF8}
begin
end;

procedure TFormWaters.EditNameChange(Sender: TObject); {@00724C5C}
begin
end;

procedure TFormWaters.EditReflectionAmountChange(Sender: TObject); {@00724CF4}
begin
end;

procedure TFormWaters.EditWaterAmountChange(Sender: TObject); {@00724D94}
begin
end;

procedure TFormWaters.EditFresnelPowerChange(Sender: TObject); {@00724E34}
begin
end;

procedure TFormWaters.EditFresnelBiasChange(Sender: TObject); {@00724ED4}
begin
end;

procedure TFormWaters.EdithdrMultiplierChange(Sender: TObject); {@00724F74}
begin
end;

procedure TFormWaters.EditWaveFreqChange(Sender: TObject); {@00725014}
begin
end;

procedure TFormWaters.EditWaveAmpChange(Sender: TObject); {@007250B4}
begin
end;

procedure TFormWaters.EditdistFactorChange(Sender: TObject); {@00725154}
begin
end;

procedure TFormWaters.EditBumpFactorChange(Sender: TObject); {@007251F4}
begin
end;

procedure TFormWaters.EditTexScaleSChange(Sender: TObject); {@00725294}
begin
end;

procedure TFormWaters.EditTexScaleTChange(Sender: TObject); {@00725334}
begin
end;

procedure TFormWaters.ButtonDeepColorClick(Sender: TObject); {@007253D4}
begin
end;

procedure TFormWaters.ButtonShallowColorClick(Sender: TObject); {@00725524}
begin
end;

procedure TFormWaters.EditWaveDir0_XChange(Sender: TObject); {@00725674}
begin
end;

procedure TFormWaters.EditWaveDir0_YChange(Sender: TObject); {@00725738}
begin
end;

procedure TFormWaters.EditWaveDir1_XChange(Sender: TObject); {@007257F4}
begin
end;

procedure TFormWaters.EditWaveDir1_YChange(Sender: TObject); {@007258B8}
begin
end;

procedure TFormWaters.EditSpeedChange(Sender: TObject); {@0072597C}
begin
end;

procedure TFormWaters.EditMaxDepthChange(Sender: TObject); {@00725A1C}
begin
end;

procedure TFormWaters.EditMinDepthChange(Sender: TObject); {@00725ABC}
begin
end;

procedure TFormWaters.EditMaxAlphaChange(Sender: TObject); {@00725B54}
begin
end;

procedure TFormWaters.EditMinAlphaChange(Sender: TObject); {@00725BF4}
begin
end;

procedure TFormWaters.EditLayerCountChange(Sender: TObject); {@00725C8C}
begin
end;

procedure TFormWaters.EditNormalMapLibMaterialNameChange(Sender: TObject); {@00725D24}
begin
end;

procedure TFormWaters.EditDiffuseMapLibMaterialNameChange(Sender: TObject); {@00725DB4}
begin
end;

procedure TFormWaters.EditWidthChange(Sender: TObject); {@00725E44}
begin
end;

procedure TFormWaters.EditHeightChange(Sender: TObject); {@00725EE4}
begin
end;

procedure TFormWaters.EditOffsetChange(Sender: TObject); {@00725F84}
begin
end;

procedure TFormWaters.ButtonClipPlaneClick(Sender: TObject); {@00726024}
begin
end;

procedure TFormWaters.CheckBoxClipPlaneEnableClick(Sender: TObject); {@00726054}
begin
end;

procedure TFormWaters.ButtonVPClick(Sender: TObject); {@00726090}
begin
end;

procedure TFormWaters.ButtonFPClick(Sender: TObject); {@00726100}
begin
end;

procedure TFormWaters.ButtonSerializeClick(Sender: TObject); {@0072628C}
begin
end;

procedure TFormWaters.ButtonCodeClick(Sender: TObject); {@00726328}
begin
end;

procedure TFormWaters.ButtonReloadShaderClick(Sender: TObject); {@007264C0}
begin
end;

procedure TFormWaters.ButtonReloadLibClick(Sender: TObject); {@007264F4}
begin
end;

procedure TFormWaters.SpeedButtonStayOnTopClick(Sender: TObject); {@00726588}
begin
end;

procedure TFormWaters.SetWaterManager(Value: TXWaterManager); {@00723D90}
begin
end;

function TFormWaters.GetCurrentWater: TXWaterItem; {@00723DD0}
begin
end;

procedure TFormWaters.SetCurrentWater(Value: TXWaterItem); {@00723DE8}
begin
end;

function TFormWaters.GetCurrentWaterIndex: Integer; {@00723E10}
begin
end;

procedure TFormWaters.SetCurrentWaterIndex(Value: Integer); {@00723E28}
begin
end;

procedure TFormWaters.ResetGroupBoxWater; {@00723E80}
begin
end;

procedure TFormWaters.ResetWaterManager; {@007240C8}
begin
end;

procedure TFormWaters.FillGroupBoxWater; {@007240FC}
begin
end;

procedure TFormWaters.FillWaterManager; {@00724760}
begin
end;

procedure TFormWaters.EnableGroupBoxWater; {@00724808}
begin
end;

procedure TFormWaters.EnableWaterManager; {@00724818}
begin
end;

procedure TFormWaters.DisableGroupBoxWater; {@00724888}
begin
end;

procedure TFormWaters.DisableWaterManager; {@00724898}
begin
end;

function TFormWaters.CurrentWaterEdit: TXWaterItem; {@00724908}
begin
end;

procedure TFormWaters.DoSerializeApply(Sender: TObject); {@00726170}
begin
end;

function FormWaters: TFormWaters; {@00723D24}
begin
end;

procedure ReleaseFormWaters; {@00723D48}
begin
end;

end.
