unit frmPattern;

{ Interface of the recovered unit with empty bodies, made by tools/editor_decl.py. }

{$WARNINGS OFF}{$HINTS OFF}

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, StdCtrls, ComCtrls, XPattern;

type
  TPatternForm = class(TForm)
    CheckBoxGameObjectsStand: TCheckBox;
    CheckBoxTilesStand: TCheckBox;
    CheckBoxHeightFieldStand: TCheckBox;
    CheckBoxHeightFieldReplace: TCheckBox;
    CheckBoxPatternMaskStand: TCheckBox;
    CheckBoxHeightFieldSmooth: TCheckBox;
    TrackBarHeightFieldSmoothRadius: TTrackBar;
    TrackBarHeightFieldSmoothFactor: TTrackBar;
    LabelSmoothRadius: TLabel;
    LabelSmoothFacktor: TLabel;
    LabelHeightFieldMin: TLabel;
    LabelHeightFieldMax: TLabel;
    LabelHeightFieldOffset: TLabel;
    LabelHeightFieldMaxValue: TLabel;
    LabelHeightFieldMinValue: TLabel;
    EditHeightFieldOffset: TEdit;
    CheckBoxPatternMaskReverceStand: TCheckBox;
    CheckBoxHeightFieldUseRndScale: TCheckBox;
    LabelHeightFieldMinScale: TLabel;
    EditHeightFieldMinScale: TEdit;
    LabelHeightFieldMaxScale: TLabel;
    EditHeightFieldMaxScale: TEdit;
    LabelHeightFieldScale: TLabel;
    EditHeightFieldScale: TEdit;
    CheckBoxCollisionStand: TCheckBox;
    ComboBoxNativeSeason: TComboBox;
    LabelNativeSeason: TLabel;
    CheckBoxSummer: TCheckBox;
    CheckBoxAutumn: TCheckBox;
    CheckBoxWinter: TCheckBox;
    CheckBoxSpring: TCheckBox;
    CheckBoxHeightFieldReplaceForWater: TCheckBox;
    CheckBoxChangeSeason: TCheckBox;
    LabelTerrainScale: TLabel;
    EditTerrainScale: TEdit;
    LabelObjectsScale: TLabel;
    EditObjectsScale: TEdit;
    LabelRotationAngle: TLabel;
    EditRotationAngle: TEdit;
    LabelOffsetX: TLabel;
    LabelOffsetZ: TLabel;
    EditOffsetX: TEdit;
    EditOffsetZ: TEdit;
    CheckBoxObjectsOffset: TCheckBox;
    CheckBoxIgnoreMatrix: TCheckBox;
    EditHeightFieldSmoothOffset: TEdit;
    LabelHeightFieldSmoothOffset: TLabel;
    CheckBoxDecalsStand: TCheckBox;
    CheckBoxObjectsHeightOffset: TCheckBox;
    CheckBoxObjectsAutoOffset: TCheckBox;
    procedure CheckBoxGameObjectsStandClick(Sender: TObject);
    procedure CheckBoxDecalsStandClick(Sender: TObject);
    procedure CheckBoxTilesStandClick(Sender: TObject);
    procedure CheckBoxHeightFieldStandClick(Sender: TObject);
    procedure CheckBoxHeightFieldReplaceClick(Sender: TObject);
    procedure CheckBoxPatternMaskStandClick(Sender: TObject);
    procedure TrackBarHeightFieldSmoothRadiusChange(Sender: TObject);
    procedure TrackBarHeightFieldSmoothFactorChange(Sender: TObject);
    procedure CheckBoxHeightFieldSmoothClick(Sender: TObject);
    procedure EditHeightFieldOffsetChange(Sender: TObject);
    procedure CheckBoxPatternMaskReverceStandClick(Sender: TObject);
    procedure CheckBoxHeightFieldUseRndScaleClick(Sender: TObject);
    procedure EditHeightFieldMaxScaleChange(Sender: TObject);
    procedure EditHeightFieldMinScaleChange(Sender: TObject);
    procedure EditHeightFieldScaleChange(Sender: TObject);
    procedure CheckBoxCollisionStandClick(Sender: TObject);
    procedure ComboBoxNativeSeasonChange(Sender: TObject);
    procedure CheckBoxSummerClick(Sender: TObject);
    procedure CheckBoxAutumnClick(Sender: TObject);
    procedure CheckBoxWinterClick(Sender: TObject);
    procedure CheckBoxSpringClick(Sender: TObject);
    procedure CheckBoxHeightFieldReplaceForWaterClick(Sender: TObject);
    procedure CheckBoxChangeSeasonClick(Sender: TObject);
    procedure EditTerrainScaleChange(Sender: TObject);
    procedure EditObjectsScaleChange(Sender: TObject);
    procedure EditRotationAngleChange(Sender: TObject);
    procedure EditOffsetXChange(Sender: TObject);
    procedure EditOffsetZChange(Sender: TObject);
    procedure CheckBoxObjectsOffsetClick(Sender: TObject);
    procedure CheckBoxIgnoreMatrixClick(Sender: TObject);
    procedure EditHeightFieldSmoothOffsetChange(Sender: TObject);
    procedure CheckBoxObjectsHeightOffsetClick(Sender: TObject);
    procedure CheckBoxObjectsAutoOffsetClick(Sender: TObject);
  private
    FPattern: TXPattern;
    procedure SetPattern(Value: TXPattern);
    procedure UpdateData;
  public
    property Pattern: TXPattern read FPattern write SetPattern;
  end;

