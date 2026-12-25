unit frmCloudsCollection;

{ Interface of the recovered unit with empty bodies, made by tools/editor_decl.py. }

{$WARNINGS OFF}{$HINTS OFF}

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, StdCtrls, ExtCtrls, ComCtrls,
  OSWWin32Viewer, OSWScene, OSWObjects, XClouds, XMaterialLibraryInterface;

type
  TCloudsCollectionForm = class(TForm)
    PanelCloudView: TPanel;
    ComboBoxMaterials: TComboBox;
    LabelMaterials: TLabel;
    ListBoxClouds: TListBox;
    ButtonAddCloud: TButton;
    ButtonRemoveCloud: TButton;
    EditName: TEdit;
    LabelName: TLabel;
    LabelAlphaDistance: TLabel;
    EditAlphaDistance: TEdit;
    UpDownAlphaDistance: TUpDown;
    UpDownPriority: TUpDown;
    EditPriority: TEdit;
    LabelPriority: TLabel;
    LabelBillBoardFactor: TLabel;
    EditBillBoardFactor: TEdit;
    UpDownBillBoardFactor: TUpDown;
    LabelMaxWeather: TLabel;
    LabelMinWeather: TLabel;
    LabelMaxUpHeight: TLabel;
    LabelMinUpHeight: TLabel;
    EditMaxWeather: TEdit;
    EditMinWeather: TEdit;
    EditMaxUpHeight: TEdit;
    EditMinUpHeight: TEdit;
    UpDownMaxWeather: TUpDown;
    UpDownMinWeather: TUpDown;
    UpDownMaxUpHeight: TUpDown;
    UpDownMinUpHeight: TUpDown;
    GroupBox3: TGroupBox;
    LabelMaxHeight: TLabel;
    LabelMinHeight: TLabel;
    LabelMaxWidth: TLabel;
    LabelMinWidth: TLabel;
    EditMaxHeight: TEdit;
    EditMinHeight: TEdit;
    EditMaxWidth: TEdit;
    EditMinWidth: TEdit;
    UpDownMaxHeight: TUpDown;
    UpDownMinHeight: TUpDown;
    UpDownMaxWidth: TUpDown;
    UpDownMinWidth: TUpDown;
    ComboBoxSeason: TComboBox;
    ButtonOpen: TButton;
    ButtonSave: TButton;
    ButtonSaveAs: TButton;
    SaveDialog1: TSaveDialog;
    OpenDialog1: TOpenDialog;
    procedure ListBoxCloudsClick(Sender: TObject);
    procedure ButtonAddCloudClick(Sender: TObject);
    procedure ButtonRemoveCloudClick(Sender: TObject);
    procedure EditNameChange(Sender: TObject);
    procedure ComboBoxMaterialsChange(Sender: TObject);
    procedure ComboBoxSeasonChange(Sender: TObject);
    procedure EditAlphaDistanceChange(Sender: TObject);
    procedure EditPriorityChange(Sender: TObject);
    procedure EditBillBoardFactorChange(Sender: TObject);
    procedure EditMaxWeatherChange(Sender: TObject);
    procedure EditMinWeatherChange(Sender: TObject);
    procedure EditMaxUpHeightChange(Sender: TObject);
    procedure EditMinUpHeightChange(Sender: TObject);
    procedure EditMaxHeightChange(Sender: TObject);
    procedure EditMinHeightChange(Sender: TObject);
    procedure EditMaxWidthChange(Sender: TObject);
    procedure EditMinWidthChange(Sender: TObject);
    procedure ButtonOpenClick(Sender: TObject);
    procedure ButtonSaveClick(Sender: TObject);
    procedure ButtonSaveAsClick(Sender: TObject);
    procedure PanelCloudViewResize(Sender: TObject);
    procedure FormCreate(Sender: TObject);
  private
    FSceneViewer: TOSWSceneViewer;
    FScene: TOSWScene;
    FCamera: TOSWCamera;
    FPlane: TOSWPlane;
    FMouseX: Integer;
    FMouseY: Integer;
    FCloudsCollection: TXCloudsCollection;
    FMaterialLibraryInterface: TXMaterialLibraryInterface;
    FCloudsBlock: TXCloudsBlock;
    procedure OSWInitScene(Sender: TObject);
    procedure OSWSceneViewerMouseMove(Sender: TObject; Shift: TShiftState; X, Y: Integer);
    procedure SetCloudsCollection(Value: TXCloudsCollection);
    procedure SetMaterialLibraryInterface(Value: TXMaterialLibraryInterface);
    procedure SetCloudsBlock(Value: TXCloudsBlock);
    procedure UpdateData;
    procedure UpdateComponents;
  public
    property CloudsCollection: TXCloudsCollection read FCloudsCollection write SetCloudsCollection;
    property MaterialLibraryInterface: TXMaterialLibraryInterface read FMaterialLibraryInterface write SetMaterialLibraryInterface;
    property CloudsBlock: TXCloudsBlock read FCloudsBlock write SetCloudsBlock;
  end;

