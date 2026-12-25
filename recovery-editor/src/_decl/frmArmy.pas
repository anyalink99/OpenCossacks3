unit frmArmy;

{ Interface of the recovered unit with empty bodies, made by tools/editor_decl.py. }

{$WARNINGS OFF}{$HINTS OFF}

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, StdCtrls, XPlayer;

type
  TFormArmy = class(TForm)
    ListBoxArmiesList: TListBox;
    LabelArmyList: TLabel;
    ButtonArmyAdd: TButton;
    ButtonArmyRemove: TButton;
    LabelArmyName: TLabel;
    EditArmyName: TEdit;
    ButtonStackEdit: TButton;
    ListBoxInArmy: TListBox;
    ListBoxOutArmy: TListBox;
    LabelInArmy: TLabel;
    LabelOutArmy: TLabel;
    ButtonInArmy: TButton;
    ButtonOutArmy: TButton;
    LabelArmyDirection: TLabel;
    EditArmyDirection: TEdit;
    ButtonArmyDirection: TButton;
    LabelArmyRectangle: TLabel;
    EditArmyRectangleA: TEdit;
    ButtonArmyRectangleA: TButton;
    EditArmyRectangleB: TEdit;
    ButtonArmyRectangleB: TButton;
    EditArmyRectangleC: TEdit;
    ButtonArmyRectangleC: TButton;
    EditArmyRectangleD: TEdit;
    ButtonArmyRectangleD: TButton;
    ButtonExport: TButton;
    ButtonImport: TButton;
    OpenDialog: TOpenDialog;
    SaveDialog: TSaveDialog;
    procedure ButtonArmyAddClick(Sender: TObject);
    procedure ButtonArmyRemoveClick(Sender: TObject);
    procedure EditArmyNameChange(Sender: TObject);
    procedure ButtonStackEditClick(Sender: TObject);
    procedure ListBoxArmiesListClick(Sender: TObject);
    procedure ButtonInArmyClick(Sender: TObject);
    procedure ButtonOutArmyClick(Sender: TObject);
    procedure ButtonArmyDirectionClick(Sender: TObject);
    procedure ButtonArmyRectangleAClick(Sender: TObject);
    procedure ButtonArmyRectangleBClick(Sender: TObject);
    procedure ButtonArmyRectangleCClick(Sender: TObject);
    procedure ButtonArmyRectangleDClick(Sender: TObject);
    procedure ButtonExportClick(Sender: TObject);
    procedure ButtonImportClick(Sender: TObject);
    procedure ListBoxArmiesListDblClick(Sender: TObject);
  private
    FArmies: TXArmies;
    procedure SetArmies(Value: TXArmies);
    procedure ArmyEnable;
    procedure ArmyDisable;
    procedure ArmiesListRefresh;
    procedure GroupListsRefresh;
  public
    property Armies: TXArmies read FArmies write SetArmies;
  end;

var
  vFormArmy: TFormArmy;

function FormArmy: TFormArmy;
procedure ReleaseFormArmy;

implementation

procedure TFormArmy.ButtonArmyAddClick(Sender: TObject); {@0070EF64}
begin
end;

procedure TFormArmy.ButtonArmyRemoveClick(Sender: TObject); {@0070F03C}
begin
end;

procedure TFormArmy.EditArmyNameChange(Sender: TObject); {@0070F074}
begin
end;

procedure TFormArmy.ButtonStackEditClick(Sender: TObject); {@0070F124}
begin
end;

procedure TFormArmy.ListBoxArmiesListClick(Sender: TObject); {@0070F16C}
begin
end;

procedure TFormArmy.ButtonInArmyClick(Sender: TObject); {@0070F1B8}
begin
end;

procedure TFormArmy.ButtonOutArmyClick(Sender: TObject); {@0070F280}
begin
end;

procedure TFormArmy.ButtonArmyDirectionClick(Sender: TObject); {@0070F2E0}
begin
end;

procedure TFormArmy.ButtonArmyRectangleAClick(Sender: TObject); {@0070F454}
begin
end;

procedure TFormArmy.ButtonArmyRectangleBClick(Sender: TObject); {@0070F608}
begin
end;

procedure TFormArmy.ButtonArmyRectangleCClick(Sender: TObject); {@0070F7BC}
begin
end;

procedure TFormArmy.ButtonArmyRectangleDClick(Sender: TObject); {@0070F970}
begin
end;

procedure TFormArmy.ButtonExportClick(Sender: TObject); {@0070FB6C}
begin
end;

procedure TFormArmy.ButtonImportClick(Sender: TObject); {@0070FBD8}
begin
end;

procedure TFormArmy.ListBoxArmiesListDblClick(Sender: TObject); {@0070FB24}
begin
end;

procedure TFormArmy.SetArmies(Value: TXArmies); {@0070E764}
begin
end;

procedure TFormArmy.ArmyEnable; {@0070E784}
begin
end;

procedure TFormArmy.ArmyDisable; {@0070EC9C}
begin
end;

procedure TFormArmy.ArmiesListRefresh; {@0070EE0C}
begin
end;

procedure TFormArmy.GroupListsRefresh; {@0070EE68}
begin
end;

function FormArmy: TFormArmy; {@0070E724}
begin
end;

procedure ReleaseFormArmy; {@0070E748}
begin
end;

end.
