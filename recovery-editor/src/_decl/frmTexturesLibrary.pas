unit frmTexturesLibrary;

{ Interface of the recovered unit with empty bodies, made by tools/editor_decl.py. }

{$WARNINGS OFF}{$HINTS OFF}

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, StdCtrls, FRTextureEdit, OSWTexture;

type
  TFormTexturesLibrary = class(TForm)
    ListBoxTextures: TListBox;
    RTextureEdit: TRTextureEdit;
    LabelTextureName: TLabel;
    EditTextureName: TEdit;
    ButtonAdd: TButton;
    ButtonRemove: TButton;
    ButtonSave: TButton;
    SaveDialog: TSaveDialog;
    ButtonReload: TButton;
    ButtonApply: TButton;
    procedure ListBoxTexturesClick(Sender: TObject);
    procedure EditTextureNameChange(Sender: TObject);
    procedure ButtonSaveClick(Sender: TObject);
    procedure ButtonRemoveClick(Sender: TObject);
    procedure ButtonAddClick(Sender: TObject);
    procedure ButtonReloadClick(Sender: TObject);
    procedure ButtonApplyClick(Sender: TObject);
  private
    FTextureLibrary: TOSWTextureLibrary;
    FModified: Boolean;
    procedure Refresh;
    function Selected: TOSWLibTexture;
  public
    class procedure Execute(ATextureLibrary: TOSWTextureLibrary);
  end;

implementation

procedure TFormTexturesLibrary.ListBoxTexturesClick(Sender: TObject); {@0061C7CC}
begin
end;

procedure TFormTexturesLibrary.EditTextureNameChange(Sender: TObject); {@0061C868}
begin
end;

procedure TFormTexturesLibrary.ButtonSaveClick(Sender: TObject); {@0061C914}
begin
end;

procedure TFormTexturesLibrary.ButtonRemoveClick(Sender: TObject); {@0061C978}
begin
end;

procedure TFormTexturesLibrary.ButtonAddClick(Sender: TObject); {@0061CA44}
begin
end;

procedure TFormTexturesLibrary.ButtonReloadClick(Sender: TObject); {@0061CAF8}
begin
end;

procedure TFormTexturesLibrary.ButtonApplyClick(Sender: TObject); {@0061CB04}
begin
end;

procedure TFormTexturesLibrary.Refresh; {@0061C6E0}
begin
end;

function TFormTexturesLibrary.Selected: TOSWLibTexture; {@0061C82C}
begin
end;

class procedure TFormTexturesLibrary.Execute(ATextureLibrary: TOSWTextureLibrary); {@0061C6A8}
begin
end;

end.
