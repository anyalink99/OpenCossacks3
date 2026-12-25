unit frmLODActorLibrary;

{ Interface of the recovered unit with empty bodies, made by tools/editor_decl.py. }

{$WARNINGS OFF}{$HINTS OFF}

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, StdCtrls, XProject,
  XLODActorLibrary;

type
  TFormLODActorLibrary = class(TForm)
    ListBoxLODActorLibrary: TListBox;
    LabelLODActorName: TLabel;
    EditLODActorName: TEdit;
    LabelLODActorFileName: TLabel;
    EditLODActorFileName: TEdit;
    LabelMaterialLibraryInterfaceName: TLabel;
    EditMaterialLibraryInterfaceName: TEdit;
    ButtonLODActor: TButton;
    ButtonMaterialLibraryInterface: TButton;
    CheckBoxLODActorLoaded: TCheckBox;
    ButtonAdd: TButton;
    ButtonRemove: TButton;
    ButtonOpen: TButton;
    ButtonSave: TButton;
    OpenDialog: TOpenDialog;
    SaveDialog: TSaveDialog;
    ButtonReload: TButton;
    CheckBoxImpFBO: TCheckBox;
    CheckBoxImpPerpCorr: TCheckBox;
    CheckBoxImpMipMap: TCheckBox;
    CheckBoxImpMoreCoronas: TCheckBox;
    ButtonFullReload: TButton;
    CheckBoxImpRotated: TCheckBox;
    CheckBoxImpLocalLighting: TCheckBox;
    procedure EditLODActorNameChange(Sender: TObject);
    procedure EditLODActorFileNameChange(Sender: TObject);
    procedure EditMaterialLibraryInterfaceNameChange(Sender: TObject);
    procedure ButtonLODActorClick(Sender: TObject);
    procedure ButtonMaterialLibraryInterfaceClick(Sender: TObject);
    procedure ButtonAddClick(Sender: TObject);
    procedure ButtonRemoveClick(Sender: TObject);
    procedure ButtonOpenClick(Sender: TObject);
    procedure ButtonSaveClick(Sender: TObject);
    procedure ListBoxLODActorLibraryClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure ButtonReloadClick(Sender: TObject);
    procedure CheckBoxImpFBOClick(Sender: TObject);
    procedure ButtonFullReloadClick(Sender: TObject);
    procedure CheckBoxImpMipMapClick(Sender: TObject);
    procedure CheckBoxImpPerpCorrClick(Sender: TObject);
    procedure CheckBoxImpMoreCoronasClick(Sender: TObject);
    procedure CheckBoxImpRotatedClick(Sender: TObject);
    procedure CheckBoxImpLocalLightingClick(Sender: TObject);
  private
    FProject: TXProject;
    procedure SetProject(Value: TXProject);
    function GetSelected: TXLODActorLibItem;
    procedure RefreshListBox;
  published
    property Project: TXProject read FProject write SetProject;
    property Selected: TXLODActorLibItem read GetSelected;
  end;

var
  vFormLODActorLibrary: TFormLODActorLibrary;

function FormLODActorLibrary: TFormLODActorLibrary;
procedure ReleaseFormLODActorLibrary;

resourcestring
  SSaveChanges = 'Save changes to project ?';

implementation

procedure TFormLODActorLibrary.EditLODActorNameChange(Sender: TObject); {@006F7740}
begin
end;

procedure TFormLODActorLibrary.EditLODActorFileNameChange(Sender: TObject); {@006F77A4}
begin
end;

procedure TFormLODActorLibrary.EditMaterialLibraryInterfaceNameChange(Sender: TObject); {@006F7808}
begin
end;

procedure TFormLODActorLibrary.ButtonLODActorClick(Sender: TObject); {@006F786C}
begin
end;

procedure TFormLODActorLibrary.ButtonMaterialLibraryInterfaceClick(Sender: TObject); {@006F7914}
begin
end;

procedure TFormLODActorLibrary.ButtonAddClick(Sender: TObject); {@006F79C0}
begin
end;

procedure TFormLODActorLibrary.ButtonRemoveClick(Sender: TObject); {@006F7AA8}
begin
end;

procedure TFormLODActorLibrary.ButtonOpenClick(Sender: TObject); {@006F7B6C}
begin
end;

procedure TFormLODActorLibrary.ButtonSaveClick(Sender: TObject); {@006F7BF0}
begin
end;

procedure TFormLODActorLibrary.ListBoxLODActorLibraryClick(Sender: TObject); {@006F7C64}
begin
end;

procedure TFormLODActorLibrary.FormClose(Sender: TObject; var Action: TCloseAction); {@006F7D5C}
begin
end;

procedure TFormLODActorLibrary.FormCreate(Sender: TObject); {@006F7DF0}
begin
end;

procedure TFormLODActorLibrary.FormShow(Sender: TObject); {@006F7FFC}
begin
end;

procedure TFormLODActorLibrary.ButtonReloadClick(Sender: TObject); {@006F8004}
begin
end;

procedure TFormLODActorLibrary.CheckBoxImpFBOClick(Sender: TObject); {@006F8218}
begin
end;

procedure TFormLODActorLibrary.ButtonFullReloadClick(Sender: TObject); {@006F80D4}
begin
end;

procedure TFormLODActorLibrary.CheckBoxImpMipMapClick(Sender: TObject); {@006F82E0}
begin
end;

procedure TFormLODActorLibrary.CheckBoxImpPerpCorrClick(Sender: TObject); {@006F83D0}
begin
end;

procedure TFormLODActorLibrary.CheckBoxImpMoreCoronasClick(Sender: TObject); {@006F84C0}
begin
end;

procedure TFormLODActorLibrary.CheckBoxImpRotatedClick(Sender: TObject); {@006F8668}
begin
end;

procedure TFormLODActorLibrary.CheckBoxImpLocalLightingClick(Sender: TObject); {@006F8758}
begin
end;

procedure TFormLODActorLibrary.SetProject(Value: TXProject); {@006F7DF8}
begin
end;

function TFormLODActorLibrary.GetSelected: TXLODActorLibItem; {@006F7F24}
begin
end;

procedure TFormLODActorLibrary.RefreshListBox; {@006F7F58}
begin
end;

function FormLODActorLibrary: TFormLODActorLibrary; {@006F7700}
begin
end;

procedure ReleaseFormLODActorLibrary; {@006F7724}
begin
end;

end.
