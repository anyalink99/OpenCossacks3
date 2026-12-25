unit frmParticleCubeManager;

{ Interface of the recovered unit with empty bodies, made by tools/editor_decl.py. }

{$WARNINGS OFF}{$HINTS OFF}

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, StdCtrls, XSedimentInterface;

type
  TParticleCubeManagerForm = class(TForm)
    ListBoxParticleCubes: TListBox;
    ButtonAdd: TButton;
    ButtonRemove: TButton;
    ButtonEdit: TButton;
    ButtonSave: TButton;
    ButtonSaveAs: TButton;
    ButtonOpen: TButton;
    OpenDialog1: TOpenDialog;
    SaveDialog1: TSaveDialog;
    ButtonMatLib: TButton;
    procedure ButtonAddClick(Sender: TObject);
    procedure ButtonRemoveClick(Sender: TObject);
    procedure ButtonSaveClick(Sender: TObject);
    procedure ButtonOpenClick(Sender: TObject);
    procedure ButtonSaveAsClick(Sender: TObject);
    procedure ButtonMatLibClick(Sender: TObject);
    procedure ButtonEditClick(Sender: TObject);
    procedure ListBoxParticleCubesDblClick(Sender: TObject);
  private
    FParticleCubeManager: TXParticleCubeManager;
  public
    procedure SetParticleCubeManager(AParticleCubeManager: TXParticleCubeManager);
    procedure UpdateData;
    property ParticleCubeManager: TXParticleCubeManager read FParticleCubeManager write SetParticleCubeManager;
  end;

procedure ReleaseParticleCubeManagerForm;
function ParticleCubeManagerForm: TParticleCubeManagerForm;

implementation

procedure TParticleCubeManagerForm.ButtonAddClick(Sender: TObject); {@006F65B8}
begin
end;

procedure TParticleCubeManagerForm.ButtonRemoveClick(Sender: TObject); {@006F65D4}
begin
end;

procedure TParticleCubeManagerForm.ButtonSaveClick(Sender: TObject); {@006F6618}
begin
end;

procedure TParticleCubeManagerForm.ButtonOpenClick(Sender: TObject); {@006F6638}
begin
end;

procedure TParticleCubeManagerForm.ButtonSaveAsClick(Sender: TObject); {@006F66AC}
begin
end;

procedure TParticleCubeManagerForm.ButtonMatLibClick(Sender: TObject); {@006F6718}
begin
end;

procedure TParticleCubeManagerForm.ButtonEditClick(Sender: TObject); {@006F6744}
begin
end;

procedure TParticleCubeManagerForm.ListBoxParticleCubesDblClick(Sender: TObject); {@006F6798}
begin
end;

procedure TParticleCubeManagerForm.SetParticleCubeManager(AParticleCubeManager: TXParticleCubeManager); {@006F654C}
begin
end;

procedure TParticleCubeManagerForm.UpdateData; {@006F6558}
begin
end;

procedure ReleaseParticleCubeManagerForm; {@006F650C}
begin
end;

function ParticleCubeManagerForm: TParticleCubeManagerForm; {@006F6528}
begin
end;

end.