var
  vPatternForm: TPatternForm;

function PatternForm: TPatternForm;
procedure ReleasePatternForm;

implementation

procedure TPatternForm.CheckBoxGameObjectsStandClick(Sender: TObject); {@0070149C}
begin
end;

procedure TPatternForm.CheckBoxDecalsStandClick(Sender: TObject); {@007014C4}
begin
end;

procedure TPatternForm.CheckBoxTilesStandClick(Sender: TObject); {@007014EC}
begin
end;

procedure TPatternForm.CheckBoxHeightFieldStandClick(Sender: TObject); {@00701514}
begin
end;

procedure TPatternForm.CheckBoxHeightFieldReplaceClick(Sender: TObject); {@0070153C}
begin
end;

procedure TPatternForm.CheckBoxPatternMaskStandClick(Sender: TObject); {@00701564}
begin
end;

procedure TPatternForm.TrackBarHeightFieldSmoothRadiusChange(Sender: TObject); {@0070158C}
begin
end;

procedure TPatternForm.TrackBarHeightFieldSmoothFactorChange(Sender: TObject); {@007015A8}
begin
end;

procedure TPatternForm.CheckBoxHeightFieldSmoothClick(Sender: TObject); {@007015C4}
begin
end;

procedure TPatternForm.EditHeightFieldOffsetChange(Sender: TObject); {@007015EC}
begin
end;

procedure TPatternForm.CheckBoxPatternMaskReverceStandClick(Sender: TObject); {@00701654}
begin
end;

procedure TPatternForm.CheckBoxHeightFieldUseRndScaleClick(Sender: TObject); {@0070167C}
begin
end;

procedure TPatternForm.EditHeightFieldMaxScaleChange(Sender: TObject); {@007016A4}
begin
end;

procedure TPatternForm.EditHeightFieldMinScaleChange(Sender: TObject); {@00701710}
begin
end;

procedure TPatternForm.EditHeightFieldScaleChange(Sender: TObject); {@0070177C}
begin
end;

procedure TPatternForm.CheckBoxCollisionStandClick(Sender: TObject); {@007017E8}
begin
end;

procedure TPatternForm.ComboBoxNativeSeasonChange(Sender: TObject); {@00701810}
begin
end;

procedure TPatternForm.CheckBoxSummerClick(Sender: TObject); {@00701878}
begin
end;

procedure TPatternForm.CheckBoxAutumnClick(Sender: TObject); {@007018A0}
begin
end;

procedure TPatternForm.CheckBoxWinterClick(Sender: TObject); {@007018C8}
begin
end;

procedure TPatternForm.CheckBoxSpringClick(Sender: TObject); {@007018F0}
begin
end;

procedure TPatternForm.CheckBoxHeightFieldReplaceForWaterClick(Sender: TObject); {@00701918}
begin
end;

procedure TPatternForm.CheckBoxChangeSeasonClick(Sender: TObject); {@00701940}
begin
end;

procedure TPatternForm.EditTerrainScaleChange(Sender: TObject); {@00701968}
begin
end;

procedure TPatternForm.EditObjectsScaleChange(Sender: TObject); {@007019D4}
begin
end;

procedure TPatternForm.EditRotationAngleChange(Sender: TObject); {@00701A40}
begin
end;

procedure TPatternForm.EditOffsetXChange(Sender: TObject); {@00701AA8}
begin
end;

procedure TPatternForm.EditOffsetZChange(Sender: TObject); {@00701B10}
begin
end;

procedure TPatternForm.CheckBoxObjectsOffsetClick(Sender: TObject); {@00701B78}
begin
end;

procedure TPatternForm.CheckBoxIgnoreMatrixClick(Sender: TObject); {@00701BA0}
begin
end;

procedure TPatternForm.EditHeightFieldSmoothOffsetChange(Sender: TObject); {@00701BC8}
begin
end;

procedure TPatternForm.CheckBoxObjectsHeightOffsetClick(Sender: TObject); {@00701C2C}
begin
end;

procedure TPatternForm.CheckBoxObjectsAutoOffsetClick(Sender: TObject); {@00701C54}
begin
end;

procedure TPatternForm.SetPattern(Value: TXPattern); {@0070101C}
begin
end;

procedure TPatternForm.UpdateData; {@00701028}
begin
end;

function PatternForm: TPatternForm; {@00700FDC}
begin
end;

procedure ReleasePatternForm; {@00701000}
begin
end;

end.
