unit frmMaterialLibrary;

{ Interface of the recovered unit with empty bodies, made by tools/editor_decl.py. }

{$WARNINGS OFF}{$HINTS OFF}

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, StdCtrls, Menus, Buttons, OSWTexture,
  XMaterialLibraryInterface;

type
  TFormMaterialLibrary = class(TForm)
    MainMenuFrmMaterialLibrary: TMainMenu;
    OpenDialogFrmMaterialLibrary: TOpenDialog;
    SaveDialogFrmMaterialLibrary: TSaveDialog;
    ButtonFrmMaterialLibraryAdd: TButton;
    ButtonFrmMaterialLibraryRemove: TButton;
    ButtonFrmMaterialLibraryEdit: TButton;
    ListBoxFrmMaterialLibraryMaterials: TListBox;
    FrmMaterialLibraryFile: TMenuItem;
    FrmMaterialLibrarySearch: TMenuItem;
    FrmMaterialLibrarySearchByMaterialName: TMenuItem;
    FrmMaterialLibraryFileOpen: TMenuItem;
    FrmMaterialLibraryFileSaveAs: TMenuItem;
    LabelFrmMaterialLibraryMaterialName: TLabel;
    EditFrmMaterialLibraryMaterialName: TEdit;
    LabelFrmMaterialLibraryMaterialShader: TLabel;
    LabelFrmMaterialLibraryMaterialTextureOffset: TLabel;
    LabelFrmMaterialLibraryMaterialTextureScale: TLabel;
    LabelFrmMaterialLibrarySecondaryTexture: TLabel;
    EditFrmMaterialLibraryMaterialShader: TEdit;
    ComboBoxFrmMaterialLibraryMaterialSecondaryTexture: TComboBox;
    EditFrmMaterialLibraryMaterialTextureOffset: TEdit;
    EditFrmMaterialLibraryMaterialScale: TEdit;
    SpeedButtonFrmMaterialLibraryTextureScale: TSpeedButton;
    SpeedButtonFrmMaterialLibraryTextureOffset: TSpeedButton;
    FrmMaterialLibraryFileSave: TMenuItem;
    ButtonReload: TButton;
    ComboBoxAssign: TComboBox;
    ButtonAssign: TButton;
    ButtonTextureLibrary: TButton;
    LabelTextureCalcWidth: TLabel;
    LabelTextureCalcHeight: TLabel;
    LabelTextureCalcX: TLabel;
    LabelTextureCalcY: TLabel;
    LabelTextureCalcW: TLabel;
    LabelTextureCalcH: TLabel;
    EditTextureCalcWidth: TEdit;
    EditTextureCalcHeight: TEdit;
    EditTextureCalcX: TEdit;
    EditTextureCalcY: TEdit;
    EditTextureCalcW: TEdit;
    EditTextureCalcH: TEdit;
    LabelMaterialTextureLibName: TLabel;
    EditMaterialLibTexture: TEdit;
    ButtonTextureCalc: TButton;
    ButtonFindOnMapIncChildren: TButton;
    ButtonFindOnMap: TButton;
    procedure FrmMaterialLibraryFileOpenClick(Sender: TObject);
    procedure ListBoxFrmMaterialLibraryMaterialsClick(Sender: TObject);
    procedure FrmMaterialLibraryFileSaveAsClick(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure EditFrmMaterialLibraryMaterialNameChange(Sender: TObject);
    procedure EditFrmMaterialLibraryMaterialShaderChange(Sender: TObject);
    procedure SpeedButtonFrmMaterialLibraryTextureOffsetClick(Sender: TObject);
    procedure EditFrmMaterialLibraryMaterialTextureOffsetChange(Sender: TObject);
    procedure EditFrmMaterialLibraryMaterialScaleChange(Sender: TObject);
    procedure SpeedButtonFrmMaterialLibraryTextureScaleClick(Sender: TObject);
    procedure ComboBoxFrmMaterialLibraryMaterialSecondaryTextureChange(Sender: TObject);
    procedure FrmMaterialLibraryFileSaveClick(Sender: TObject);
    procedure FrmMaterialLibrarySearchByMaterialNameClick(Sender: TObject);
    procedure ButtonFrmMaterialLibraryAddClick(Sender: TObject);
    procedure ButtonFrmMaterialLibraryRemoveClick(Sender: TObject);
    procedure ButtonFrmMaterialLibraryEditClick(Sender: TObject);
    procedure ButtonReloadClick(Sender: TObject);
    procedure ButtonAssignClick(Sender: TObject);
    procedure ButtonTextureLibraryClick(Sender: TObject);
    procedure EditTextureCalcWidthChange(Sender: TObject);
    procedure EditTextureCalcXChange(Sender: TObject);
    procedure EditTextureCalcYChange(Sender: TObject);
    procedure EditTextureCalcWChange(Sender: TObject);
    procedure EditTextureCalcHChange(Sender: TObject);
    procedure EditTextureCalcWidthKeyPress(Sender: TObject; var Key: Char);
    procedure EditMaterialLibTextureChange(Sender: TObject);
    procedure ButtonTextureCalcClick(Sender: TObject);
    procedure ButtonFindOnMapIncChildrenClick(Sender: TObject);
    procedure ButtonFindOnMapClick(Sender: TObject);
  private
    FClassMaterialLibrary: TXMaterialLibraryInterface;
    FFileName: string;
    FChanged: Boolean;
    FFindIndex: Integer;
    procedure SetClassMaterialLibrary(Value: TXMaterialLibraryInterface);
  public
    procedure RefreshMaterialList;
    procedure MaterialDisable;
    procedure MaterialEnable;
    procedure SecondaryTextureItems;
    procedure SaveAs;
    procedure Save;
    procedure SelectByName(AName: string);
  published
    property ClassMaterialLibrary: TXMaterialLibraryInterface read FClassMaterialLibrary write SetClassMaterialLibrary;
    property Filename: string read FFileName write FFileName;
  end;

function FormMaterialLibrary: TFormMaterialLibrary;
procedure ReleaseFormMaterialLibrary;

implementation

procedure TFormMaterialLibrary.FrmMaterialLibraryFileOpenClick(Sender: TObject); {@0061EF10}
begin
end;

procedure TFormMaterialLibrary.ListBoxFrmMaterialLibraryMaterialsClick(Sender: TObject); {@0061F044}
begin
end;

procedure TFormMaterialLibrary.FrmMaterialLibraryFileSaveAsClick(Sender: TObject); {@0061F0C0}
begin
end;

procedure TFormMaterialLibrary.FormCloseQuery(Sender: TObject; var CanClose: Boolean); {@0061F0D0}
begin
end;

procedure TFormMaterialLibrary.EditFrmMaterialLibraryMaterialNameChange(Sender: TObject); {@0061F140}
begin
end;

procedure TFormMaterialLibrary.EditFrmMaterialLibraryMaterialShaderChange(Sender: TObject); {@0061F274}
begin
end;

procedure TFormMaterialLibrary.SpeedButtonFrmMaterialLibraryTextureOffsetClick(Sender: TObject); {@0061F27C}
begin
end;

procedure TFormMaterialLibrary.EditFrmMaterialLibraryMaterialTextureOffsetChange(Sender: TObject); {@0061F3C4}
begin
end;

procedure TFormMaterialLibrary.EditFrmMaterialLibraryMaterialScaleChange(Sender: TObject); {@0061F3CC}
begin
end;

procedure TFormMaterialLibrary.SpeedButtonFrmMaterialLibraryTextureScaleClick(Sender: TObject); {@0061F3D4}
begin
end;

procedure TFormMaterialLibrary.ComboBoxFrmMaterialLibraryMaterialSecondaryTextureChange(Sender: TObject); {@0061F5D4}
begin
end;

procedure TFormMaterialLibrary.FrmMaterialLibraryFileSaveClick(Sender: TObject); {@0061F69C}
begin
end;

procedure TFormMaterialLibrary.FrmMaterialLibrarySearchByMaterialNameClick(Sender: TObject); {@0061F6CC}
begin
end;

procedure TFormMaterialLibrary.ButtonFrmMaterialLibraryAddClick(Sender: TObject); {@0061F86C}
begin
end;

procedure TFormMaterialLibrary.ButtonFrmMaterialLibraryRemoveClick(Sender: TObject); {@0061F978}
begin
end;

procedure TFormMaterialLibrary.ButtonFrmMaterialLibraryEditClick(Sender: TObject); {@0061FA00}
begin
end;

procedure TFormMaterialLibrary.ButtonReloadClick(Sender: TObject); {@0061FB30}
begin
end;

procedure TFormMaterialLibrary.ButtonAssignClick(Sender: TObject); {@0061FB44}
begin
end;

procedure TFormMaterialLibrary.ButtonTextureLibraryClick(Sender: TObject); {@0061FCCC}
begin
end;

procedure TFormMaterialLibrary.EditTextureCalcWidthChange(Sender: TObject); {@0061FCF0}
begin
end;

procedure TFormMaterialLibrary.EditTextureCalcXChange(Sender: TObject); {@0061FED0}
begin
end;

procedure TFormMaterialLibrary.EditTextureCalcYChange(Sender: TObject); {@0061FFE8}
begin
end;

procedure TFormMaterialLibrary.EditTextureCalcWChange(Sender: TObject); {@00620100}
begin
end;

procedure TFormMaterialLibrary.EditTextureCalcHChange(Sender: TObject); {@00620218}
begin
end;

procedure TFormMaterialLibrary.EditTextureCalcWidthKeyPress(Sender: TObject; var Key: Char); {@00620330}
begin
end;

procedure TFormMaterialLibrary.EditMaterialLibTextureChange(Sender: TObject); {@0061F1F8}
begin
end;

procedure TFormMaterialLibrary.ButtonTextureCalcClick(Sender: TObject); {@0062034C}
begin
end;

procedure TFormMaterialLibrary.ButtonFindOnMapIncChildrenClick(Sender: TObject); {@00620754}
begin
end;

procedure TFormMaterialLibrary.ButtonFindOnMapClick(Sender: TObject); {@00620928}
begin
end;

procedure TFormMaterialLibrary.SetClassMaterialLibrary(Value: TXMaterialLibraryInterface); {@0061EE14}
begin
end;

procedure TFormMaterialLibrary.RefreshMaterialList; {@0061E4A0}
begin
end;

procedure TFormMaterialLibrary.MaterialDisable; {@0061E4FC}
begin
end;

procedure TFormMaterialLibrary.MaterialEnable; {@0061E7B8}
begin
end;

procedure TFormMaterialLibrary.SecondaryTextureItems; {@0061EC28}
begin
end;

procedure TFormMaterialLibrary.SaveAs; {@0061ED8C}
begin
end;

procedure TFormMaterialLibrary.Save; {@0061EE00}
begin
end;

procedure TFormMaterialLibrary.SelectByName(AName: string); {@0061FA78}
begin
end;

function FormMaterialLibrary: TFormMaterialLibrary; {@0061E460}
begin
end;

procedure ReleaseFormMaterialLibrary; {@0061E484}
begin
end;

end.
