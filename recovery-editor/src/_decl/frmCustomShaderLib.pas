unit frmCustomShaderLib;

{ Interface of the recovered unit with empty bodies, made by tools/editor_decl.py. }

{$WARNINGS OFF}{$HINTS OFF}

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, StdCtrls, Menus, XLightShader;

type
  TCustomShaderLibForm = class(TForm)
    ListBoxCustomShaders: TListBox;
    MainMenu1: TMainMenu;
    Save1: TMenuItem;
    ButtonAdd: TButton;
    ButtonDelete: TButton;
    ButtonEdit: TButton;
    SaveDialog1: TSaveDialog;
    procedure Save1Click(Sender: TObject);
    procedure ButtonAddClick(Sender: TObject);
    procedure ButtonDeleteClick(Sender: TObject);
    procedure ButtonEditClick(Sender: TObject);
  private
    FCustomShaderLibrary: TXCustomShaderLibrary;
    FLightShader: TXLightShader;
    procedure SetCustomShaderLibrary(Value: TXCustomShaderLibrary);
    procedure UpdateData;
  public
    property CustomShaderLibrary: TXCustomShaderLibrary read FCustomShaderLibrary write SetCustomShaderLibrary;
    property LightShader: TXLightShader read FLightShader write FLightShader;
  end;

var
  vCustomShaderLibForm: TCustomShaderLibForm;

function CustomShaderLibForm: TCustomShaderLibForm;
procedure ReleaseCustomShaderLibForm;

implementation

procedure TCustomShaderLibForm.Save1Click(Sender: TObject); {@00736B44}
begin
end;

procedure TCustomShaderLibForm.ButtonAddClick(Sender: TObject); {@00736B60}
begin
end;

procedure TCustomShaderLibForm.ButtonDeleteClick(Sender: TObject); {@00736C9C}
begin
end;

procedure TCustomShaderLibForm.ButtonEditClick(Sender: TObject); {@00736CCC}
begin
end;

procedure TCustomShaderLibForm.SetCustomShaderLibrary(Value: TXCustomShaderLibrary); {@00736AA8}
begin
end;

procedure TCustomShaderLibForm.UpdateData; {@00736AB8}
begin
end;

function CustomShaderLibForm: TCustomShaderLibForm; {@00736A84}
begin
end;

procedure ReleaseCustomShaderLibForm; {@00736A68}
begin
end;

end.
