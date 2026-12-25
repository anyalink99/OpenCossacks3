unit frmCover;

{ Interface of the recovered unit with empty bodies, made by tools/editor_decl.py. }

{$WARNINGS OFF}{$HINTS OFF}

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, StdCtrls, XCover, XProject;

type
  TFormCover = class(TForm)
    ButtonOpenCoverLibrary: TButton;
    ButtonOpenMeshLibrary: TButton;
    ButtonOpenMaterialLibrary: TButton;
    ButtonOpenCoverManager: TButton;
    ButtonEditMaterialLibrary: TButton;
    OpenDialog: TOpenDialog;
    EditTile: TEdit;
    LabelTile: TLabel;
    MemoTileInfo: TMemo;
    ButtonGetTileInfo: TButton;
    ButtonGetFullInfo: TButton;
    procedure ButtonEditMaterialLibraryClick(Sender: TObject);
    procedure ButtonOpenCoverManagerClick(Sender: TObject);
    procedure ButtonOpenMaterialLibraryClick(Sender: TObject);
    procedure ButtonOpenMeshLibraryClick(Sender: TObject);
    procedure ButtonOpenCoverLibraryClick(Sender: TObject);
    procedure ButtonGetTileInfoClick(Sender: TObject);
    procedure ButtonGetFullInfoClick(Sender: TObject);
  private
    FProject: TXProject;
    function GetCoverManager: TXCoverManager;
  public
    property Project: TXProject read FProject write FProject;
    property CoverManager: TXCoverManager read GetCoverManager;
  end;

var
  vFormCover: TFormCover;

function FormCover: TFormCover;
procedure ReleaseFormCover;

implementation

procedure TFormCover.ButtonEditMaterialLibraryClick(Sender: TObject); {@0072EEDC}
begin
end;

procedure TFormCover.ButtonOpenCoverManagerClick(Sender: TObject); {@0072EF10}
begin
end;

procedure TFormCover.ButtonOpenMaterialLibraryClick(Sender: TObject); {@0072EF80}
begin
end;

procedure TFormCover.ButtonOpenMeshLibraryClick(Sender: TObject); {@0072F080}
begin
end;

procedure TFormCover.ButtonOpenCoverLibraryClick(Sender: TObject); {@0072F12C}
begin
end;

procedure TFormCover.ButtonGetTileInfoClick(Sender: TObject); {@0072F1D8}
begin
end;

procedure TFormCover.ButtonGetFullInfoClick(Sender: TObject); {@00730164}
begin
end;

function TFormCover.GetCoverManager: TXCoverManager; {@00730184}
begin
end;

function FormCover: TFormCover; {@0072EE9C}
begin
end;

procedure ReleaseFormCover; {@0072EEC0}
begin
end;

end.
