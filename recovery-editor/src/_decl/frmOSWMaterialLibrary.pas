unit frmOSWMaterialLibrary;

{ Interface of the recovered unit with empty bodies, made by tools/editor_decl.py. }

{$WARNINGS OFF}{$HINTS OFF}

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, StdCtrls, Buttons, Menus,
  OSWTexture;

type
  TFormOSWMaterialLibrary = class(TForm)
    MainMenuFrmOSWMaterialLibrary: TMainMenu;
    OpenDialogFrmOSWMaterialLibrary: TOpenDialog;
    SaveDialogFrmOSWMaterialLibrary: TSaveDialog;
    ButtonFrmOSWMaterialLibraryAdd: TButton;
    ButtonFrmOSWMaterialLibraryRemove: TButton;
    ButtonFrmOSWMaterialLibraryEdit: TButton;
    ListBoxFrmOSWMaterialLibraryMaterials: TListBox;
    FrmOSWMaterialLibraryFile: TMenuItem;
    FrmOSWMaterialLibrarySearch: TMenuItem;
    FrmOSWMaterialLibrarySearchByMaterialName: TMenuItem;
    FrmOSWMaterialLibraryFileOpen: TMenuItem;
    FrmOSWMaterialLibraryFileSaveAs: TMenuItem;
    LabelFrmOSWMaterialLibraryMaterialName: TLabel;
    EditFrmOSWMaterialLibraryMaterialName: TEdit;
    LabelFrmOSWMaterialLibraryMaterialShader: TLabel;
    LabelFrmOSWMaterialLibraryMaterialTextureOffset: TLabel;
    LabelFrmOSWMaterialLibraryMaterialTextureScale: TLabel;
    LabelFrmOSWMaterialLibrarySecondaryTexture: TLabel;
    EditFrmOSWMaterialLibraryMaterialShader: TEdit;
    ComboBoxFrmOSWMaterialLibraryMaterialSecondaryTexture: TComboBox;
    EditFrmOSWMaterialLibraryMaterialTextureOffset: TEdit;
    EditFrmOSWMaterialLibraryMaterialScale: TEdit;
    LabelFrmOSWMaterialLibraryMaterials: TLabel;
    SpeedButtonFrmOSWMaterialLibraryTextureScale: TSpeedButton;
    SpeedButtonFrmOSWMaterialLibraryTextureOffset: TSpeedButton;
    FrmOSWMaterialLibraryFileSave: TMenuItem;
    ButtonReload: TButton;
    ButtonAssign: TButton;
    ComboBoxAssign: TComboBox;
    ButtonReloadLib: TButton;
    procedure FrmOSWMaterialLibraryFileOpenClick(Sender: TObject);
    procedure ListBoxFrmOSWMaterialLibraryMaterialsClick(Sender: TObject);
    procedure FrmOSWMaterialLibraryFileSaveAsClick(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure EditFrmOSWMaterialLibraryMaterialNameChange(Sender: TObject);
    procedure EditFrmOSWMaterialLibraryMaterialShaderChange(Sender: TObject);
    procedure SpeedButtonFrmOSWMaterialLibraryTextureOffsetClick(Sender: TObject);
    procedure EditFrmOSWMaterialLibraryMaterialTextureOffsetChange(Sender: TObject);
    procedure EditFrmOSWMaterialLibraryMaterialScaleChange(Sender: TObject);
    procedure SpeedButtonFrmOSWMaterialLibraryTextureScaleClick(Sender: TObject);
    procedure ComboBoxFrmOSWMaterialLibraryMaterialSecondaryTextureChange(Sender: TObject);
    procedure FrmOSWMaterialLibraryFileSaveClick(Sender: TObject);
    procedure FrmOSWMaterialLibrarySearchByMaterialNameClick(Sender: TObject);
    procedure ButtonFrmOSWMaterialLibraryAddClick(Sender: TObject);
    procedure ButtonFrmOSWMaterialLibraryRemoveClick(Sender: TObject);
    procedure ButtonFrmOSWMaterialLibraryEditClick(Sender: TObject);
    procedure ButtonReloadClick(Sender: TObject);
    procedure ButtonReloadLibClick(Sender: TObject);
    procedure ButtonAssignClick(Sender: TObject);
  private
    FClassMaterialLibrary: TOSWMaterialLibrary;
    FFilename: string;
    FModified: Boolean;
    procedure SetClassMaterialLibrary(Value: TOSWMaterialLibrary);
    procedure RefreshMaterialList;
    procedure MaterialDisable;
    procedure MaterialEnable;
    procedure SecondaryTextureItems;
    procedure SaveAs;
    procedure Save;
  published
    property ClassMaterialLibrary: TOSWMaterialLibrary read FClassMaterialLibrary write SetClassMaterialLibrary;
    property Filename: string read FFilename write FFilename;
  end;

var
  vFormOSWMaterialLibrary: TFormOSWMaterialLibrary;

function FormOSWMaterialLibrary: TFormOSWMaterialLibrary;
procedure ReleaseFormOSWMaterialLibrary;

implementation

procedure TFormOSWMaterialLibrary.FrmOSWMaterialLibraryFileOpenClick(Sender: TObject); {@006645C8}
begin
end;

procedure TFormOSWMaterialLibrary.ListBoxFrmOSWMaterialLibraryMaterialsClick(Sender: TObject); {@006646FC}
begin
end;

procedure TFormOSWMaterialLibrary.FrmOSWMaterialLibraryFileSaveAsClick(Sender: TObject); {@00664778}
begin
end;

procedure TFormOSWMaterialLibrary.FormCloseQuery(Sender: TObject; var CanClose: Boolean); {@00664788}
begin
end;

procedure TFormOSWMaterialLibrary.EditFrmOSWMaterialLibraryMaterialNameChange(Sender: TObject); {@006647F8}
begin
end;

procedure TFormOSWMaterialLibrary.EditFrmOSWMaterialLibraryMaterialShaderChange(Sender: TObject); {@006648B4}
begin
end;

procedure TFormOSWMaterialLibrary.SpeedButtonFrmOSWMaterialLibraryTextureOffsetClick(Sender: TObject); {@006648BC}
begin
end;

procedure TFormOSWMaterialLibrary.EditFrmOSWMaterialLibraryMaterialTextureOffsetChange(Sender: TObject); {@00664A68}
begin
end;

procedure TFormOSWMaterialLibrary.EditFrmOSWMaterialLibraryMaterialScaleChange(Sender: TObject); {@00664A70}
begin
end;

procedure TFormOSWMaterialLibrary.SpeedButtonFrmOSWMaterialLibraryTextureScaleClick(Sender: TObject); {@00664A78}
begin
end;

procedure TFormOSWMaterialLibrary.ComboBoxFrmOSWMaterialLibraryMaterialSecondaryTextureChange(Sender: TObject); {@00664CE8}
begin
end;

procedure TFormOSWMaterialLibrary.FrmOSWMaterialLibraryFileSaveClick(Sender: TObject); {@00664DB8}
begin
end;

procedure TFormOSWMaterialLibrary.FrmOSWMaterialLibrarySearchByMaterialNameClick(Sender: TObject); {@00664DD4}
begin
end;

procedure TFormOSWMaterialLibrary.ButtonFrmOSWMaterialLibraryAddClick(Sender: TObject); {@00664EC0}
begin
end;

procedure TFormOSWMaterialLibrary.ButtonFrmOSWMaterialLibraryRemoveClick(Sender: TObject); {@00664FA4}
begin
end;

procedure TFormOSWMaterialLibrary.ButtonFrmOSWMaterialLibraryEditClick(Sender: TObject); {@00665010}
begin
end;

procedure TFormOSWMaterialLibrary.ButtonReloadClick(Sender: TObject); {@00665054}
begin
end;

procedure TFormOSWMaterialLibrary.ButtonReloadLibClick(Sender: TObject); {@00665110}
begin
end;

procedure TFormOSWMaterialLibrary.ButtonAssignClick(Sender: TObject); {@00665124}
begin
end;

procedure TFormOSWMaterialLibrary.SetClassMaterialLibrary(Value: TOSWMaterialLibrary); {@00664510}
begin
end;

procedure TFormOSWMaterialLibrary.RefreshMaterialList; {@00663EF8}
begin
end;

procedure TFormOSWMaterialLibrary.MaterialDisable; {@00663F58}
begin
end;

procedure TFormOSWMaterialLibrary.MaterialEnable; {@006640A8}
begin
end;

procedure TFormOSWMaterialLibrary.SecondaryTextureItems; {@00664294}
begin
end;

procedure TFormOSWMaterialLibrary.SaveAs; {@00664408}
begin
end;

procedure TFormOSWMaterialLibrary.Save; {@006644FC}
begin
end;

function FormOSWMaterialLibrary: TFormOSWMaterialLibrary; {@00663EB8}
begin
end;

procedure ReleaseFormOSWMaterialLibrary; {@00663EDC}
begin
end;

end.