var
  vCloudsCollectionForm: TCloudsCollectionForm;

function CloudsCollectionForm: TCloudsCollectionForm;
procedure ReleaseCloudsCollectionForm;

implementation

procedure TCloudsCollectionForm.ListBoxCloudsClick(Sender: TObject); {@006E9C18}
begin
end;

procedure TCloudsCollectionForm.ButtonAddCloudClick(Sender: TObject); {@006E9C20}
begin
end;

procedure TCloudsCollectionForm.ButtonRemoveCloudClick(Sender: TObject); {@006E9C4C}
begin
end;

procedure TCloudsCollectionForm.EditNameChange(Sender: TObject); {@006E9C98}
begin
end;

procedure TCloudsCollectionForm.ComboBoxMaterialsChange(Sender: TObject); {@006E9D5C}
begin
end;

procedure TCloudsCollectionForm.ComboBoxSeasonChange(Sender: TObject); {@006E9EC4}
begin
end;

procedure TCloudsCollectionForm.EditAlphaDistanceChange(Sender: TObject); {@006E9F24}
begin
end;

procedure TCloudsCollectionForm.EditPriorityChange(Sender: TObject); {@006E9F80}
begin
end;

procedure TCloudsCollectionForm.EditBillBoardFactorChange(Sender: TObject); {@006E9FDC}
begin
end;

procedure TCloudsCollectionForm.EditMaxWeatherChange(Sender: TObject); {@006EA038}
begin
end;

procedure TCloudsCollectionForm.EditMinWeatherChange(Sender: TObject); {@006EA098}
begin
end;

procedure TCloudsCollectionForm.EditMaxUpHeightChange(Sender: TObject); {@006EA0F8}
begin
end;

procedure TCloudsCollectionForm.EditMinUpHeightChange(Sender: TObject); {@006EA154}
begin
end;

procedure TCloudsCollectionForm.EditMaxHeightChange(Sender: TObject); {@006EA1B0}
begin
end;

procedure TCloudsCollectionForm.EditMinHeightChange(Sender: TObject); {@006EA20C}
begin
end;

procedure TCloudsCollectionForm.EditMaxWidthChange(Sender: TObject); {@006EA268}
begin
end;

procedure TCloudsCollectionForm.EditMinWidthChange(Sender: TObject); {@006EA2C4}
begin
end;

procedure TCloudsCollectionForm.ButtonOpenClick(Sender: TObject); {@006EA320}
begin
end;

procedure TCloudsCollectionForm.ButtonSaveClick(Sender: TObject); {@006EA394}
begin
end;

procedure TCloudsCollectionForm.ButtonSaveAsClick(Sender: TObject); {@006EA3AC}
begin
end;

procedure TCloudsCollectionForm.PanelCloudViewResize(Sender: TObject); {@006E9890}
begin
end;

procedure TCloudsCollectionForm.FormCreate(Sender: TObject); {@006EA418}
begin
end;

procedure TCloudsCollectionForm.OSWInitScene(Sender: TObject); {@006E964C}
begin
end;

procedure TCloudsCollectionForm.OSWSceneViewerMouseMove(Sender: TObject; Shift: TShiftState; X, Y: Integer); {@006E9824}
begin
end;

procedure TCloudsCollectionForm.SetCloudsCollection(Value: TXCloudsCollection); {@006E9900}
begin
end;

procedure TCloudsCollectionForm.SetMaterialLibraryInterface(Value: TXMaterialLibraryInterface); {@006E990C}
begin
end;

procedure TCloudsCollectionForm.SetCloudsBlock(Value: TXCloudsBlock); {@006E9934}
begin
end;

procedure TCloudsCollectionForm.UpdateData; {@006E993C}
begin
end;

procedure TCloudsCollectionForm.UpdateComponents; {@006E99F4}
begin
end;

function CloudsCollectionForm: TCloudsCollectionForm; {@006E98C0}
begin
end;

procedure ReleaseCloudsCollectionForm; {@006E98E4}
begin
end;

end.
